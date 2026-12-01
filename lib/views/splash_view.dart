import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../core/utils/cash_helper.dart';
import '../controllers/splash/splash_cubit.dart';
import '../controllers/splash/splash_state.dart';
import 'auth/auth_welcome_view.dart';
import 'auth/login_view.dart';
import 'home_view.dart';

class SplashView extends StatelessWidget {
  const SplashView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => SplashCubit(),
      child: BlocListener<SplashCubit, SplashState>(
        listener: (context, state) {
          if (state.status == SplashStatus.navigating) {
            Widget nextScreen;
            if (CacheHelper.isAuth) {
              nextScreen = const HomeView();
            } else if (CacheHelper.isFirstTime) {
              nextScreen = const AuthWelcomeView();
            } else {
              nextScreen = const LoginView();
            }

            Navigator.of(context).pushReplacement(
              MaterialPageRoute(builder: (_) => nextScreen),
            );
          }
        },
        child: const Scaffold(
          backgroundColor: Color(0xffD9D9D9),
          body: Center(
            child: BounceInDown(
              duration: Duration(seconds: 3),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image(
                    image: AssetImage('assets/images/splash.png'),
                    height: 120,
                    width: 120,
                  ),
                  SizedBox(height: 12),
                  Text(
                    'WAHEED HASSAN',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w900,
                      color: Color(0xff000000),
                    ),
                  ),
                  Text(
                    'MEN’S SUITS',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w900,
                      color: Color(0xff000000),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
