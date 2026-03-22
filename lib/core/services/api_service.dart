import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:finova/core/utils/constants.dart';

class ApiException implements Exception {
  ApiException(this.message, {this.statusCode, this.responseBody});

  final String message;
  final int? statusCode;
  final String? responseBody;

  @override
  String toString() {
    return 'ApiException(statusCode: $statusCode, message: $message)';
  }
}

class ApiService {
  ApiService({
    required this.baseUrl,
    HttpClient? httpClient,
    this.defaultHeaders = const <String, String>{
      'Content-Type': 'application/json',
      'Accept': 'application/json',
    },
  }) : _httpClient = httpClient ?? HttpClient();

  final String baseUrl;
  final HttpClient _httpClient;
  final Map<String, String> defaultHeaders;

  Future<dynamic> get(
    String path, {
    Map<String, String>? headers,
    Map<String, String>? queryParameters,
  }) {
    return _request(
      method: 'GET',
      path: path,
      headers: headers,
      queryParameters: queryParameters,
    );
  }

  Future<dynamic> post(
    String path, {
    Object? body,
    Map<String, String>? headers,
    Map<String, String>? queryParameters,
  }) {
    return _request(
      method: 'POST',
      path: path,
      body: body,
      headers: headers,
      queryParameters: queryParameters,
    );
  }

  Future<dynamic> put(
    String path, {
    Object? body,
    Map<String, String>? headers,
    Map<String, String>? queryParameters,
  }) {
    return _request(
      method: 'PUT',
      path: path,
      body: body,
      headers: headers,
      queryParameters: queryParameters,
    );
  }

  Future<dynamic> delete(
    String path, {
    Object? body,
    Map<String, String>? headers,
    Map<String, String>? queryParameters,
  }) {
    return _request(
      method: 'DELETE',
      path: path,
      body: body,
      headers: headers,
      queryParameters: queryParameters,
    );
  }

  Future<dynamic> _request({
    required String method,
    required String path,
    Object? body,
    Map<String, String>? headers,
    Map<String, String>? queryParameters,
  }) async {
    final Uri uri = Uri.parse(
      baseUrl,
    ).replace(path: _buildPath(path), queryParameters: queryParameters);

    final HttpClientRequest request;
    switch (method) {
      case 'GET':
        request = await _httpClient.getUrl(uri);
      case 'POST':
        request = await _httpClient.postUrl(uri);
      case 'PUT':
        request = await _httpClient.putUrl(uri);
      case 'DELETE':
        request = await _httpClient.deleteUrl(uri);
      default:
        throw ApiException('Unsupported method: $method');
    }

    final Map<String, String> mergedHeaders = <String, String>{
      ...defaultHeaders,
      ...?headers,
    };

    mergedHeaders.forEach(request.headers.set);

    if (body != null) {
      request.write(jsonEncode(body));
    }

    final HttpClientResponse response = await request.close().timeout(
      AppConstants.networkTimeout,
    );

    final String responseText = await response.transform(utf8.decoder).join();

    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw ApiException(
        'Request failed',
        statusCode: response.statusCode,
        responseBody: responseText,
      );
    }

    if (responseText.trim().isEmpty) {
      return null;
    }

    try {
      return jsonDecode(responseText);
    } on FormatException {
      return responseText;
    }
  }

  String _buildPath(String path) {
    final String normalizedBasePath = Uri.parse(baseUrl).path;
    final String cleanPath = path.startsWith('/') ? path.substring(1) : path;

    if (normalizedBasePath.isEmpty || normalizedBasePath == '/') {
      return '/$cleanPath';
    }

    final String baseWithoutTrailingSlash =
        normalizedBasePath.endsWith('/')
            ? normalizedBasePath.substring(0, normalizedBasePath.length - 1)
            : normalizedBasePath;

    return '$baseWithoutTrailingSlash/$cleanPath';
  }
}
