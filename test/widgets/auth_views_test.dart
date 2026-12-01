import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:waheed_hassan/controllers/auth/auth_cubit.dart';
import 'package:waheed_hassan/core/utils/cash_helper.dart';
import 'package:waheed_hassan/views/auth/account_created_success_view.dart';
import 'package:waheed_hassan/views/auth/auth_welcome_view.dart';
import 'package:waheed_hassan/views/auth/forgot_password_view.dart';
import 'package:waheed_hassan/views/auth/login_view.dart';
import 'package:waheed_hassan/views/auth/register_view.dart';
import 'package:waheed_hassan/views/auth/verify_email_view.dart';

Widget _buildTestableWidget(Widget child, {AuthCubit? cubit}) {
  return BlocProvider(
    create: (_) => cubit ?? AuthCubit(),
    child: MaterialApp(
      locale: const Locale('ar'),
      supportedLocales: const [Locale('ar'), Locale('en')],
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      home: Directionality(
        textDirection: TextDirection.rtl,
        child: child,
      ),
    ),
  );
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await CacheHelper.init();
  });

  testWidgets('AuthWelcomeView displays title and button', (tester) async {
    await tester.pumpWidget(_buildTestableWidget(const AuthWelcomeView()));
    await tester.pumpAndSettle();

    expect(find.text('إطلالة تليق بك'), findsOneWidget);
    expect(find.text('البدء الآن'), findsOneWidget);
  });

  testWidgets('LoginView displays login form and fields', (tester) async {
    await tester.pumpWidget(_buildTestableWidget(const LoginView()));
    await tester.pumpAndSettle();

    expect(find.text('تسجيل الدخول'), findsAtLeastNWidgets(1));
    expect(find.text('البريد الإلكتروني'), findsOneWidget);
    expect(find.text('كلمة المرور'), findsAtLeastNWidgets(1));
    expect(find.text('هل نسيت كلمة المرور ؟'), findsOneWidget);
    expect(find.text('أو تابع بواسطة'), findsOneWidget);
  });

  testWidgets('RegisterView displays registration fields', (tester) async {
    await tester.pumpWidget(_buildTestableWidget(const RegisterView()));
    await tester.pumpAndSettle();

    expect(find.text('إنشاء حساب'), findsAtLeastNWidgets(1));
    expect(find.text('الاسم بالكامل'), findsOneWidget);
    expect(find.text('رقم الهاتف'), findsOneWidget);
    expect(find.text('تأكيد كلمة المرور'), findsOneWidget);
  });

  testWidgets('VerifyEmailView displays verification header and verify button', (tester) async {
    await tester.pumpWidget(_buildTestableWidget(const VerifyEmailView()));
    await tester.pump();

    expect(find.text('تأكيد البريد الإلكتروني'), findsOneWidget);
    expect(find.text('تحقق'), findsOneWidget);
  });

  testWidgets('AccountCreatedSuccessView displays success message and continue button', (tester) async {
    await tester.pumpWidget(_buildTestableWidget(const AccountCreatedSuccessView()));
    await tester.pumpAndSettle();

    expect(find.text('تم إنشاء الحساب!'), findsOneWidget);
    expect(find.text('المتابعة لتسجيل الدخول'), findsOneWidget);
  });

  testWidgets('ForgotPasswordView step 1 displays email field and submit button', (tester) async {
    await tester.pumpWidget(_buildTestableWidget(const ForgotPasswordView()));
    await tester.pumpAndSettle();

    expect(find.text('نسيت كلمة المرور'), findsOneWidget);
    expect(find.text('خطوة 1 / 3'), findsOneWidget);
    expect(find.text('إرسال رابط'), findsOneWidget);
  });
}
