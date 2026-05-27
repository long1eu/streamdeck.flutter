import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:long1eu/src/taper/data/models/status.dart';

class TaperApi {
  TaperApi({http.Client? client, String baseUrl = 'https://taper.long1.eu'})
    : _client = client ?? http.Client(),
      _baseUrl = baseUrl;

  final http.Client _client;
  final String _baseUrl;

  Future<Status> getStatus() async {
    final response = await _client.get(Uri.parse('$_baseUrl/status'));
    if (response.statusCode != 200) {
      throw Exception('Status failed: ${response.statusCode}');
    }
    return Status.fromJson(jsonDecode(response.body) as Map<String, dynamic>);
  }

  Future<List<HistoryEntry>> getHistory({
    int limit = 20,
    int offset = 0,
  }) async {
    final response = await _client.get(
      Uri.parse('$_baseUrl/history?limit=$limit&offset=$offset'),
    );
    if (response.statusCode != 200) {
      throw Exception('History failed: ${response.statusCode}');
    }
    final json = jsonDecode(response.body) as Map<String, dynamic>;
    final entries = json['entries'] as List<dynamic>;
    return entries
        .cast<Map<String, dynamic>>()
        .map(HistoryEntry.fromJson)
        .toList();
  }

  Future<void> logDose(LogRequest request) async {
    final response = await _client.post(
      Uri.parse('$_baseUrl/log'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(request.toJson()),
    );
    if (response.statusCode != 200) {
      throw Exception('Log failed: ${response.statusCode}');
    }
  }
}
