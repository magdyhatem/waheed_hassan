import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class NotificationsView extends StatelessWidget {
  final bool isEmpty;

  const NotificationsView({
    super.key,
    this.isEmpty = true,
  });

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: const Color(0xFFFAFAFA),
        appBar: AppBar(
          backgroundColor: Colors.white,
          surfaceTintColor: Colors.transparent,
          elevation: 0,
          centerTitle: true,
          automaticallyImplyLeading: false,
          leading: Center(
            child: InkWell(
              onTap: () => Navigator.maybePop(context),
              borderRadius: BorderRadius.circular(24),
              child: Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white,
                  border: Border.all(color: const Color(0xFFE5E7EB), width: 1.2),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.03),
                      blurRadius: 6,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                alignment: Alignment.center,
                child: const Icon(
                  Icons.arrow_forward_ios_rounded,
                  size: 16,
                  color: Color(0xFF111111),
                  textDirection: TextDirection.ltr, // Guarantees arrow points right (>)
                ),
              ),
            ),
          ),
          title: const Text(
            'الإشعارات',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: Color(0xFF111827),
            ),
          ),
        ),
        body: isEmpty ? _buildEmptyState(context) : _buildNotificationsList(context),
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              'assets/images/mute_notifications.png',
              width: 105,
              height: 105,
              fit: BoxFit.contain,
              errorBuilder: (_, _, _) => Container(
                width: 100,
                height: 100,
                decoration: const BoxDecoration(
                  color: Color(0xFFF7F2E7),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.notifications_off_outlined,
                  color: Color(0xFFB88E4F),
                  size: 40,
                ),
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'لا توجد إشعارات حتى الآن',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w800,
                color: Color(0xFF111111),
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'ستظهر إشعاراتك هنا عند وصولها',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w400,
                color: Color(0xFF9CA3AF),
              ),
            ),
            const SizedBox(height: 28),
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.maybePop(context);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF111111),
                  foregroundColor: Colors.white,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text(
                  'استعرض التشكيلة',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildNotificationsList(BuildContext context) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Section: اليوم (Text on right, line on left)
          _buildSectionHeader('اليوم'),
          const SizedBox(height: 12),

          // Card 1
          _buildNotificationCard(
            title: 'اقترب موعد استلام البدلة',
            body: 'يمكنك استلام البدلة غدًا من فرع ميت غمر.',
            time: 'قبل 10 دقائق',
            iconBackgroundColor: const Color(0xFFEFF6FF),
            iconAsset: 'assets/icons/calendar_icon.svg',
          ),
          const SizedBox(height: 20),

          // Section: سابقاً (Text on right, line on left)
          _buildSectionHeader('سابقاً'),
          const SizedBox(height: 12),

          // Card 2
          _buildNotificationCard(
            title: 'تم تأكيد طلبك',
            body: 'تم تأكيد طلب شراء البدلة وسيتم تجهيزها قريبًا.',
            time: 'قبل 10 دقائق',
            iconBackgroundColor: const Color(0xFFFDF6E9),
            iconAsset: 'assets/icons/box (1).svg',
            iconColor: const Color(0xFFB88E4F),
          ),
          const SizedBox(height: 12),

          // Card 3
          _buildNotificationCard(
            title: 'اقترب موعد استلام البدلة',
            body: 'يمكنك استلام البدلة غدًا من فرع ميت غمر.',
            time: 'قبل 10 دقائق',
            iconBackgroundColor: const Color(0xFFEFF6FF),
            iconAsset: 'assets/icons/calendar_icon.svg',
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Row(
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w500,
            color: Color(0xFF9CA3AF),
          ),
        ),
        const SizedBox(width: 10),
        const Expanded(
          child: Divider(
            color: Color(0xFFE5E7EB),
            thickness: 0.8,
          ),
        ),
      ],
    );
  }

  Widget _buildNotificationCard({
    required String title,
    required String body,
    required String time,
    required Color iconBackgroundColor,
    required String iconAsset,
    Color? iconColor,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFF3F4F6), width: 1.2),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 1. Circle Icon on the RIGHT (start of row in RTL)
          Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(
              color: iconBackgroundColor,
              shape: BoxShape.circle,
            ),
            alignment: Alignment.center,
            child: SvgPicture.asset(
              iconAsset,
              width: 20,
              height: 20,
              colorFilter: iconColor != null
                  ? ColorFilter.mode(iconColor, BlendMode.srcIn)
                  : null,
            ),
          ),
          const SizedBox(width: 14),

          // 2. Text Details on the LEFT of the icon (end of row in RTL)
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 14.5,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF111827),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  body,
                  style: const TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w400,
                    color: Color(0xFF6B7280),
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  time,
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w500,
                    color: Color(0xFFB88E4F),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
