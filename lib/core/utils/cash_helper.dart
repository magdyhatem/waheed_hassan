import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../../models/user_model.dart';

class CacheHelper {
  static late SharedPreferences _prefs;

  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  static void setIsNotFistTime() {
    _prefs.setBool("isFirstTime", false);
  }

  static bool get isFirstTime {
    return _prefs.getBool("isFirstTime") ?? true;
  }

  static void setEmail(String email) {
    _prefs.setString("email", email);
  }

  static String get email {
    return _prefs.getString("email") ?? "";
  }

  static void setToken(String token) {
    _prefs.setString("token", token);
  }

  static String get token {
    return _prefs.getString("token") ?? "";
  }

  static bool get isAuth {
    return (_prefs.getString("token") ?? "").isNotEmpty;
  }

  static Future<void> saveUserData(UserModel user) async {
    if (user.token != null) {
      await _prefs.setString("token", user.token!);
    }
    await _prefs.setString("email", user.email);
    await _prefs.setString("name", user.name);
    if (user.phoneNumber != null) {
      await _prefs.setString("phoneNumber", user.phoneNumber!);
    }
    if (user.countryCode != null) {
      await _prefs.setString("countryCode", user.countryCode!);
    }
    await _prefs.setString("user_json", jsonEncode(user.toJson()));
  }

  static UserModel? getUserData() {
    final raw = _prefs.getString("user_json");
    if (raw != null && raw.isNotEmpty) {
      try {
        final Map<String, dynamic> decoded = jsonDecode(raw);
        return UserModel.fromJson(decoded);
      } catch (_) {
        return null;
      }
    }
    final emailVal = _prefs.getString("email");
    final nameVal = _prefs.getString("name");
    if (emailVal != null && emailVal.isNotEmpty) {
      return UserModel(
        name: nameVal ?? '',
        email: emailVal,
        phoneNumber: _prefs.getString("phoneNumber"),
        countryCode: _prefs.getString("countryCode"),
        token: _prefs.getString("token"),
      );
    }
    return null;
  }

  static Future<void> clearAuth() async {
    await _prefs.remove("token");
    await _prefs.remove("user_json");
  }
}
