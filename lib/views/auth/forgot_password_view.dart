import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../controllers/auth/auth_cubit.dart';
import '../../controllers/auth/auth_state.dart';
import '../../widgets/app_back.dart';
import '../../widgets/app_butoom.dart';
import '../../widgets/custom_otp_input.dart';
import '../../widgets/text_field.dart';
import 'login_view.dart';

class ForgotPasswordView extends StatefulWidget {
  const ForgotPasswordView({super.key});

  @override
  State<ForgotPasswordView> createState() => _ForgotPasswordViewState();
}

class _ForgotPasswordViewState extends State<ForgotPasswordView> {
  final _emailFormKey = GlobalKey<FormState>();
  final _passwordFormKey = GlobalKey<FormState>();

  final _emailController = TextEditingController();
  final _otpController = TextEditingController();
  final _newPasswordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  bool _isOtpComplete = false;

  @override
  void dispose() {
    _emailController.dispose();
    _otpController.dispose();
    _newPasswordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _onBackPressed(BuildContext context, int currentStep) {
    if (currentStep > 1) {
      context.read<AuthCubit>().setForgotPasswordStep(currentStep - 1);
    } else {
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthCubit, AuthState>(
      listener: (context, state) {
        if (state.status == AuthStatus.passwordResetSuccess) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text(
                'تم تغيير كلمة المرور بنجاح! يمكنك الآن تسجيل الدخول.',
              ),
              backgroundColor: Colors.green,
              behavior: SnackBarBehavior.floating,
            ),
          );
          Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(builder: (_) => const LoginView()),
            (route) => false,
          );
        } else if (state.status == AuthStatus.error &&
            state.errorMessage != null) {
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
        final step = state.forgotPasswordStep;
        final isLoading = state.status == AuthStatus.loading;

        return PopScope(
          canPop: step == 1,
          onPopInvokedWithResult: (didPop, _) {
            if (!didPop && step > 1) {
              context.read<AuthCubit>().setForgotPasswordStep(step - 1);
            }
          },
          child: Scaffold(
            backgroundColor: Colors.white,
            appBar: AppBar(
              backgroundColor: Colors.white,
              elevation: 0,
              automaticallyImplyLeading: false,
              titleSpacing: 16,
              title: Row(
                children: [
                  AppBack(onTap: () => _onBackPressed(context, step)),
                  const Expanded(
                    child: Center(
                      child: Text(
                        'نسيت كلمة المرور',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w500,
                          color: Color(0xFF000000),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 36), // balances back button
                ],
              ),
            ),
            body: SafeArea(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 16,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Step header (e.g. "خطوة 1 / 3")
                    Center(
                      child: Text(
                        'خطوة $step / 3',
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          color: Color(0xFF8E8EA9),
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),

                    // 3-segment progress bar
                    Row(
                      children: [
                        Expanded(
                          child: Container(
                            height: 3.5,
                            decoration: BoxDecoration(
                              color: const Color(0xFF111111),
                              borderRadius: BorderRadius.circular(2),
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Container(
                            height: 3.5,
                            decoration: BoxDecoration(
                              color: step >= 2
                                  ? const Color(0xFF111111)
                                  : const Color(0xFFE5E7EB),
                              borderRadius: BorderRadius.circular(2),
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Container(
                            height: 3.5,
                            decoration: BoxDecoration(
                              color: step >= 3
                                  ? const Color(0xFF111111)
                                  : const Color(0xFFE5E7EB),
                              borderRadius: BorderRadius.circular(2),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 36),

                    // Step 1: Enter Email
                    if (step == 1) ...[
                      const Text(
                        'نسيت كلمة المرور؟',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.w500,
                          color: Color(0xFF000000),
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'أدخل بريدك الإلكتروني لإرسال رمز تحقق آمن.',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w400,
                          color: Color(0xFF000000),
                        ),
                      ),
                      const SizedBox(height: 28),
                      Form(
                        key: _emailFormKey,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'البريد الإلكتروني',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                                color: Color(0xFF000000),
                              ),
                            ),
                            const SizedBox(height: 8),
                            TextFieldWidget(
                              hintText: 'Name@example.com',
                              controller: _emailController,
                              keyboardType: TextInputType.emailAddress,
                              prefixIcon: SvgPicture.asset(
                                'assets/icons/email.svg',
                                width: 20,
                                height: 20,
                              ),
                              validator: (value) {
                                if (value == null || value.trim().isEmpty) {
                                  return 'يرجى إدخال البريد الإلكتروني';
                                }
                                if (!value.contains('@') || !value.contains('.')) {
                                  return 'يرجى إدخال بريد إلكتروني صحيح';
                                }
                                return null;
                              },
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 24),
                      AppButton(
                        text: 'إرسال رابط',
                        isLoading: isLoading,
                        onPressed: () {
                          if (_emailFormKey.currentState?.validate() ?? false) {
                            context.read<AuthCubit>().sendForgotPasswordCode(
                              email: _emailController.text,
                            );
                          }
                        },
                      ),
                    ]
                    // Step 2: OTP Verification
                    else if (step == 2) ...[
                      Text(
                        'رمز التحقق',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF000000),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'تم إرسال الرمز إلي ${_emailController.text.isNotEmpty ? _emailController.text : state.pendingEmail}',
                        textAlign: TextAlign.start,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w400,
                          color: Color(0xFF000000),
                        ),
                      ),
                      const SizedBox(height: 32),
                      CustomOtpInput(
                        controller: _otpController,
                        onChanged: (val) {
                          setState(() {
                            _isOtpComplete = val.length == 6;
                          });
                        },
                        onCompleted: (val) {
                          setState(() {
                            _isOtpComplete = true;
                          });
                        },
                      ),
                      const SizedBox(height: 36),
                      AppButton(
                        text: 'تحقق ومتابعه',
                        enabled: _isOtpComplete,
                        isLoading: isLoading,
                        onPressed: _isOtpComplete
                            ? () {
                                context
                                    .read<AuthCubit>()
                                    .verifyForgotPasswordOtp(
                                      otp: _otpController.text,
                                    );
                              }
                            : null,
                      ),
                    ]
                    // Step 3: Enter New Password
                    else if (step == 3) ...[
                      Form(
                        key: _passwordFormKey,
                        child: Column(
                          crossAxisAlignment: .start,
                          children: [
                            Text('كلمة المرور',style:
                              TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                  color: Color(0xff000000)
                              ),),
                            SizedBox(height: 8,),
                            TextFieldWidget(
                              hintText: '........',
                              controller: _newPasswordController,
                              isPassword: true,
                              validator: (value) {
                                if (value == null || value.trim().isEmpty) {
                                  return 'يرجى إدخال كلمة المرور';
                                }
                                if (value.trim().length < 6) {
                                  return 'كلمة المرور يجب ألا تقل عن 6 أحرف';
                                }
                                return null;
                              },
                            ),
                            Text('تأكيد كلمة المرور',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              color: Color(0xff000000)
                            ),
                            ),
                            SizedBox(height: 8,),
                            TextFieldWidget(
                              hintText: '........',
                              controller: _confirmPasswordController,
                              isPassword: true,
                              validator: (value) {
                                if (value == null || value.trim().isEmpty) {
                                  return 'يرجى تأكيد كلمة المرور';
                                }
                                if (value != _newPasswordController.text) {
                                  return 'كلمتا المرور غير متطابقتين';
                                }
                                return null;
                              },
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 24),
                      AppButton(
                        text: 'تأكيد كلمة المرور الجديدة',
                        isLoading: isLoading,
                        onPressed: () {
                          if (_passwordFormKey.currentState?.validate() ??
                              false) {
                            context.read<AuthCubit>().resetPassword(
                              newPassword: _newPasswordController.text,
                              confirmPassword: _confirmPasswordController.text,
                            );
                          }
                        },
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
