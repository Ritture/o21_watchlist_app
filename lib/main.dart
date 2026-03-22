import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:o21_watchlist_app/injection/dependency_injection.dart' as di;
import 'package:o21_watchlist_app/presentation/bloc/watchlist_bloc.dart';
import 'package:o21_watchlist_app/presentation/bloc/watchlist_event.dart';
import 'package:o21_watchlist_app/presentation/screens/home_screen.dart';
import 'package:o21_watchlist_app/presentation/screens/splash_screen.dart';
import 'core/theme/app_theme.dart';
import 'core/constants/app_strings.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await di.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => di.sl<WatchlistBloc>()..add(LoadWatchlistEvent()),
        ),
      ],
      child: MaterialApp(
        title: AppStrings.appName,
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        home: const SplashScreen(),
      ),
    );
  }
}