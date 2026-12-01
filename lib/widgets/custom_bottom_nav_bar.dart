import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CustomBottomNavBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const CustomBottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        border: const Border(
          top: BorderSide(color: Color(0xFFE5E7EB), width: 1),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 12,
            offset: const Offset(0, -3),
          ),
        ],
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildNavItem(
                index: 0,
                outlineSvgAsset: 'assets/icons/home-2.svg',
                boldSvgAsset: 'assets/icons/home_bold.svg',
                label: 'الرئيسية',
              ),
              _buildNavItem(
                index: 1,
                outlineSvgAsset: 'assets/icons/box (1).svg',
                label: 'طلباتي',
              ),
              _buildNavItem(
                index: 2,
                outlineSvgAsset: 'assets/icons/shopping-cart.svg',
                label: 'العربة',
              ),
              _buildNavItem(
                index: 3,
                outlineSvgAsset: 'assets/icons/profile.svg',
                label: 'حسابي',
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem({
    required int index,
    required String outlineSvgAsset,
    String? boldSvgAsset,
    required String label,
  }) {
    final isSelected = currentIndex == index;
    final color = isSelected
        ? const Color(0xFF111827)
        : const Color(0xFF919191);

    final currentSvg = (isSelected && boldSvgAsset != null)
        ? boldSvgAsset
        : outlineSvgAsset;

    return InkWell(
      onTap: () => onTap(index),
      borderRadius: BorderRadius.circular(16),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 150),
              transitionBuilder: (child, anim) =>
                  ScaleTransition(scale: anim, child: child),
              child: SvgPicture.asset(
                currentSvg,
                key: ValueKey('$index-$isSelected'),
                width: 24,
                height: 24,
                colorFilter: ColorFilter.mode(
                  color,
                  BlendMode.srcIn,
                ),
              ),
            ),
            const SizedBox(height: 4),
            AnimatedDefaultTextStyle(
              duration: const Duration(milliseconds: 160),
              style: TextStyle(
                fontSize: 11,
                fontWeight: isSelected ? FontWeight.w800 : FontWeight.w500,
                color: color,
              ),
              child: Text(label),
            ),
          ],
        ),
      ),
    );
  }
}
