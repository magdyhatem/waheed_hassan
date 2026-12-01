enum SplashStatus { initial, navigating }

class SplashState {
  final SplashStatus status;

  const SplashState({this.status = SplashStatus.initial});
}
