import 'dart:convert';
import 'package:http/http.dart' as http;
import '../domain/models/post.dart';

class ApiService {
  static const String _baseUrl = "https://jsonplaceholder.typicode.com/posts";

  Future<List<Post>> fetchPosts() async {
    try {
      // Added Headers to prevent 403 Forbidden errors
      final response = await http.get(
        Uri.parse(_baseUrl),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'User-Agent': 'PostmanRuntime/7.28.4', // Mimics a browser/tool request
        },
      );

      if (response.statusCode == 200) {
        final List<dynamic> jsonData = jsonDecode(response.body);
        return jsonData.map((item) => Post.fromJson(item)).toList();
      } else {
        // Detailed error message for debugging
        throw "Server Error: ${response.statusCode}";
      }
    } catch (e) {
      throw "Check your connection and try again.";
    }
  }
}