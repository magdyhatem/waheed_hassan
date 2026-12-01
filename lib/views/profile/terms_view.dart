import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../widgets/app_back.dart';

class TermsView extends StatelessWidget {
  const TermsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        automaticallyImplyLeading: false,
        titleSpacing: 16,
        title: const Row(
          children: [
            AppBack(),
            Expanded(
              child: Center(
                child: Text(
                  'الشروط والأحكام',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF111111),
                  ),
                ),
              ),
            ),
            SizedBox(width: 36),
          ],
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 24),
              Center(
                child: SvgPicture.asset(
                  'assets/icons/lobo_text.svg',
                  height: 50,
                  width: 160,
                ),
              ),
              const SizedBox(height: 36),
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: const Color(0xFFF9FAFB),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: const Color(0xFFE5E7EB)),
                ),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'شروط الاستخدام والخدمة',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF111111),
                      ),
                    ),
                    SizedBox(height: 12),
                    Text(
                      'مرحباً بك في تطبيق وحيد حسن لبدل الرجال. باستخدامك لهذا التطبيق، فإنك توافق على الالتزام بالشروط والأحكام التالية:\n\n'
                      '1. الحساب الشخصي:\nأنت مسؤول عن الحفاظ على سرية معلومات حسابك وكلمة المرور الخاصة بك، وتقبل المسؤولية الكاملة عن أي أنشطة تحدث تحت حسابك.\n\n'
                      '2. الشراء والاستئجار:\nتخضع جميع طلبات الشراء وتأجير البدل لتوفر المنتجات والقياسات المحددة وسياسة الإرجاع والتأمين الموضحة عند كل طلب.\n\n'
                      '3. الأسعار والدفع:\nيتم عرض كافة الأسعار بالجنيه المصري وشاملة للضريبة المطبقة. يتم الدفع عبر الوسائل المعتمدة في التطبيق.\n\n'
                      '4. التعديلات:\nنحتفظ بالحق في تحديث وتعديل هذه الشروط في أي وقت مع إشعار المستخدمين عبر التطبيق.',
                      style: TextStyle(
                        fontSize: 13,
                        height: 1.7,
                        color: Color(0xFF4B5563),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
