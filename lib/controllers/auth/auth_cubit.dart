import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../core/utils/cash_helper.dart';
import '../../services/auth_service.dart';
import 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  final AuthService _authService;
  Timer? _timer;

  AuthCubit({AuthService? authService})
      : _authService = authService ?? AuthService(),
        super(const AuthState()) {
    _initCurrentUser();
  }

  void _initCurrentUser() {
    final cached = CacheHelper.getUserData();
    if (cached != null && CacheHelper.isAuth) {
      emit(state.copyWith(
        status: AuthStatus.authenticated,
        user: cached,
      ));
    }
  }

  Future<void> login({
    required String email,
    required String password,
  }) async {
    emit(state.copyWith(status: AuthStatus.loading, errorMessage: null));
    try {
      final user = await _authService.login(email: email, password: password);
      emit(state.copyWith(
        status: AuthStatus.authenticated,
        user: user,
      ));
    } catch (e) {
      emit(state.copyWith(
        status: AuthStatus.error,
        errorMessage: _cleanErrorMessage(e),
      ));
    }
  }

  Future<void> register({
    required String name,
    required String phone,
    required String countryCode,
    required String email,
    required String password,
    required String confirmPassword,
  }) async {
    if (password != confirmPassword) {
      emit(state.copyWith(
        status: AuthStatus.error,
        errorMessage: 'كلمتا المرور غير متطابقتين',
      ));
      return;
    }

    emit(state.copyWith(status: AuthStatus.loading, errorMessage: null));
    try {
      await _authService.register(
        name: name,
        phone: phone,
        countryCode: countryCode,
        email: email,
        password: password,
      );
      emit(state.copyWith(
        status: AuthStatus.registeredPendingOtp,
        pendingEmail: email.trim(),
      ));
      startResendTimer();
    } catch (e) {
      emit(state.copyWith(
        status: AuthStatus.error,
        errorMessage: _cleanErrorMessage(e),
      ));
    }
  }

  Future<void> verifyEmailOtp({required String otp}) async {
    emit(state.copyWith(status: AuthStatus.loading, errorMessage: null));
    try {
      final user = await _authService.verifyEmailOtp(
        email: state.pendingEmail,
        otp: otp,
      );
      _timer?.cancel();
      emit(state.copyWith(
        status: AuthStatus.otpVerified,
        user: user,
      ));
    } catch (e) {
      emit(state.copyWith(
        status: AuthStatus.error,
        errorMessage: _cleanErrorMessage(e),
      ));
    }
  }

  Future<void> resendVerificationOtp() async {
    if (!state.canResendOtp) return;
    try {
      await _authService.resendEmailOtp(email: state.pendingEmail);
      startResendTimer();
    } catch (e) {
      emit(state.copyWith(
        status: AuthStatus.error,
        errorMessage: _cleanErrorMessage(e),
      ));
    }
  }

  void startResendTimer() {
    _timer?.cancel();
    emit(state.copyWith(resendTimerSeconds: 30, canResendOtp: false));
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (isClosed) {
        timer.cancel();
        return;
      }
      final remaining = state.resendTimerSeconds - 1;
      if (remaining <= 0) {
        timer.cancel();
        emit(state.copyWith(resendTimerSeconds: 0, canResendOtp: true));
      } else {
        emit(state.copyWith(resendTimerSeconds: remaining, canResendOtp: false));
      }
    });
  }

  Future<void> sendForgotPasswordCode({required String email}) async {
    emit(state.copyWith(status: AuthStatus.loading, errorMessage: null));
    try {
      await _authService.sendForgotPasswordOtp(email: email);
      emit(state.copyWith(
        status: AuthStatus.forgotPasswordCodeSent,
        pendingEmail: email.trim(),
        forgotPasswordStep: 2,
      ));
    } catch (e) {
      emit(state.copyWith(
        status: AuthStatus.error,
        errorMessage: _cleanErrorMessage(e),
      ));
    }
  }

  Future<void> verifyForgotPasswordOtp({required String otp}) async {
    emit(state.copyWith(status: AuthStatus.loading, errorMessage: null));
    try {
      await _authService.verifyForgotPasswordOtp(
        email: state.pendingEmail,
        otp: otp,
      );
      emit(state.copyWith(
        status: AuthStatus.forgotPasswordOtpVerified,
        forgotPasswordStep: 3,
      ));
    } catch (e) {
      emit(state.copyWith(
        status: AuthStatus.error,
        errorMessage: _cleanErrorMessage(e),
      ));
    }
  }

  Future<void> resetPassword({
    required String newPassword,
    required String confirmPassword,
  }) async {
    if (newPassword != confirmPassword) {
      emit(state.copyWith(
        status: AuthStatus.error,
        errorMessage: 'كلمتا المرور غير متطابقتين',
      ));
      return;
    }

    emit(state.copyWith(status: AuthStatus.loading, errorMessage: null));
    try {
      await _authService.resetPassword(
        email: state.pendingEmail,
        newPassword: newPassword,
      );
      emit(state.copyWith(
        status: AuthStatus.passwordResetSuccess,
        forgotPasswordStep: 1,
      ));
    } catch (e) {
      emit(state.copyWith(
        status: AuthStatus.error,
        errorMessage: _cleanErrorMessage(e),
      ));
    }
  }

  void setForgotPasswordStep(int step) {
    emit(state.copyWith(forgotPasswordStep: step, errorMessage: null));
  }

  Future<void> socialLogin(String provider) async {
    emit(state.copyWith(status: AuthStatus.loading, errorMessage: null));
    try {
      final user = await _authService.socialLogin(provider: provider);
      emit(state.copyWith(
        status: AuthStatus.authenticated,
        user: user,
      ));
    } catch (e) {
      emit(state.copyWith(
        status: AuthStatus.error,
        errorMessage: _cleanErrorMessage(e),
      ));
    }
  }

  void clearError() {
    emit(state.copyWith(errorMessage: null));
  }

  Future<bool> deleteAccount({required String password}) async {
    emit(state.copyWith(status: AuthStatus.loading, errorMessage: null));
    try {
      await _authService.deleteAccount(password: password);
      emit(state.copyWith(
        status: AuthStatus.accountDeleted,
        user: null,
      ));
      return true;
    } catch (e) {
      emit(state.copyWith(
        status: AuthStatus.error,
        errorMessage: _cleanErrorMessage(e),
      ));
      return false;
    }
  }

  Future<void> logout() async {
    await _authService.logout();
    emit(const AuthState());
  }

  String _cleanErrorMessage(Object error) {
    final message = error.toString();
    if (message.startsWith('Exception: ')) {
      return message.substring(11);
    }
    return message;
  }

  @override
  Future<void> close() {
    _timer?.cancel();
    return super.close();
  }
}
