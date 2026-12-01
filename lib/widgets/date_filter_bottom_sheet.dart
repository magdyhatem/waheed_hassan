import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../controllers/orders/orders_cubit.dart';
import '../controllers/orders/orders_state.dart';

class DateFilterBottomSheet extends StatelessWidget {
  const DateFilterBottomSheet({super.key});

  static const List<String> periods = [
    'كل الفترات',
    'آخر ٧ أيام',
    'آخر ٣٠ يوم',
    'آخر ٣ شهور',
    'هذه السنة',
    'نطاق مخصص',
  ];

  static Future<void> show(BuildContext context) {
    final cubit = context.read<OrdersCubit>();
    cubit.openFilterSheet();

    return showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => BlocProvider.value(
        value: cubit,
        child: const DateFilterBottomSheet(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<OrdersCubit, OrdersState>(
      builder: (context, state) {
        final cubit = context.read<OrdersCubit>();

        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Drag handle
                Container(
                  width: 44,
                  height: 4.5,
                  decoration: BoxDecoration(
                    color: const Color(0xFFE5E7EB),
                    borderRadius: BorderRadius.circular(3),
                  ),
                ),
                const SizedBox(height: 16),

                // Header with close button
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    IconButton(
                      icon: const Icon(
                        Icons.close_rounded,
                        color: Color(0xFF6B7280),
                        size: 22,
                      ),
                      onPressed: () => Navigator.of(context).pop(),
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(),
                    ),
                    const Text(
                      'تصفية حسب التاريخ',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF111827),
                      ),
                    ),
                    const SizedBox(width: 22), // Balance space
                  ],
                ),
                const SizedBox(height: 20),

                // 2-column Grid of Options (RTL ordered: Row 1 = [آخر ٧ أيام, كل الفترات], etc.)
                GridView.count(
                  crossAxisCount: 2,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  childAspectRatio: 2.5,
                  children: [
                    _buildOptionCard(
                      label: 'كل الفترات',
                      isSelected: state.tempSelectedPeriod == 'كل الفترات',
                      onTap: () => cubit.selectTempPeriod('كل الفترات'),
                    ),
                    _buildOptionCard(
                      label: 'آخر ٧ أيام',
                      isSelected: state.tempSelectedPeriod == 'آخر ٧ أيام',
                      onTap: () => cubit.selectTempPeriod('آخر ٧ أيام'),
                    ),
                    _buildOptionCard(
                      label: 'آخر ٣٠ يوم',
                      isSelected: state.tempSelectedPeriod == 'آخر ٣٠ يوم',
                      onTap: () => cubit.selectTempPeriod('آخر ٣٠ يوم'),
                    ),
                    _buildOptionCard(
                      label: 'آخر ٣ شهور',
                      isSelected: state.tempSelectedPeriod == 'آخر ٣ شهور',
                      onTap: () => cubit.selectTempPeriod('آخر ٣ شهور'),
                    ),
                    _buildOptionCard(
                      label: 'هذه السنة',
                      isSelected: state.tempSelectedPeriod == 'هذه السنة',
                      onTap: () => cubit.selectTempPeriod('هذه السنة'),
                    ),
                    _buildOptionCard(
                      label: 'نطاق مخصص',
                      isSelected: state.tempSelectedPeriod == 'نطاق مخصص',
                      onTap: () => cubit.selectTempPeriod('نطاق مخصص'),
                    ),
                  ],
                ),

                const SizedBox(height: 26),
                SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: ElevatedButton(
                    onPressed: () {
                      cubit.applyPeriodFilter();
                      Navigator.of(context).pop();
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.black,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    child: const Text(
                      'تطبيق التصفية',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildOptionCard({
    required String label,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        alignment: Alignment.center,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        decoration: BoxDecoration(
          color: isSelected ? Colors.black : const Color(0xFFF9FAFB),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: isSelected ? Colors.black : const Color(0xFFF3F4F6),
            width: 1.2,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (isSelected) ...[
              const Icon(
                Icons.check_rounded,
                color: Colors.white,
                size: 18,
              ),
              const SizedBox(width: 6),
            ],
            Text(
              label,
              style: TextStyle(
                fontSize: 14,
                fontWeight: isSelected ? FontWeight.w700 : FontWeight.w600,
                color: isSelected ? Colors.white : const Color(0xFF374151),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
