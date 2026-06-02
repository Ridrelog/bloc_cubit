import 'dart:convert';
import 'package:bloc_cubit/login/models/login_model.dart';

import 'package:bloc_cubit/login/models/user_model.dart';
import 'package:http/http.dart' as http;

class LoginRepository {
  final http.Client httpClient;
  LoginRepository({required this.httpClient});
  // LOGIN
  Future<LoginModel> login({
    required String identifier,
    required String password,
  }) async {
    final response = await httpClient.post(
      Uri.parse('https://api.ppb.widiarrohman.my.id/api/auth/local'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'identifier': identifier, 'password': password}),
    );
    if (response.statusCode != 200) {
      throw Exception('LoginModel gagal');
    }

    final json = jsonDecode(response.body);
    return LoginModel.fromMap(json);
  }

  // GET PROFILE
  Future<LoginModel> getProfile({required String token}) async {
    final response = await httpClient.get(
      Uri.parse('https://api.ppb.widiarrohman.my.id/api/users/me'),
      headers: {'Authorization': 'Bearer $token'},
    );
    print('Response status: ${response.statusCode}');
    print('Response body: ${response.body}');

    if (response.statusCode != 200) {
      throw Exception('Gagal mengambil profile');
    }
    final json = jsonDecode(response.body);
    return LoginModel.fromMap(json);
  }

  // LOGOUT
  Future<void> logout() async {
    final response = await httpClient.post(
      Uri.parse('https://api.ppb.widiarrohman.my.id/api/auth/logout'),
    );
    if (response.statusCode != 200) {
      throw Exception('Logout gagal');
    }
  }
}
