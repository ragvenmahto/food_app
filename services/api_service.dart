import 'dart:convert';
import 'package:http/http.dart' as http;

// This entire class sends POST requests to your API by
// taking an endpoint + data and returning the server response.
class ApiService {

  static const String baseUrl = "https://register-api-live.onrender.com/api";

  // POST method
  static Future<dynamic> post({

    required String endpoint,
    required Map<String, dynamic> data,

  })

  async {
    final url = Uri.parse("$baseUrl/$endpoint");
    final response = await http.post(
      url,
      headers: {"Content-Type": "application/json"},
      body: jsonEncode(data),
    );
    return response;
  }
}