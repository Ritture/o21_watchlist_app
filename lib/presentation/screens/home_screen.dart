import 'package:flutter/material.dart';
import 'package:o21_watchlist_app/presentation/screens/watchlist_screen.dart';
import 'package:o21_watchlist_app/presentation/widgets/app_drawer.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_strings.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  final List<Widget> _screens = const [
    WatchlistScreen(),
    Center(child: Text(AppStrings.navOrders)),
    Center(child: Text(AppStrings.navGtt)),
    Center(child: Text(AppStrings.navPortfolio)),
    Center(child: Text(AppStrings.navFunds)),
    Center(child: Text(AppStrings.navProfile)),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: AppColors.background,
        iconTheme: const IconThemeData(color: AppColors.textPrimary),
        title: const Text(
          AppStrings.appName,
          style: TextStyle(color: AppColors.textPrimary, fontSize: 18, fontWeight: FontWeight.w600),
        ),
      ),
      drawer: const AppDrawer(),
      body: _screens[_currentIndex],
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          border: Border(
            top: BorderSide(color: AppColors.divider, width: 1),
          ),
        ),
        child: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: (index) => setState(() => _currentIndex = index),
          backgroundColor: AppColors.background,
          selectedItemColor: AppColors.primary,
          unselectedItemColor: AppColors.textSecondary,
          selectedFontSize: 10,
          unselectedFontSize: 10,
          type: BottomNavigationBarType.fixed,
          elevation: 0,
          items: const [
            BottomNavigationBarItem(
              icon: Padding(padding: EdgeInsets.only(bottom: 4.0), child: Icon(Icons.bookmark_border, size: 22)),
              activeIcon: Padding(padding: EdgeInsets.only(bottom: 4.0), child: Icon(Icons.bookmark, size: 22)),
              label: AppStrings.navWatchlist,
            ),
            BottomNavigationBarItem(
              icon: Padding(padding: EdgeInsets.only(bottom: 4.0), child: Icon(Icons.book_outlined, size: 22)),
              activeIcon: Padding(padding: EdgeInsets.only(bottom: 4.0), child: Icon(Icons.book, size: 22)),
              label: AppStrings.navOrders,
            ),
            BottomNavigationBarItem(
              icon: Padding(padding: EdgeInsets.only(bottom: 4.0), child: Icon(Icons.bolt, size: 22)),
              activeIcon: Padding(padding: EdgeInsets.only(bottom: 4.0), child: Icon(Icons.bolt, size: 22)),
              label: AppStrings.navGtt,
            ),
            BottomNavigationBarItem(
              icon: Padding(padding: EdgeInsets.only(bottom: 4.0), child: Icon(Icons.business_center_outlined, size: 22)),
              activeIcon: Padding(padding: EdgeInsets.only(bottom: 4.0), child: Icon(Icons.business_center, size: 22)),
              label: AppStrings.navPortfolio,
            ),
            BottomNavigationBarItem(
              icon: Padding(padding: EdgeInsets.only(bottom: 4.0), child: Icon(Icons.account_balance_wallet_outlined, size: 22)),
              activeIcon: Padding(padding: EdgeInsets.only(bottom: 4.0), child: Icon(Icons.account_balance_wallet, size: 22)),
              label: AppStrings.navFunds,
            ),
            BottomNavigationBarItem(
              icon: Padding(padding: EdgeInsets.only(bottom: 4.0), child: Icon(Icons.person_outline, size: 22)),
              activeIcon: Padding(padding: EdgeInsets.only(bottom: 4.0), child: Icon(Icons.person, size: 22)),
              label: AppStrings.navProfile,
            ),
          ],
        ),
      ),
    );
  }
}