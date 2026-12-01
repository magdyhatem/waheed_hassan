import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class AppBack extends StatelessWidget {
  final VoidCallback? onTap;
  const AppBack({super.key, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap ?? () => Navigator.pop(context),
      behavior: HitTestBehavior.opaque,
      child: CircleAvatar(
        backgroundColor: const Color(0xff101010).withValues(alpha: 0.05),
        radius: 18,
        child: SvgPicture.asset(
          'assets/icons/arrow-left.svg',
          colorFilter: const ColorFilter.mode(
            Colors.black,
            BlendMode.srcIn,
          ),
          width: 18,
          height: 18,
        ),
      ),
    );
  }
}
