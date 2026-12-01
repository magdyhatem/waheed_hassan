import 'package:flutter/foundation.dart';
import '../../models/user_model.dart';

enum AuthStatus {
  initial,
  loading,
  authenticated,
  registeredPendingOtp,
  otpVerified,
  forgotPasswordCodeSent,
  forgotPasswordOtpVerified,
  passwordResetSuccess,
  accountDeleted,
  error,
}

@immutable
class AuthState {
  final AuthStatus status;
  final UserModel? user;
  final String pendingEmail;
  final String? errorMessage;
  final int forgotPasswordStep;
  final int resendTimerSeconds;
  final bool canResendOtp;

  const AuthState({
    this.status = AuthStatus.initial,
    this.user,
    this.pendingEmail = '',
    this.errorMessage,
    this.forgotPasswordStep = 1,
    this.resendTimerSeconds = 30,
    this.canResendOtp = false,
  });

  AuthState copyWith({
    AuthStatus? status,
    UserModel? user,
    String? pendingEmail,
    String? errorMessage,
    int? forgotPasswordStep,
    int? resendTimerSeconds,
    bool? canResendOtp,
  }) {
    return AuthState(
      status: status ?? this.status,
      user: user ?? this.user,
      pendingEmail: pendingEmail ?? this.pendingEmail,
      errorMessage: errorMessage,
      forgotPasswordStep: forgotPasswordStep ?? this.forgotPasswordStep,
      resendTimerSeconds: resendTimerSeconds ?? this.resendTimerSeconds,
      canResendOtp: canResendOtp ?? this.canResendOtp,
    );
  }
}
