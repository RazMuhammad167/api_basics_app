import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import '../domain/models/crud_post.dart';

class CrudApiService {
  static const String _baseUrl =
      "https://67b8a77d699e8a7edba6d871.mockapi.io/posts";

  // ===================== GET =====================
  Future<List<CrudPost>> getPosts() async {
    try {
      final response = await http.get(Uri.parse(_baseUrl));

      if (response.statusCode == 200) {
        final List data = jsonDecode(response.body);
        return data.map((json) => CrudPost.fromJson(json)).toList();
      } else {
        debugPrint("GET Error: ${response.statusCode}");
      }
    } catch (e) {
      debugPrint("GET Exception: $e");
    }
    return [];
  }

  // ===================== CREATE =====================
  Future<bool> createPost(CrudPost post) async {
    try {
      final response = await http.post(
        Uri.parse(_baseUrl),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(post.toJson()),
      );

      return response.statusCode == 201 || response.statusCode == 200;
    } catch (e) {
      debugPrint("CREATE Exception: $e");
      return false;
    }
  }

  // ===================== UPDATE =====================
  Future<bool> updatePost(CrudPost post) async {
    if (post.id == null) return false;

    try {
      final response = await http.put(
        Uri.parse("$_baseUrl/${post.id}"),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(post.toJson()),
      );

      return response.statusCode == 200;
    } catch (e) {
      debugPrint("UPDATE Exception: $e");
      return false;
    }
  }

  // ===================== DELETE =====================
  Future<bool> deletePost(int id) async {
    try {
      final response = await http.delete(
        Uri.parse("$_baseUrl/$id"),
      );

      return response.statusCode == 200 ||
          response.statusCode == 204;
    } catch (e) {
      debugPrint("DELETE Exception: $e");
      return false;
    }
  }
}
