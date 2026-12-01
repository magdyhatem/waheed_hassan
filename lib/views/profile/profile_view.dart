import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../controllers/auth/auth_cubit.dart';
import '../../controllers/auth/auth_state.dart';
import '../auth/login_view.dart';
import 'delete_account_dialogs.dart';
import 'privacy_view.dart';
import 'terms_view.dart';

class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthCubit, AuthState>(
      builder: (context, state) {
        final user = state.user;
        final isLoggedIn = state.status == AuthStatus.authenticated && user != null;

        return Scaffold(
          backgroundColor: Colors.white,
          appBar: AppBar(
            backgroundColor: Colors.white,
            elevation: 0,
            automaticallyImplyLeading: false,
            title: const Text(
              'حسابي',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFF111111),
              ),
            ),
            centerTitle: true,
          ),
          body: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            child: isLoggedIn ? _buildLoggedInView(context, user) : _buildGuestView(context),
          ),
        );
      },
    );
  }

  // Guest State (Screen 3)
  Widget _buildGuestView(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Welcome Card
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: const Color(0xFFF9FAFB),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: const Color(0xFFE5E7EB)),
          ),
          child: Column(
            children: [
              const Text(
                'أهلاً بك في وحيد!',
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF111111),
                ),
              ),
              const SizedBox(height: 6),
              const Text(
                'تسجيل دخولك يساعدك في إتمام تجربة مشترياتك',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 12,
                  color: Color(0xFF6B7280),
                ),
              ),
              const SizedBox(height: 18),
              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF111111),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  icon: const Icon(Icons.login, size: 18),
                  label: const Text(
                    'تسجيل الدخول / إنشاء حساب',
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const LoginView()),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),

        // Settings Section
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 4, vertical: 8),
          child: Text(
            'الإعدادات',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: Color(0xFF111111),
            ),
          ),
        ),

        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: const Color(0xFFF3F4F6)),
          ),
          child: Column(
            children: [
              _ProfileItem(
                icon: Icons.language,
                title: 'اللغة',
                trailingText: 'الإنجليزية',
                onTap: () {},
              ),
              const Divider(height: 1, indent: 16, endIndent: 16, color: Color(0xFFF3F4F6)),
              _ProfileItem(
                icon: Icons.headset_mic_outlined,
                title: 'مركز المساعدة',
                onTap: () {},
              ),
              const Divider(height: 1, indent: 16, endIndent: 16, color: Color(0xFFF3F4F6)),
              _ProfileItem(
                icon: Icons.description_outlined,
                title: 'الشروط والأحكام',
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const TermsView()),
                  );
                },
              ),
              const Divider(height: 1, indent: 16, endIndent: 16, color: Color(0xFFF3F4F6)),
              _ProfileItem(
                icon: Icons.verified_user_outlined,
                title: 'سياسة الخصوصية',
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const PrivacyView()),
                  );
                },
              ),
            ],
          ),
        ),
      ],
    );
  }

  // Logged-in State (Screen 4)
  Widget _buildLoggedInView(BuildContext context, dynamic user) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // Profile Avatar
        CircleAvatar(
          radius: 42,
          backgroundColor: const Color(0xFFF3F4F6),
          child: const Icon(
            Icons.person,
            size: 46,
            color: Color(0xFF6B7280),
          ),
        ),
        const SizedBox(height: 10),
        Text(
          user.name.isNotEmpty ? user.name : 'أحمد محمد',
          style: const TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.bold,
            color: Color(0xFF111111),
          ),
        ),
        const SizedBox(height: 24),

        // Menu items card
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: const Color(0xFFF3F4F6)),
          ),
          child: Column(
            children: [
              _ProfileItem(
                icon: Icons.person_outline,
                title: 'تعديل الملف الشخصي',
                onTap: () {},
              ),
              const Divider(height: 1, indent: 16, endIndent: 16, color: Color(0xFFF3F4F6)),
              _ProfileItem(
                icon: Icons.language,
                title: 'اللغة',
                trailingText: 'الإنجليزية',
                onTap: () {},
              ),
              const Divider(height: 1, indent: 16, endIndent: 16, color: Color(0xFFF3F4F6)),
              _ProfileItem(
                icon: Icons.favorite_border,
                title: 'المفضلة',
                onTap: () {},
              ),
              const Divider(height: 1, indent: 16, endIndent: 16, color: Color(0xFFF3F4F6)),
              _ProfileItem(
                icon: Icons.location_on_outlined,
                title: 'عناويني',
                onTap: () {},
              ),
              const Divider(height: 1, indent: 16, endIndent: 16, color: Color(0xFFF3F4F6)),
              _ProfileItem(
                icon: Icons.headset_mic_outlined,
                title: 'مركز المساعدة',
                onTap: () {},
              ),
              const Divider(height: 1, indent: 16, endIndent: 16, color: Color(0xFFF3F4F6)),
              _ProfileItem(
                icon: Icons.description_outlined,
                title: 'الشروط والأحكام',
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const TermsView()),
                  );
                },
              ),
              const Divider(height: 1, indent: 16, endIndent: 16, color: Color(0xFFF3F4F6)),
              _ProfileItem(
                icon: Icons.verified_user_outlined,
                title: 'سياسة الخصوصية',
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const PrivacyView()),
                  );
                },
              ),
              const Divider(height: 1, indent: 16, endIndent: 16, color: Color(0xFFF3F4F6)),
              _ProfileItem(
                icon: Icons.delete_outline,
                iconColor: Colors.red.shade700,
                title: 'حذف الحساب',
                titleColor: Colors.red.shade700,
                onTap: () {
                  DeleteAccountDialogs.showConfirmDeleteSheet(context);
                },
              ),
            ],
          ),
        ),
        const SizedBox(height: 28),

        // Logout Button
        SizedBox(
          width: double.infinity,
          height: 48,
          child: ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFFEE2E2),
              foregroundColor: Colors.red.shade700,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            icon: const Icon(Icons.logout, size: 18),
            label: const Text(
              'تسجيل الخروج',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
              ),
            ),
            onPressed: () async {
              await context.read<AuthCubit>().logout();
              if (context.mounted) {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (_) => const LoginView()),
                  (route) => false,
                );
              }
            },
          ),
        ),
        const SizedBox(height: 20),
      ],
    );
  }
}

class _ProfileItem extends StatelessWidget {
  final IconData icon;
  final Color? iconColor;
  final String title;
  final Color? titleColor;
  final String? trailingText;
  final VoidCallback onTap;

  const _ProfileItem({
    required this.icon,
    this.iconColor,
    required this.title,
    this.titleColor,
    this.trailingText,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            Icon(
              icon,
              size: 20,
              color: iconColor ?? const Color(0xFF111111),
            ),
            const SizedBox(width: 14),
            Text(
              title,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: titleColor ?? const Color(0xFF111111),
              ),
            ),
            const Spacer(),
            if (trailingText != null) ...[
              Text(
                trailingText!,
                style: const TextStyle(
                  fontSize: 12,
                  color: Color(0xFF9CA3AF),
                ),
              ),
              const SizedBox(width: 6),
            ],
            const Icon(
              Icons.arrow_forward_ios,
              size: 13,
              color: Color(0xFFD1D5DB),
            ),
          ],
        ),
      ),
    );
  }
}
