import 'package:flutter_bloc/flutter_bloc.dart';
import '../../models/suit_measurements_model.dart';
import 'suit_measurements_state.dart';

class SuitMeasurementsCubit extends Cubit<SuitMeasurementsState> {
  SuitMeasurementsCubit({SuitMeasurementsModel? initialMeasurements})
    : super(
        SuitMeasurementsState(
          measurements: initialMeasurements ?? const SuitMeasurementsModel(),
        ),
      );

  static const List<String> upperQuickSizes = ['S', 'M', 'L', 'XL', 'XXL'];
  static const List<String> pantsQuickSizes = ['28', '30', '32', '34', '36'];

  static const Map<String, Map<String, String>> _jacketPresets = {
    'S': {'chest': '90', 'shoulders': '42', 'sleeve': '60', 'length': '68'},
    'M': {'chest': '94', 'shoulders': '44', 'sleeve': '62', 'length': '70'},
    'L': {'chest': '98', 'shoulders': '46', 'sleeve': '64', 'length': '72'},
    'XL': {'chest': '104', 'shoulders': '48', 'sleeve': '65', 'length': '74'},
    'XXL': {'chest': '110', 'shoulders': '50', 'sleeve': '66', 'length': '76'},
  };

  static const Map<String, Map<String, String>> _shirtPresets = {
    'S': {'neck': '37', 'chest': '90', 'sleeve': '60'},
    'M': {'neck': '39', 'chest': '94', 'sleeve': '62'},
    'L': {'neck': '41', 'chest': '100', 'sleeve': '63'},
    'XL': {'neck': '43', 'chest': '106', 'sleeve': '65'},
    'XXL': {'neck': '45', 'chest': '112', 'sleeve': '66'},
  };

  static const Map<String, Map<String, String>> _pantsPresets = {
    '28': {'waist': '74', 'hip': '92', 'inseam': '76', 'length': '98'},
    '30': {'waist': '78', 'hip': '96', 'inseam': '78', 'length': '100'},
    '32': {'waist': '82', 'hip': '100', 'inseam': '79', 'length': '102'},
    '34': {'waist': '86', 'hip': '104', 'inseam': '80', 'length': '104'},
    '36': {'waist': '92', 'hip': '108', 'inseam': '81', 'length': '105'},
  };

  void nextStep() {
    if (state.currentStep < 3) {
      emit(
        state.copyWith(
          currentStep: state.currentStep + 1,
          status: SuitMeasurementsStatus.editing,
        ),
      );
    }
  }

  void previousStep() {
    if (state.currentStep > 0) {
      emit(
        state.copyWith(
          currentStep: state.currentStep - 1,
          status: SuitMeasurementsStatus.editing,
        ),
      );
    }
  }

  void goToStep(int step) {
    if (step >= 0 && step <= 3 && step != state.currentStep) {
      emit(
        state.copyWith(
          currentStep: step,
          status: SuitMeasurementsStatus.editing,
        ),
      );
    }
  }

  void selectJacketQuickSize(String size) {
    final preset = _jacketPresets[size];
    emit(
      state.copyWith(
        measurements: state.measurements.copyWith(
          jacketQuickSize: size,
          chest: preset?['chest'],
          shoulders: preset?['shoulders'],
          jacketSleeve: preset?['sleeve'],
          jacketLength: preset?['length'],
        ),
      ),
    );
  }

  void selectShirtQuickSize(String size) {
    final preset = _shirtPresets[size];
    emit(
      state.copyWith(
        measurements: state.measurements.copyWith(
          shirtQuickSize: size,
          neck: preset?['neck'],
          shirtChest: preset?['chest'],
          shirtSleeve: preset?['sleeve'],
        ),
      ),
    );
  }

  void selectPantsQuickSize(String size) {
    final preset = _pantsPresets[size];
    emit(
      state.copyWith(
        measurements: state.measurements.copyWith(
          pantsQuickSize: size,
          waist: preset?['waist'],
          hip: preset?['hip'],
          inseam: preset?['inseam'],
          pantsLength: preset?['length'],
        ),
      ),
    );
  }

  void updateJacketField({
    String? chest,
    String? shoulders,
    String? sleeve,
    String? length,
  }) {
    emit(
      state.copyWith(
        measurements: state.measurements.copyWith(
          chest: chest,
          shoulders: shoulders,
          jacketSleeve: sleeve,
          jacketLength: length,
        ),
      ),
    );
  }

  void updateShirtField({String? neck, String? chest, String? sleeve}) {
    emit(
      state.copyWith(
        measurements: state.measurements.copyWith(
          neck: neck,
          shirtChest: chest,
          shirtSleeve: sleeve,
        ),
      ),
    );
  }

  void updatePantsField({
    String? waist,
    String? hip,
    String? inseam,
    String? length,
  }) {
    emit(
      state.copyWith(
        measurements: state.measurements.copyWith(
          waist: waist,
          hip: hip,
          inseam: inseam,
          pantsLength: length,
        ),
      ),
    );
  }

  void confirmMeasurements() {
    emit(state.copyWith(status: SuitMeasurementsStatus.saved));
  }
}
