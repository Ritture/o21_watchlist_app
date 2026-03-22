import 'package:flutter/material.dart';
import 'package:o21_watchlist_app/core/constants/app_colors.dart';
import 'package:o21_watchlist_app/core/constants/app_strings.dart';
import 'package:o21_watchlist_app/presentation/screens/home_screen.dart';


class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) {
        Navigator.pushReplacement(
          context,
          PageRouteBuilder(
            pageBuilder: (context, animation, secondaryAnimation) => const HomeScreen(),
            transitionsBuilder: (context, animation, secondaryAnimation, child) {
              const begin = Offset(0.0, 1.0);
              const end = Offset.zero;
              const curve = Curves.ease;
              var tween = Tween(begin: begin, end: end).chain(CurveTween(curve: curve));
              return SlideTransition(position: animation.drive(tween), child: child);
            },
          ),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          _buildBackgroundPattern(),
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildAnimatedLogo(),
                const SizedBox(height: 30),
                _buildAnimatedText(),
              ],
            ),
          ),
          const Positioned(
            bottom: 30,
            left: 0,
            right: 0,
            child: Center(
              child: Text(
                "Trade Smart. Live Well.",
                style: TextStyle(fontSize: 12, color: AppColors.textSecondary, letterSpacing: 1),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBackgroundPattern() {
    return Opacity(
      opacity: 0.05,
      child: Transform.rotate(
        angle: 45,
        child: ListView.builder(
          scrollDirection: Axis.vertical,
          itemCount: 20,
          itemBuilder: (context, index) {
            return Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: List.generate(10, (i) =>
                  Container(
                    margin: const EdgeInsets.all(15),
                    height: 30,
                    width: 3,
                    color: (i % 2 == 0) ? AppColors.positive : AppColors.negative,
                  ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildAnimatedLogo() {
    return TweenAnimationBuilder(
      tween: Tween<double>(begin: 0.0, end: 1.0),
      duration: const Duration(milliseconds: 1000),
      curve: Curves.easeOutBack,
      builder: (context, double value, child) {
        return Transform.scale(
          scale: value,
          child: Opacity(
            opacity: value,
            child: Stack(
              alignment: Alignment.center,
              children: [
                Icon(Icons.show_chart, size: 100, color: AppColors.primary.withOpacity(0.1)),
                Column(
                  children: [
                    Container(
                      height: 50,
                      width: 10,
                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                    const SizedBox(height: 5),
                    Container(
                      height: 20,
                      width: 10,
                      decoration: BoxDecoration(
                        color: AppColors.positive,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                  ],
                ),
                Positioned(
                  top: 5,
                  right: 5,
                  child: Icon(Icons.arrow_drop_up, size: 30, color: AppColors.positive.withOpacity(0.8)),
                )
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildAnimatedText() {
    return TweenAnimationBuilder(
      tween: Tween<Offset>(begin: const Offset(0, 0.5), end: Offset.zero),
      duration: const Duration(milliseconds: 1000),
      curve: Curves.easeOutCubic,
      builder: (context, Offset value, child) {
        return FractionalTranslation(
          translation: value,
          child: TweenAnimationBuilder(
            tween: Tween<double>(begin: 0.0, end: 1.0),
            duration: const Duration(milliseconds: 1200),
            builder: (context, double opacity, child) {
              return Opacity(
                opacity: opacity,
                child: Column(
                  children: [
                    Text(
                      AppStrings.appName,
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: AppColors.textPrimary,
                        letterSpacing: 2,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      "Your Trading Compass",
                      style: TextStyle(fontSize: 14, color: AppColors.textSecondary, letterSpacing: 1),
                    ),
                  ],
                ),
              );
            },
          ),
        );
      },
    );
  }
}