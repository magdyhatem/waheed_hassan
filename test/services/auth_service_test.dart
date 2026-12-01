import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:waheed_hassan/core/utils/cash_helper.dart';
import 'package:waheed_hassan/services/auth_service.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await CacheHelper.init();
  });

  group('AuthService Tests', () {
    final authService = AuthService();

    test('login with valid credentials succeeds and saves cache', () async {
      final user = await authService.login(
        email: 'test@example.com',
        password: 'password123',
      );

      expect(user.email, 'test@example.com');
      expect(user.token, isNotNull);
      expect(CacheHelper.isAuth, isTrue);
      expect(CacheHelper.email, 'test@example.com');
    });

    test('login with invalid email throws error', () async {
      expect(
        () => authService.login(email: 'invalid-email', password: 'password123'),
        throwsException,
      );
    });

    test('login with short password throws error', () async {
      expect(
        () => authService.login(email: 'valid@example.com', password: '123'),
        throwsException,
      );
    });

    test('register stores user and generates OTP', () async {
      await authService.register(
        name: 'أحمد محمد',
        phone: '102233558',
        countryCode: '+20',
        email: 'ahmed@gmail.com',
        password: 'password123',
      );

      final verifiedUser = await authService.verifyEmailOtp(
        email: 'ahmed@gmail.com',
        otp: '123456',
      );

      expect(verifiedUser.email, 'ahmed@gmail.com');
      expect(verifiedUser.token, isNotNull);
      expect(CacheHelper.isAuth, isTrue);
    });

    test('verifyEmailOtp with invalid OTP length throws error', () async {
      expect(
        () => authService.verifyEmailOtp(
          email: 'ahmed@gmail.com',
          otp: '12',
        ),
        throwsException,
      );
    });

    test('forgot password send, verify, and reset flow', () async {
      await authService.sendForgotPasswordOtp(email: 'ahmed@gmail.com');
      await authService.verifyForgotPasswordOtp(
        email: 'ahmed@gmail.com',
        otp: '123456',
      );
      await authService.resetPassword(
        email: 'ahmed@gmail.com',
        newPassword: 'newpassword123',
      );
    });

    test('socialLogin succeeds and stores session', () async {
      final user = await authService.socialLogin(provider: 'Google');
      expect(user.name, 'Google User');
      expect(user.token, isNotNull);
      expect(CacheHelper.isAuth, isTrue);
    });

    test('logout clears session', () async {
      await authService.login(
        email: 'test@example.com',
        password: 'password123',
      );
      expect(CacheHelper.isAuth, isTrue);

      await authService.logout();
      expect(CacheHelper.isAuth, isFalse);
    });
  });
}
