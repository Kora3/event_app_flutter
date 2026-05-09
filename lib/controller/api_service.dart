import 'dart:convert' as convert;
import 'package:http/http.dart' as http;
import '../constants/server.dart';
import '../utils/get_storage.dart';

class ApiService {
  static Map<String, String> get _headers {
    final Map<String, String> headers = {
      'Content-Type': 'application/json',
      'X-Application-Id': ServerKey.applicationId,
    };
    
    final token = DataStorage().getToken();
    if (token.isNotEmpty) {
      headers['X-Auth-Token'] = token;
    }
    
    return headers;
  }

  static Future<http.Response> get(String endpoint, {Map<String, String>? queryParams}) async {
    Uri url = Uri.parse("${ServerKey.baseUrl}$endpoint");
    if (queryParams != null) {
      url = url.replace(queryParameters: queryParams);
    }
    
    try {
      final response = await http.get(url, headers: _headers);
      return response;
    } catch (e) {
      throw Exception("Connection error: $e");
    }
  }

  static Future<http.Response> post(String endpoint, dynamic body) async {
    final url = Uri.parse("${ServerKey.baseUrl}$endpoint");
    
    try {
      final response = await http.post(
        url,
        headers: _headers,
        body: convert.jsonEncode(body),
      );
      return response;
    } catch (e) {
      throw Exception("Connection error: $e");
    }
  }

  static Future<http.Response> put(String endpoint, dynamic body) async {
    final url = Uri.parse("${ServerKey.baseUrl}$endpoint");
    try {
      final response = await http.put(
        url,
        headers: _headers,
        body: convert.jsonEncode(body),
      );
      return response;
    } catch (e) {
      throw Exception("Connection error: $e");
    }
  }

  static Future<http.Response> delete(String endpoint) async {
    final url = Uri.parse("${ServerKey.baseUrl}$endpoint");
    try {
      final response = await http.delete(url, headers: _headers);
      return response;
    } catch (e) {
      throw Exception("Connection error: $e");
    }
  }

  static dynamic handleResponse(http.Response response) {
    switch (response.statusCode) {
      case 200:
      case 201:
        return convert.jsonDecode(convert.utf8.decode(response.bodyBytes));
      case 400:
        throw Exception(convert.jsonDecode(response.body)['message'] ?? "Validation error");
      case 401:
        DataStorage().clear();
        throw Exception("Unauthorized");
      case 404:
        throw Exception("Not found");
      case 409:
        throw Exception(convert.jsonDecode(response.body)['detail'] ?? "Conflict");
      case 422:
        throw Exception(convert.jsonDecode(response.body)['detail'] ?? "Event is full");
      case 500:
        throw Exception("Server error");
      default:
        throw Exception("Unknown error: ${response.statusCode}");
    }
  }
}
