import 'dart:convert';

import 'package:flutter/services.dart';

Future<Map<String, dynamic>> loadMockData() {
  return const MockDataService().loadMockData();
}

Future<Map<String, dynamic>> getDashboardData() {
  return const MockDataService().getDashboardData();
}

Future<List<Map<String, dynamic>>> getTransactions() {
  return const MockDataService().getTransactions();
}

/// Loads dashboard mock payloads from bundled app assets.
class MockDataService {
  const MockDataService({this.assetPath = 'mock_data.json'});

  final String assetPath;

  Future<Map<String, dynamic>> loadMockData() async {
    final String rawJson = await rootBundle.loadString(assetPath);
    final dynamic decoded = jsonDecode(rawJson);

    if (decoded is! Map<String, dynamic>) {
      throw const FormatException(
        'Invalid mock_data.json format: expected a JSON object at root.',
      );
    }

    return decoded;
  }

  Future<Map<String, dynamic>> getDashboardData() async {
    final Map<String, dynamic> payload = await loadMockData();
    final dynamic data = payload['data'];

    if (data is! Map<String, dynamic>) {
      throw const FormatException(
        'Invalid mock_data.json format: expected "data" to be an object.',
      );
    }

    return data;
  }

  Future<List<Map<String, dynamic>>> getTransactions() async {
    final Map<String, dynamic> dashboardData = await getDashboardData();
    final dynamic transactions = dashboardData['transactions'];

    if (transactions is! List) {
      throw const FormatException(
        'Invalid mock_data.json format: expected "transactions" to be a list.',
      );
    }

    return transactions
        .map<Map<String, dynamic>>((dynamic item) {
          if (item is! Map) {
            throw const FormatException(
              'Invalid mock_data.json format: each transaction must be an object.',
            );
          }

          return item.map(
            (dynamic key, dynamic value) => MapEntry(key.toString(), value),
          );
        })
        .toList(growable: false);
  }
}
