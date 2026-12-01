import 'package:flutter/material.dart';
import '../../widgets/app_back.dart';
import '../../widgets/app_butoom.dart';
import 'login_view.dart';

class AccountCreatedSuccessView extends StatelessWidget {
  const AccountCreatedSuccessView({super.key});

  @override
  Widget build(BuildContext context) {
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
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24,vertical: 46),
          child: Column(
            crossAxisAlignment: .center,
            children: [
              Image.asset('assets/images/compleat_done.gif'),
              const Text(
                'تم إنشاء الحساب!',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF111111),
                ),
              ),
              const SizedBox(height: 13),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: Text(
                  'حسابك جاهز الآن، ابدأ باكتشاف تشكيلتنا\n المميزة من البدل والقمصان.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w400,
                    height: 1.6,
                    color: Color(0xFF6B7280),
                  ),
                ),
              ),
             SizedBox(height: 38,),
              AppButton(
                text: 'المتابعة لتسجيل الدخول',
                onPressed: () {
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const LoginView(),
                    ),
                    (route) => false,
                  );
                },
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}
