import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/claim_result.dart';

class ApiService {
  static const String _baseUrl = 'https://tekshir-ai.uz';

  // Custom client instance for request management
  final http.Client _client;

  ApiService({http.Client? client}) : _client = client ?? http.Client();

  /// Verifies a claim by calling the backend /api/verify endpoint (strictly HTTPS)
  Future<ClaimResult> verifyClaim(String claim) async {
    final uri = Uri.parse('$_baseUrl/api/verify');

    try {
      final response = await _client
          .post(
            uri,
            headers: {
              'Content-Type': 'application/json',
              'Accept': 'application/json',
            },
            body: jsonEncode({'claim': claim}),
          )
          .timeout(const Duration(seconds: 30));

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = jsonDecode(
          utf8.decode(response.bodyBytes),
        );
        return ClaimResult.fromJson(data);
      } else {
        throw Exception('Server error: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Failed to connect to verification server: $e');
    }
  }

  /// Pings the API to check its availability (strictly HTTPS)
  Future<bool> checkStatus() async {
    final uri = Uri.parse('$_baseUrl/api/ping');

    try {
      final response = await _client
          .get(uri, headers: {'Accept': 'application/json'})
          .timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = jsonDecode(
          utf8.decode(response.bodyBytes),
        );
        return data['status'] == 'success';
      }
      return false;
    } catch (_) {
      return false;
    }
  }
}
