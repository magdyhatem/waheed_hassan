import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../widgets/app_back.dart';

class PrivacyView extends StatelessWidget {
  const PrivacyView({super.key});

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
                  'سياسة الخصوصية',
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
                      'حماية بياناتك وخصوصيتك',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF111111),
                      ),
                    ),
                    SizedBox(height: 12),
                    Text(
                      'نحن نقدر ثقتكم بنا ونلتزم بحماية خصوصية بياناتكم ومعلوماتكم الشخصية:\n\n'
                      '1. جمع المعلومات:\nنقوم بجمع معلومات مثل الاسم، رقم الهاتف، والبريد الإلكتروني فقط لتسهيل عمليات التوصيل، المقاسات، والطلبات.\n\n'
                      '2. أمان البيانات:\nنستخدم تقنيات التشفير والبروتوكولات الأمنية لحماية معلومات الدفع والبيانات الشخصية من أي وصول غير مصرح به.\n\n'
                      '3. مشاركة البيانات:\nلا نقوم ببيع أو تأجير بياناتكم لأي طرف ثالث، وتقتصر المشاركة على شركاء التوصيل لإتمام توصيل طلباتكم بنجاح.\n\n'
                      '4. حق الحذف والتحكم:\nيحق لك تعديل بياناتك أو طلب حذف حسابك نهائياً في أي وقت من خلال إعدادات الحساب.',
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
