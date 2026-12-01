import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'splash_state.dart';

class SplashCubit extends Cubit<SplashState> {
  SplashCubit() : super(const SplashState()) {
    _startTimer();
  }

  void _startTimer() {
    Timer(const Duration(seconds: 3), () {
      emit(const SplashState(status: SplashStatus.navigating));
    });
  }
}
