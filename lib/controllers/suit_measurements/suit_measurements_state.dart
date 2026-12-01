import 'package:flutter/foundation.dart';
import '../../models/suit_measurements_model.dart';

enum SuitMeasurementsStatus { editing, saved }

@immutable
class SuitMeasurementsState {
  final int currentStep; // 0: Jacket, 1: Shirt, 2: Pants, 3: Review
  final SuitMeasurementsModel measurements;
  final SuitMeasurementsStatus status;

  const SuitMeasurementsState({
    this.currentStep = 0,
    this.measurements = const SuitMeasurementsModel(),
    this.status = SuitMeasurementsStatus.editing,
  });

  SuitMeasurementsState copyWith({
    int? currentStep,
    SuitMeasurementsModel? measurements,
    SuitMeasurementsStatus? status,
  }) {
    return SuitMeasurementsState(
      currentStep: currentStep ?? this.currentStep,
      measurements: measurements ?? this.measurements,
      status: status ?? this.status,
    );
  }
}
