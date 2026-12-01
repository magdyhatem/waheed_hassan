import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:waheed_hassan/controllers/auth/auth_cubit.dart';
import 'package:waheed_hassan/controllers/auth/auth_state.dart';
import 'package:waheed_hassan/core/utils/cash_helper.dart';
import 'package:waheed_hassan/services/auth_service.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await CacheHelper.init();
  });

  group('AuthCubit Tests', () {
    test('initial state is correct', () {
      final cubit = AuthCubit(authService: AuthService());
      expect(cubit.state.status, AuthStatus.initial);
      expect(cubit.state.user, isNull);
      cubit.close();
    });

    test('successful login emits loading then authenticated', () async {
      final cubit = AuthCubit(authService: AuthService());

      final expectedStates = [
        predicate<AuthState>((s) => s.status == AuthStatus.loading),
        predicate<AuthState>((s) => s.status == AuthStatus.authenticated && s.user?.email == 'test@example.com'),
      ];

      expectLater(cubit.stream, emitsInOrder(expectedStates));

      await cubit.login(email: 'test@example.com', password: 'password123');
      cubit.close();
    });

    test('register with mismatched passwords emits error without calling service', () async {
      final cubit = AuthCubit(authService: AuthService());

      expectLater(
        cubit.stream,
        emits(predicate<AuthState>((s) => s.status == AuthStatus.error && s.errorMessage == 'كلمتا المرور غير متطابقتين')),
      );

      await cubit.register(
        name: 'أحمد',
        phone: '102233558',
        countryCode: '+20',
        email: 'test@example.com',
        password: 'password123',
        confirmPassword: 'different_password',
      );
      cubit.close();
    });

    test('register flow then verify OTP succeeds', () async {
      final cubit = AuthCubit(authService: AuthService());

      await cubit.register(
        name: 'أحمد',
        phone: '102233558',
        countryCode: '+20',
        email: 'ahmed@gmail.com',
        password: 'password123',
        confirmPassword: 'password123',
      );

      expect(cubit.state.status, AuthStatus.registeredPendingOtp);
      expect(cubit.state.pendingEmail, 'ahmed@gmail.com');

      await cubit.verifyEmailOtp(otp: '123456');
      expect(cubit.state.status, AuthStatus.otpVerified);
      expect(cubit.state.user, isNotNull);
      cubit.close();
    });

    test('forgot password 3 steps flow', () async {
      final cubit = AuthCubit(authService: AuthService());

      await cubit.sendForgotPasswordCode(email: 'user@example.com');
      expect(cubit.state.status, AuthStatus.forgotPasswordCodeSent);
      expect(cubit.state.forgotPasswordStep, 2);

      await cubit.verifyForgotPasswordOtp(otp: '123456');
      expect(cubit.state.status, AuthStatus.forgotPasswordOtpVerified);
      expect(cubit.state.forgotPasswordStep, 3);

      await cubit.resetPassword(
        newPassword: 'newpassword123',
        confirmPassword: 'newpassword123',
      );
      expect(cubit.state.status, AuthStatus.passwordResetSuccess);
      expect(cubit.state.forgotPasswordStep, 1);
      cubit.close();
    });
  });
}
