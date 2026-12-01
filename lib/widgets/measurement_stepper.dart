import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

/// Reusable horizontal step indicator with Arabic-Indic numerals and completion state.
class MeasurementStepper extends StatelessWidget {
  final List<String> labels;
  final int currentStep;
  final ValueChanged<int>? onStepTap;

  const MeasurementStepper({
    super.key,
    required this.labels,
    required this.currentStep,
    this.onStepTap,
  });

  static const _arabicDigits = ['١', '٢', '٣', '٤', '٥', '٦', '٧', '٨', '٩'];

  String _stepDigit(int index) =>
      index < _arabicDigits.length ? _arabicDigits[index] : '${index + 1}';

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 14),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: List.generate(labels.length * 2 - 1, (index) {
          if (index.isOdd) {
            final leftStep = index ~/ 2;
            final isCompleted = leftStep < currentStep;
            return Expanded(
              child: Container(
                height: 1.5,
                margin: const EdgeInsets.only(top: 19.25, left: 6, right: 6),
                color: isCompleted
                    ? const Color(0xFFC5A059)
                    : const Color(0xFFE2E8F0),
              ),
            );
          }

          final step = index ~/ 2;
          final isCompleted = step < currentStep;
          final isActive = step == currentStep;

          return GestureDetector(
            onTap: onStepTap == null ? null : () => onStepTap!(step),
            behavior: HitTestBehavior.opaque,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: isCompleted
                        ? const Color(0xFFC5A059)
                        : isActive
                            ? const Color(0xFF222D3D)
                            : const Color(0xFFECEEF2),
                  ),
                  alignment: Alignment.center,
                  child: isCompleted
                      ? SvgPicture.asset(
                          'assets/icons/done.svg',
                          width: 20,
                          height: 20,
                        )
                      : Text(
                          _stepDigit(step),
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                            color: isActive
                                ? Colors.white
                                : const Color(0xFF94A3B8),
                          ),
                        ),
                ),
                const SizedBox(height: 6),
                Text(
                  labels[step],
                  style: TextStyle(
                    fontSize: 11.5,
                    fontWeight: isActive ? FontWeight.w700 : FontWeight.w500,
                    color: isActive
                        ? const Color(0xFF111827)
                        : const Color(0xFF94A3B8),
                  ),
                ),
              ],
            ),
          );
        }),
      ),
    );
  }
}
