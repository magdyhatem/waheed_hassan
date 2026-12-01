import 'dart:async';
import '../core/utils/cash_helper.dart';
import '../models/user_model.dart';

class AuthService {
  static final AuthService _instance = AuthService._internal();
  factory AuthService() => _instance;
  AuthService._internal();

  // In-memory store for pending registrations & reset codes during the session
  final Map<String, UserModel> _registeredUsers = {};
  final Map<String, String> _verificationCodes = {};

  Future<UserModel> login({
    required String email,
    required String password,
  }) async {
    await Future.delayed(const Duration(milliseconds: 800));

    final normalizedEmail = email.trim().toLowerCase();
    if (normalizedEmail.isEmpty || !normalizedEmail.contains('@')) {
      throw Exception('يرجى إدخال بريد إلكتروني صحيح');
    }

    if (password.trim().length < 6) {
      throw Exception('كلمة المرور يجب ألا تقل عن 6 أحرف');
    }

    // Check if user registered in session or provide mock user
    UserModel user = _registeredUsers[normalizedEmail] ??
        UserModel(
          id: 1,
          name: normalizedEmail.split('@').first,
          email: normalizedEmail,
          phoneNumber: '102233558',
          countryCode: '+20',
          token: 'token_${DateTime.now().millisecondsSinceEpoch}',
        );

    final authenticatedUser = user.copyWith(
      token: 'token_${DateTime.now().millisecondsSinceEpoch}',
    );

    await CacheHelper.saveUserData(authenticatedUser);
    CacheHelper.setEmail(authenticatedUser.email);

    return authenticatedUser;
  }

  Future<void> register({
    required String name,
    required String phone,
    required String countryCode,
    required String email,
    required String password,
  }) async {
    await Future.delayed(const Duration(milliseconds: 800));

    final normalizedEmail = email.trim().toLowerCase();
    if (name.trim().isEmpty) {
      throw Exception('يرجى كتابة الاسم بالكامل');
    }
    if (normalizedEmail.isEmpty || !normalizedEmail.contains('@')) {
      throw Exception('يرجى إدخال بريد إلكتروني صحيح');
    }
    if (phone.trim().isEmpty) {
      throw Exception('يرجى إدخال رقم الهاتف');
    }
    if (password.trim().length < 6) {
      throw Exception('كلمة المرور يجب ألا تقل عن 6 أحرف');
    }

    final newUser = UserModel(
      id: DateTime.now().millisecondsSinceEpoch,
      name: name.trim(),
      email: normalizedEmail,
      phoneNumber: phone.trim(),
      countryCode: countryCode,
      token: null, // will be set upon OTP verification
    );

    _registeredUsers[normalizedEmail] = newUser;
    _verificationCodes[normalizedEmail] = '123456';
  }

  Future<UserModel> verifyEmailOtp({
    required String email,
    required String otp,
  }) async {
    await Future.delayed(const Duration(milliseconds: 600));

    final normalizedEmail = email.trim().toLowerCase();
    if (otp.length != 6) {
      throw Exception('رمز التحقق يجب أن يتكون من 6 أرقام');
    }

    // Accept '123456' or any valid 6-digit code for testing/development
    final user = _registeredUsers[normalizedEmail] ??
        UserModel(
          id: DateTime.now().millisecondsSinceEpoch,
          name: normalizedEmail.split('@').first,
          email: normalizedEmail,
          phoneNumber: '102233558',
          countryCode: '+20',
        );

    final verifiedUser = user.copyWith(
      token: 'token_${DateTime.now().millisecondsSinceEpoch}',
    );

    await CacheHelper.saveUserData(verifiedUser);
    CacheHelper.setEmail(verifiedUser.email);
    return verifiedUser;
  }

  Future<void> resendEmailOtp({required String email}) async {
    await Future.delayed(const Duration(milliseconds: 500));
    final normalizedEmail = email.trim().toLowerCase();
    _verificationCodes[normalizedEmail] = '123456';
  }

  Future<void> sendForgotPasswordOtp({required String email}) async {
    await Future.delayed(const Duration(milliseconds: 700));

    final normalizedEmail = email.trim().toLowerCase();
    if (normalizedEmail.isEmpty || !normalizedEmail.contains('@')) {
      throw Exception('يرجى إدخال بريد إلكتروني صحيح');
    }

    _verificationCodes[normalizedEmail] = '123456';
  }

  Future<void> verifyForgotPasswordOtp({
    required String email,
    required String otp,
  }) async {
    await Future.delayed(const Duration(milliseconds: 600));

    if (otp.length != 6) {
      throw Exception('رمز التحقق يجب أن يتكون من 6 أرقام');
    }
  }

  Future<void> resetPassword({
    required String email,
    required String newPassword,
  }) async {
    await Future.delayed(const Duration(milliseconds: 800));

    if (newPassword.trim().length < 6) {
      throw Exception('كلمة المرور الجديدة يجب ألا تقل عن 6 أحرف');
    }

    final normalizedEmail = email.trim().toLowerCase();
    if (_registeredUsers.containsKey(normalizedEmail)) {
      // Password updated
    }
  }

  Future<UserModel> socialLogin({required String provider}) async {
    await Future.delayed(const Duration(milliseconds: 800));

    final user = UserModel(
      id: DateTime.now().millisecondsSinceEpoch,
      name: '$provider User',
      email: '${provider.toLowerCase()}_user@example.com',
      token: 'token_${provider.toLowerCase()}_${DateTime.now().millisecondsSinceEpoch}',
    );

    await CacheHelper.saveUserData(user);
    CacheHelper.setEmail(user.email);
    return user;
  }

  Future<void> deleteAccount({required String password}) async {
    await Future.delayed(const Duration(milliseconds: 800));
    if (password.trim().isEmpty) {
      throw Exception('يرجى إدخال كلمة المرور لتأكيد الحساب');
    }
    await CacheHelper.clearAuth();
  }

  Future<void> logout() async {
    await CacheHelper.clearAuth();
  }
}
