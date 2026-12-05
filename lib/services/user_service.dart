import 'package:http/http.dart' as http;
import 'dart:convert';
import '../models/user_model.dart';

class UserService {
  static const String baseUrl =
      'https://69f9ac57c509a40d3aa2ff74.mockapi.io/api/v1/users';
  // ganti dengan endpoint asli kamu

  // CREATE
  static Future<bool> registerUser(UserModel user) async {
    final response = await http.post(
      Uri.parse(baseUrl),
      headers: {'Content-Type': 'application/json'},
      body: json.encode(user.toJson()),
    );

    return response.statusCode == 201;
  }

  static Future<UserModel?> getUserByEmail(String email) async {
    final normalizedEmail = email.trim().toLowerCase();
    final filterUrl = Uri.parse('$baseUrl?email=$normalizedEmail');
    final response = await http.get(filterUrl);
    if (response.statusCode == 200) {
      final List<dynamic> data = json.decode(response.body);
      if (data.isNotEmpty) {
        final userData = data.first;
        return UserModel.fromJson(userData);
      } else {
        return null;
      }
    }
    return null;
  }

  // UPDATE - Perbarui data user
  static Future<bool> updateUserProfile(
    String userId,
    Map<String, dynamic> data,
  ) async {
    final url = Uri.parse('$baseUrl/$userId');

    final response = await http.put(
      url,
      headers: {'Content-Type': 'application/json'},
      body: json.encode(data),
    );

    return response.statusCode == 200;

  }

    // [BARU] DELETE - Hapus user berdasarkan ID
static Future<bool> deleteUser(String userId) async {
  final url = Uri.parse('$baseUrl/$userId');

  try {
    final response = await http.delete(url);
    return response.statusCode == 200;
  } catch (e) {
    return false;
  }
}

// [BARU] GET - Ambil detail user berdasarkan ID
// (Penting untuk verifikasi password)
static Future<UserModel?> getUserById(String id) async {
  final url = Uri.parse('$baseUrl/$id');

  try {
    final response = await http.get(url);

    if (response.statusCode == 200) {
      return UserModel.fromJson(json.decode(response.body));
    }
  } catch (e) {
    // Abaikan error, return null
  }

  return null;
  }
}
