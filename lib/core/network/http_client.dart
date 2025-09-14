// lib/core/network/http_client.dart
import 'dart:async';
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../constants/app_constants.dart';

class HttpClient {
  final http.Client _client;

  HttpClient({http.Client? client}) : _client = client ?? http.Client();

  Future<Map<String, dynamic>> get(String url) async {
    try {
      final response = await _client
          .get(Uri.parse(url))
          .timeout(AppConstants.requestTimeout);

      return _handleResponse(response);
    } on TimeoutException {
      throw const TimeoutException();
    } catch (e) {
      throw NetworkException('Network error: ${e.toString()}');
    }
  }

  Map<String, dynamic> _handleResponse(http.Response response) {
    switch (response.statusCode) {
      case 200:
        return jsonDecode(response.body);
      case 400:
        throw const ServerException('Bad request');
      case 404:
        throw const ServerException('Resource not found');
      case 500:
        throw const ServerException('Internal server error');
      default:
        throw ServerException(
          'Request failed with status: ${response.statusCode}',
        );
    }
  }

  void dispose() {
    _client.close();
  }
}
