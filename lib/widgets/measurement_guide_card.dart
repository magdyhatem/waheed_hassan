import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'measurement_card.dart';

/// Card showing a garment illustration and measurement instructions.
class MeasurementGuideCard extends StatelessWidget {
  final String imageAsset;
  final String title;
  final String description;
  final String iconAsset;

  const MeasurementGuideCard({
    super.key,
    required this.imageAsset,
    this.title = 'دليل القياس',
    this.description =
        'قِس بدقة فوق ملابسك العادية وأبقِ شريط القياس\nمستوياً وغير مشدود.',
    this.iconAsset = 'assets/icons/Icon.svg',
  });

  @override
  Widget build(BuildContext context) {
    return MeasurementCard(
      child: Row(
        children: [
          Container(
            width: 82,
            height: 82,
            decoration: BoxDecoration(
              color: const Color(0xFFF6F3EC),
              borderRadius: BorderRadius.circular(12),
            ),
            alignment: Alignment.center,
            child: Image.asset(
              imageAsset,
              width: 63,
              height: 96,
              fit: BoxFit.fill,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFFC49E59),
                      ),
                    ),
                    const SizedBox(width: 6),
                    SvgPicture.asset(
                      iconAsset,
                      width: 14,
                      height: 14,
                      colorFilter: const ColorFilter.mode(
                        Color(0xFFC49E59),
                        BlendMode.srcIn,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  description,
                  style: const TextStyle(
                    fontSize: 12,
                    height: 1.55,
                    color: Color(0xFF64748B),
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
