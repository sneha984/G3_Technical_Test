import 'package:dio/dio.dart' as dio;
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../app/network/api_client.dart';

class LoginApi {
  Future<Map<String, dynamic>> login({
    required String email,
    required String password,
  }) async {
    final formData = dio.FormData.fromMap({
      "email": email,
      "password": password,
      "mob_user": "1",
    });

    final response = await ApiClient.dio.post("login", data: formData);

    if (response.statusCode == 200 && response.data["status"] == true) {
      final data = response.data;

      final token = data["access_token"];
      final user = data["user"];

      if (token == null || user == null) {
        throw Exception("Invalid response from server");
      }

      // 🔐 Save locally
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString("auth_token", token);
      await prefs.setInt("user_id", user["id"]);
      await prefs.setString(
        "user_name",
        "${user['first_name']} ${user['last_name']}",
      );

      // 🔥 Set token globally
      await ApiClient.setAuthToken(token);

      return {"success": true};
    }

    return {
      "success": false,
      "message": response.data["message"] ?? "Login failed",
    };
  }
}
