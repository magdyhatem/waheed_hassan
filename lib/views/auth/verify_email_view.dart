import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../controllers/auth/auth_cubit.dart';
import '../../controllers/auth/auth_state.dart';
import '../../widgets/app_back.dart';
import '../../widgets/app_butoom.dart';
import '../../widgets/custom_otp_input.dart';
import 'account_created_success_view.dart';

class VerifyEmailView extends StatefulWidget {
  const VerifyEmailView({super.key});

  @override
  State<VerifyEmailView> createState() => _VerifyEmailViewState();
}

class _VerifyEmailViewState extends State<VerifyEmailView> {
  final _otpController = TextEditingController();
  bool _isComplete = false;

  @override
  void dispose() {
    _otpController.dispose();
    super.dispose();
  }

  void _onVerifyPressed(BuildContext context) {
    if (_otpController.text.length == 6) {
      context.read<AuthCubit>().verifyEmailOtp(otp: _otpController.text);
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthCubit, AuthState>(
      listener: (context, state) {
        if (state.status == AuthStatus.otpVerified) {
          Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(
              builder: (_) => const AccountCreatedSuccessView(),
            ),
            (route) => false,
          );
        } else if (state.status == AuthStatus.error && state.errorMessage != null) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.errorMessage!),
              backgroundColor: Colors.red,
              behavior: SnackBarBehavior.floating,
            ),
          );
        }
      },
      builder: (context, state) {
        final isLoading = state.status == AuthStatus.loading;
        final timerText = '00:${state.resendTimerSeconds.toString().padLeft(2, '0')}';

        return Scaffold(
          backgroundColor: Colors.white,
          appBar: AppBar(
            backgroundColor: Colors.white,
            elevation: 0,
            automaticallyImplyLeading: false,
            titleSpacing: 16,
            title: const AppBack(),
          ),
          body: SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const SizedBox(height: 16),
                  const Text(
                    'تأكيد البريد الإلكتروني',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF111111),
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'ادخل رمز التحقق المرسل إلي',
                    style: TextStyle(
                      fontSize: 13,
                      color: Color(0xFF6B7280),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    state.pendingEmail.isNotEmpty ? state.pendingEmail : 'example@gmail.com',
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF111111),
                    ),
                  ),
                  const SizedBox(height: 36),

                  // 6-digit OTP fields
                  CustomOtpInput(
                    controller: _otpController,
                    onChanged: (val) {
                      setState(() {
                        _isComplete = val.length == 6;
                      });
                    },
                    onCompleted: (val) {
                      setState(() {
                        _isComplete = true;
                      });
                    },
                  ),
                  const SizedBox(height: 24),

                  // Resend Code Section
                  const Text(
                    'لم تستلم الرمز ؟',
                    style: TextStyle(
                      fontSize: 13,
                      color: Color(0xFF6B7280),
                    ),
                  ),
                  const SizedBox(height: 6),
                  if (state.canResendOtp)
                    GestureDetector(
                      onTap: () {
                        context.read<AuthCubit>().resendVerificationOtp();
                      },
                      child: const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.refresh,
                            size: 16,
                            color: Color(0xFF111111),
                          ),
                          SizedBox(width: 4),
                          Text(
                            'إعادة الإرسال',
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF111111),
                            ),
                          ),
                        ],
                      ),
                    )
                  else
                    Text(
                      'إعادة الإرسال خلال $timerText',
                      style: const TextStyle(
                        fontSize: 13,
                        color: Color(0xFF9CA3AF),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  const SizedBox(height: 40),

                  // Verify Button
                  AppButton(
                    text: 'تحقق',
                    enabled: _isComplete,
                    isLoading: isLoading,
                    onPressed: _isComplete ? () => _onVerifyPressed(context) : null,
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
