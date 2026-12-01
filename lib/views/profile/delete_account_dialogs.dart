import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../controllers/auth/auth_cubit.dart';
import '../../widgets/app_butoom.dart';
import '../../widgets/text_field.dart';
import '../auth/forgot_password_view.dart';
import '../home_view.dart';

class DeleteAccountDialogs {
  static void showConfirmDeleteSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (bottomSheetContext) => const _ConfirmDeleteSheet(),
    );
  }

  static void showConfirmIdentitySheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (bottomSheetContext) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(bottomSheetContext).viewInsets.bottom,
        ),
        child: const _ConfirmIdentitySheet(),
      ),
    );
  }

  static void showDeleteSuccessDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) => const _DeleteSuccessDialog(),
    );
  }
}

class _ConfirmDeleteSheet extends StatefulWidget {
  const _ConfirmDeleteSheet();

  @override
  State<_ConfirmDeleteSheet> createState() => _ConfirmDeleteSheetState();
}

class _ConfirmDeleteSheetState extends State<_ConfirmDeleteSheet> {
  bool _isConfirmed = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(24),
          topRight: Radius.circular(24),
        ),
      ),
      child: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Handle bar
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: const Color(0xFFE5E7EB),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 20),

            // Warning Icon Badge
            CircleAvatar(
              radius: 32,
              backgroundColor: const Color(0xFFFEE2E2),
              child: Icon(
                Icons.warning_amber_rounded,
                color: Colors.red.shade700,
                size: 34,
              ),
            ),
            const SizedBox(height: 16),

            const Text(
              'تأكيد حذف الحساب',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFF111111),
              ),
            ),
            const SizedBox(height: 8),

            const Text(
              'سيتم حذف حسابك وجميع بياناتك بشكل نهائي ولا يمكن استعادتها.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 13,
                height: 1.5,
                color: Color(0xFF6B7280),
              ),
            ),
            const SizedBox(height: 20),

            // Checkbox
            InkWell(
              onTap: () {
                setState(() {
                  _isConfirmed = !_isConfirmed;
                });
              },
              borderRadius: BorderRadius.circular(8),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Row(
                  children: [
                    Checkbox(
                      value: _isConfirmed,
                      activeColor: Colors.red.shade700,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(4),
                      ),
                      onChanged: (val) {
                        setState(() {
                          _isConfirmed = val ?? false;
                        });
                      },
                    ),
                    const Expanded(
                      child: Text(
                        'لقد فهمت أن هذا الإجراء نهائي.',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                          color: Color(0xFF111111),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Action Buttons
            AppButton(
              text: 'حذف الحساب',
              enabled: _isConfirmed,
              backgroundColor: Colors.red.shade700,
              onPressed: _isConfirmed
                  ? () {
                      Navigator.pop(context);
                      DeleteAccountDialogs.showConfirmIdentitySheet(context);
                    }
                  : null,
            ),
            const SizedBox(height: 10),

            SizedBox(
              width: double.infinity,
              height: 50,
              child: OutlinedButton(
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: Color(0xFFE5E7EB)),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () => Navigator.pop(context),
                child: const Text(
                  'إلغاء',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF111111),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ConfirmIdentitySheet extends StatefulWidget {
  const _ConfirmIdentitySheet();

  @override
  State<_ConfirmIdentitySheet> createState() => _ConfirmIdentitySheetState();
}

class _ConfirmIdentitySheetState extends State<_ConfirmIdentitySheet> {
  final _passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  bool _isLoading = false;

  @override
  void dispose() {
    _passwordController.dispose();
    super.dispose();
  }

  void _onVerifyPressed(BuildContext context) async {
    if (_formKey.currentState?.validate() ?? false) {
      setState(() {
        _isLoading = true;
      });

      final success = await context.read<AuthCubit>().deleteAccount(
            password: _passwordController.text,
          );

      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }

      if (success && context.mounted) {
        Navigator.pop(context); // close sheet
        DeleteAccountDialogs.showDeleteSuccessDialog(context);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(24),
          topRight: Radius.circular(24),
        ),
      ),
      child: SafeArea(
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: const Color(0xFFE5E7EB),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: 20),

              Center(
                child: CircleAvatar(
                  radius: 32,
                  backgroundColor: const Color(0xFFF3F4F6),
                  child: const Icon(
                    Icons.lock_outline,
                    color: Color(0xFF111111),
                    size: 30,
                  ),
                ),
              ),
              const SizedBox(height: 16),

              const Text(
                'تأكيد الهوية',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF111111),
                ),
              ),
              const SizedBox(height: 8),

              const Text(
                'لحماية حسابك، يرجى تأكيد هويتك قبل المتابعة.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 13,
                  color: Color(0xFF6B7280),
                ),
              ),
              const SizedBox(height: 24),

              TextFieldWidget(
                label: 'كلمة المرور',
                hintText: 'ادخل كلمة المرور',
                controller: _passwordController,
                isPassword: true,
                validator: (val) {
                  if (val == null || val.trim().isEmpty) {
                    return 'يرجى إدخال كلمة المرور';
                  }
                  return null;
                },
              ),

              Align(
                alignment: AlignmentDirectional.centerStart,
                child: TextButton(
                  style: TextButton.styleFrom(padding: EdgeInsets.zero),
                  onPressed: () {
                    Navigator.pop(context);
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const ForgotPasswordView()),
                    );
                  },
                  child: const Text(
                    'هل نسيت كلمة المرور ؟',
                    style: TextStyle(
                      fontSize: 12,
                      color: Color(0xFF6B7280),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),

              AppButton(
                text: 'تحقق',
                isLoading: _isLoading,
                onPressed: () => _onVerifyPressed(context),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DeleteSuccessDialog extends StatelessWidget {
  const _DeleteSuccessDialog();

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 72,
              height: 72,
              decoration: const BoxDecoration(
                color: Color(0xFF111111),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.check,
                color: Colors.white,
                size: 38,
              ),
            ),
            const SizedBox(height: 20),

            const Text(
              'تم حذف الحساب بنجاح',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFF111111),
              ),
            ),
            const SizedBox(height: 10),

            const Text(
              'تم حذف حسابك وبياناتك بنجاح، نأمل أن نراك مرة أخرى قريباً.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 13,
                height: 1.5,
                color: Color(0xFF6B7280),
              ),
            ),
            const SizedBox(height: 24),

            AppButton(
              text: 'العودة للصفحة الرئيسية',
              onPressed: () {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (_) => const HomeView()),
                  (route) => false,
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
