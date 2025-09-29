import 'dart:async';
import 'dart:convert';
import 'package:curfox/helpers/cacheService.dart';
import 'package:curfox/infrastructure/services/staffService.dart';
import 'apiService.dart';

class AuthService {
  static String _loginResource = "/staff/login";
  static String _resetPasswordResource = "/admin/staff/change-password";

  static Future<String?> login(email, password) async {
    print("🔐 AuthService.login called with email: $email");
    Map payload = {'email': email, 'password': password};
    print("📤 Login payload: $payload");
    final response = await ApiService.post('$_loginResource', 200, payload);
    print("📥 Login response: $response");
    try {
      Map<String, dynamic> user = response['user'];
      String token = response['token'];
      print("👤 User: ${user['email']}");
      print("🎫 Token: $token");
      await CacheService.savePref('token', token);
      await CacheService.savePref('user', jsonEncode(user));
      await CacheService.savePref('loggedIn', 'true');
      await CacheService.savePref('userPassword', password);
      await StaffService.updateFCMToken();
      print("💾 Login data saved successfully");
      return 'Success';
    } catch (e) {
      print("💥 Error during login: $e");
      // Return a default error message instead of the response object
      return 'An error occurred while logging in';
    }
  }

  static Future<String?> resetPassword(String oldPassword,
      String currentPassword, String confirmPassword) async {
    Map payload = {
      'old_password': oldPassword,
      'password': currentPassword,
      'password_confirmation': confirmPassword
    };
    return await ApiService.post('$_resetPasswordResource', 200, payload,
        onSuccess: () async {
      await CacheService.savePref('userPassword', confirmPassword);
      return 'Success';
    });
  }
}
