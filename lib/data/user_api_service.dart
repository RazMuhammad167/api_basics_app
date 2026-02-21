import 'dart:convert';
import 'package:http/http.dart' as http;

import '../domain/models/user_model.dart';

class UserApiService {
  final String baseUrl = "https://jsonplaceholder.typicode.com/users";

  Future<List<UserModel>> fetchUsers(int page) async {
    final response = await http.get(Uri.parse('$baseUrl?_page=$page&_limit=10'));
    if (response.statusCode == 200) {
      Iterable l = json.decode(response.body);
      return List<UserModel>.from(l.map((model) => UserModel.fromJson(model)));
    } else {
      throw Exception("Failed to load users");
    }
  }
}