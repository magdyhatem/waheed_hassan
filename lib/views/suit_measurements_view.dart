import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../controllers/suit_measurements/suit_measurements_cubit.dart';
import '../controllers/suit_measurements/suit_measurements_state.dart';
import '../models/suit_measurements_model.dart';
import '../widgets/circular_icon_button.dart';
import '../widgets/custom_measurements_card.dart';
import '../widgets/measurement_card.dart';
import '../widgets/measurement_guide_card.dart';
import '../widgets/measurement_review_section_card.dart';
import '../widgets/measurement_stepper.dart';
import '../widgets/quick_size_selector_card.dart';

class SuitMeasurementsView extends StatelessWidget {
  final SuitMeasurementsModel? initialMeasurements;
  final ValueChanged<SuitMeasurementsModel>? onCompleted;

  const SuitMeasurementsView({
    super.key,
    this.initialMeasurements,
    this.onCompleted,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>
          SuitMeasurementsCubit(initialMeasurements: initialMeasurements),
      child: _SuitMeasurementsBody(onCompleted: onCompleted),
    );
  }
}

class _SuitMeasurementsBody extends StatelessWidget {
  final ValueChanged<SuitMeasurementsModel>? onCompleted;

  const _SuitMeasurementsBody({this.onCompleted});

  static const _stepLabels = ['الجاكيت', 'القميص', 'البنطلون', 'المراجعة'];

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SuitMeasurementsCubit, SuitMeasurementsState>(
      listenWhen: (prev, curr) =>
          prev.status != curr.status &&
          curr.status == SuitMeasurementsStatus.saved,
      listener: (context, state) {
        Future.delayed(const Duration(milliseconds: 900), () {
          if (!context.mounted) return;
          Navigator.pop(context, state.measurements);
          onCompleted?.call(state.measurements);
        });
      },
      builder: (context, state) {
        final cubit = context.read<SuitMeasurementsCubit>();

        return Directionality(
          textDirection: TextDirection.rtl,
          child: Scaffold(
            backgroundColor: Colors.white,
            appBar: AppBar(
              backgroundColor: Colors.white,
              surfaceTintColor: Colors.transparent,
              elevation: 0,
              centerTitle: true,
              automaticallyImplyLeading: false,
              leadingWidth: 72,
              leading: Center(
                child: CircularIconButton(
                  icon: 'assets/icons/arrow-left.svg',
                  onTap: () {
                    if (state.currentStep > 0) {
                      cubit.previousStep();
                    } else {
                      Navigator.maybePop(context);
                    }
                  },
                ),
              ),
              title: const Text(
                'قياسات البدلة',
                style: TextStyle(
                  color: Color(0xFF111827),
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            body: Stack(
              children: [
                Column(
                  children: [
                    MeasurementStepper(
                      labels: _stepLabels,
                      currentStep: state.currentStep,
                      onStepTap: cubit.goToStep,
                    ),
                    const Divider(height: 1, color: Color(0xFFF1F5F9)),
                    Expanded(
                      child: SingleChildScrollView(
                        physics: const BouncingScrollPhysics(),
                        padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            _StepHeader(currentStep: state.currentStep),
                            const SizedBox(height: 16),
                            _buildStepContent(cubit, state),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                if (state.status == SuitMeasurementsStatus.saved)
                  const Positioned(
                    top: 6,
                    left: 16,
                    right: 16,
                    child: _SavedMeasurementsBanner(),
                  ),
              ],
            ),
            bottomNavigationBar: _MeasurementsBottomBar(
              currentStep: state.currentStep,
            ),
          ),
        );
      },
    );
  }

  Widget _buildStepContent(
    SuitMeasurementsCubit cubit,
    SuitMeasurementsState state,
  ) {
    final m = state.measurements;

    switch (state.currentStep) {
      case 0:
        return _MeasurementStepForm(
          guideImageAsset: 'assets/images/shirt.png',
          quickSizes: SuitMeasurementsCubit.upperQuickSizes,
          selectedQuickSize: m.jacketQuickSize,
          onSelectQuickSize: cubit.selectJacketQuickSize,
          cardKey: ValueKey('jacket_${m.jacketQuickSize}'),
          fields: [
            MeasurementFieldData(
              label: 'محيط الصدر',
              hint: 'حول أوسع جزء من الصدر',
              initialValue: m.chest,
              onChanged: (v) => cubit.updateJacketField(chest: v),
            ),
            MeasurementFieldData(
              label: 'عرض الكتفين',
              hint: 'من كتف إلى كتف',
              initialValue: m.shoulders,
              onChanged: (v) => cubit.updateJacketField(shoulders: v),
            ),
            MeasurementFieldData(
              label: 'طول الكم',
              hint: 'من الكتف إلى المعصم',
              initialValue: m.jacketSleeve,
              onChanged: (v) => cubit.updateJacketField(sleeve: v),
            ),
            MeasurementFieldData(
              label: 'طول الجاكيت',
              hint: 'من الرقبة إلى الحافة السفلية',
              initialValue: m.jacketLength,
              onChanged: (v) => cubit.updateJacketField(length: v),
            ),
          ],
        );
      case 1:
        return _MeasurementStepForm(
          guideImageAsset: 'assets/images/shirt.png',
          quickSizes: SuitMeasurementsCubit.upperQuickSizes,
          selectedQuickSize: m.shirtQuickSize,
          onSelectQuickSize: cubit.selectShirtQuickSize,
          cardKey: ValueKey('shirt_${m.shirtQuickSize}'),
          fields: [
            MeasurementFieldData(
              label: 'محيط الرقبة',
              hint: 'عند الياقة',
              initialValue: m.neck,
              onChanged: (v) => cubit.updateShirtField(neck: v),
            ),
            MeasurementFieldData(
              label: 'محيط الصدر',
              hint: 'حول أوسع جزء من الصدر',
              initialValue: m.shirtChest,
              onChanged: (v) => cubit.updateShirtField(chest: v),
            ),
            MeasurementFieldData(
              label: 'طول الكم',
              hint: 'من الكتف إلى المعصم',
              initialValue: m.shirtSleeve,
              onChanged: (v) => cubit.updateShirtField(sleeve: v),
            ),
          ],
        );
      case 2:
        return _MeasurementStepForm(
          guideImageAsset: 'assets/images/pants.png',
          quickSizes: SuitMeasurementsCubit.pantsQuickSizes,
          selectedQuickSize: m.pantsQuickSize,
          onSelectQuickSize: cubit.selectPantsQuickSize,
          cardKey: ValueKey('pants_${m.pantsQuickSize}'),
          fields: [
            MeasurementFieldData(
              label: 'محيط الخصر',
              hint: 'عند منطقة السرة',
              initialValue: m.waist,
              onChanged: (v) => cubit.updatePantsField(waist: v),
            ),
            MeasurementFieldData(
              label: 'محيط الورك',
              hint: 'حول أوسع جزء من الورك',
              initialValue: m.hip,
              onChanged: (v) => cubit.updatePantsField(hip: v),
            ),
            MeasurementFieldData(
              label: 'طول الساق الداخلي',
              hint: 'من الفخذ الداخلي إلى الكاحل',
              initialValue: m.inseam,
              onChanged: (v) => cubit.updatePantsField(inseam: v),
            ),
            MeasurementFieldData(
              label: 'طول البنطلون',
              hint: 'من الخصر إلى الحافة',
              initialValue: m.pantsLength,
              onChanged: (v) => cubit.updatePantsField(length: v),
            ),
          ],
        );
      case 3:
      default:
        return _ReviewStepContent(measurements: m);
    }
  }
}

class _MeasurementStepForm extends StatelessWidget {
  final String guideImageAsset;
  final List<String> quickSizes;
  final String selectedQuickSize;
  final ValueChanged<String> onSelectQuickSize;
  final Key cardKey;
  final List<MeasurementFieldData> fields;

  const _MeasurementStepForm({
    required this.guideImageAsset,
    required this.quickSizes,
    required this.selectedQuickSize,
    required this.onSelectQuickSize,
    required this.cardKey,
    required this.fields,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        MeasurementGuideCard(imageAsset: guideImageAsset),
        const SizedBox(height: 14),
        QuickSizeSelectorCard(
          sizes: quickSizes,
          selectedSize: selectedQuickSize,
          onSelect: onSelectQuickSize,
        ),
        const SizedBox(height: 14),
        CustomMeasurementsCard(
          key: cardKey,
          fields: fields,
        ),
      ],
    );
  }
}

class _StepHeader extends StatelessWidget {
  final int currentStep;

  const _StepHeader({required this.currentStep});

  static const _arabicDigits = ['١', '٢', '٣', '٤'];
  static const _titles = ['الجاكيت', 'القميص', 'البنطلون', 'المراجعة'];
  static const _subtitles = [
    'قياسات الجاكيت العلوية',
    'قياسات الرقبة والأكمام',
    'قياسات الخصر والطول',
    'تأكيد القياسات',
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            SvgPicture.asset(
              'assets/icons/sparkles.svg',
              width: 14,
              height: 14,
              colorFilter: const ColorFilter.mode(
                Color(0xFFC49E59),
                BlendMode.srcIn,
              ),
            ),
            const SizedBox(width: 6),
            Text(
              'الخطوة ${_arabicDigits[currentStep]} من ٤',
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: Color(0xFFC49E59),
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        Text(
          _titles[currentStep],
          style: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w800,
            color: Color(0xFF111827),
          ),
        ),
        const SizedBox(height: 2),
        Text(
          _subtitles[currentStep],
          style: const TextStyle(fontSize: 13, color: Color(0xFF64748B)),
        ),
      ],
    );
  }
}

class _ReviewStepContent extends StatelessWidget {
  final SuitMeasurementsModel measurements;

  const _ReviewStepContent({required this.measurements});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<SuitMeasurementsCubit>();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        MeasurementCard(
          child: Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: const Color(0xFF8C6F38),
                  borderRadius: BorderRadius.circular(12),
                ),
                alignment: Alignment.center,
                child: SvgPicture.asset(
                  'assets/icons/sparkles.svg',
                  width: 22,
                  height: 22,
                  colorFilter: const ColorFilter.mode(
                    Colors.white,
                    BlendMode.srcIn,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'ملخص',
                      style: TextStyle(fontSize: 11, color: Color(0xFF9CA3AF)),
                    ),
                    Text(
                      'بدلة مفصلة حسب القياس',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF111827),
                      ),
                    ),
                    Text(
                      'جميع القياسات بوحدة سم',
                      style: TextStyle(fontSize: 11, color: Color(0xFF9CA3AF)),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        QuickSizeSelectorCard(
          sizes: SuitMeasurementsCubit.pantsQuickSizes,
          selectedSize: measurements.pantsQuickSize,
          onSelect: cubit.selectPantsQuickSize,
        ),
        const SizedBox(height: 14),
        MeasurementReviewSectionCard(
          title: 'الجاكيت',
          iconAsset: 'assets/icons/suts.svg',
          onEdit: () => cubit.goToStep(0),
          items: [
            MapEntry('محيط الصدر', '${measurements.chest} سم'),
            MapEntry('عرض الكتفين', '${measurements.shoulders} سم'),
            MapEntry('طول الكم', '${measurements.jacketSleeve} سم'),
            MapEntry('طول الجاكيت', '${measurements.jacketLength} سم'),
          ],
        ),
        const SizedBox(height: 14),
        MeasurementReviewSectionCard(
          title: 'القميص',
          iconAsset: 'assets/icons/shirt.svg',
          onEdit: () => cubit.goToStep(1),
          items: [
            MapEntry('محيط الرقبة', '${measurements.neck} سم'),
            MapEntry('محيط الصدر', '${measurements.shirtChest} سم'),
            MapEntry('طول الكم', '${measurements.shirtSleeve} سم'),
          ],
        ),
        const SizedBox(height: 14),
        MeasurementReviewSectionCard(
          title: 'البنطلون',
          iconData: Icons.straighten_rounded,
          onEdit: () => cubit.goToStep(2),
          items: [
            MapEntry('محيط الخصر', '${measurements.waist} سم'),
            MapEntry('محيط الورك', '${measurements.hip} سم'),
            MapEntry('طول البنطلون', '${measurements.pantsLength} سم'),
            MapEntry('طول الساق الداخلي', '${measurements.inseam} سم'),
          ],
        ),
        const SizedBox(height: 14),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          decoration: BoxDecoration(
            color: const Color(0xFFFDF8EE),
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Row(
            children: [
              Icon(
                Icons.info_outline_rounded,
                size: 18,
                color: Color(0xFFB88E4F),
              ),
              SizedBox(width: 8),
              Expanded(
                child: Text(
                  'سيتواصل معك خياطنا لتأكيد القياسات قبل البدء في التفصيل',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF927038),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _SavedMeasurementsBanner extends StatelessWidget {
  const _SavedMeasurementsBanner();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: const Color(0xFF53A674),
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.12),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          SvgPicture.asset('assets/icons/done.svg', width: 20, height: 20),
          const SizedBox(width: 8),
          const Text(
            'تم حفظ القياسات',
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}

class _MeasurementsBottomBar extends StatelessWidget {
  final int currentStep;

  const _MeasurementsBottomBar({required this.currentStep});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<SuitMeasurementsCubit>();
    final isFirstStep = currentStep == 0;
    final isLastStep = currentStep == 3;

    return Container(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 14),
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: Color(0xFFF1F5F9))),
      ),
      child: SafeArea(
        child: Row(
          children: [
            if (!isFirstStep) ...[
              Expanded(
                flex: 2,
                child: SizedBox(
                  height: 50,
                  child: OutlinedButton(
                    onPressed: cubit.previousStep,
                    style: OutlinedButton.styleFrom(
                      foregroundColor: const Color(0xFF111827),
                      side: const BorderSide(color: Color(0xFF374151)),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text(
                      'السابق',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
            ],
            Expanded(
              flex: 3,
              child: SizedBox(
                height: 50,
                child: ElevatedButton(
                  onPressed: isLastStep
                      ? cubit.confirmMeasurements
                      : cubit.nextStep,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF000000),
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        isLastStep ? 'المتابعة لإتمام الطلب' : 'التالي',
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(width: 8),
                      const Icon(
                        Icons.arrow_back_rounded,
                        size: 18,
                        textDirection: TextDirection.ltr,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
