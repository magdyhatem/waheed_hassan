import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'controllers/auth/auth_cubit.dart';
import 'controllers/cart/cart_cubit.dart';
import 'controllers/favorites/favorites_cubit.dart';
import 'controllers/orders/orders_cubit.dart';
import 'core/utils/cash_helper.dart';
import 'views/splash_view.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await CacheHelper.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<AuthCubit>(create: (_) => AuthCubit()),
        BlocProvider<CartCubit>(create: (_) => CartCubit()),
        BlocProvider<OrdersCubit>(create: (_) => OrdersCubit()),
        BlocProvider<FavoritesCubit>(create: (_) => FavoritesCubit()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'وحيد حسن',
        locale: const Locale('ar'),
        supportedLocales: const [
          Locale('ar'),
          Locale('en'),
        ],
        localizationsDelegates: const [
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        theme: ThemeData(
          useMaterial3: true,
          brightness: Brightness.light,
          scaffoldBackgroundColor: Colors.white,
          colorScheme: ColorScheme.fromSeed(
            seedColor: const Color(0xFF111111),
            primary: const Color(0xFF111111),
          ),
        ),
        home: const Directionality(
          textDirection: TextDirection.rtl,
          child: SplashView(),
        ),
      ),
    );
  }
}
