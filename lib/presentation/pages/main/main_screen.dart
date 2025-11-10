import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:rubbi_transfer_app/presentation/pages/home/home_screen.dart';
import 'package:rubbi_transfer_app/presentation/pages/profile/profile_screen.dart';
import 'package:rubbi_transfer_app/presentation/pages/transfer/send_transfer_screen.dart';
import 'package:rubbi_transfer_app/presentation/pages/transfer/transaction_history_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;
  late final List<Widget> _screens;

  @override
  void initState() {
    super.initState();
    _screens = [
      HomeScreen(onNavigateToTab: _onTabTapped),
      const TransactionHistoryScreen(),
      const SendMoneyScreen(),
      const ProfileScreen(),
    ];
  }

  void _onTabTapped(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    // Récupère le thème actif (clair ou sombre)
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      body: IndexedStack(index: _currentIndex, children: _screens),
      bottomNavigationBar: _buildCustomBottomNavBar(theme, colorScheme),
    );
  }

  Widget _buildCustomBottomNavBar(ThemeData theme, ColorScheme colorScheme) {
    return Container(
      decoration: BoxDecoration(
        color: colorScheme.surface,
        boxShadow: [
          BoxShadow(
            color: theme.brightness == Brightness.dark
                ? Colors.black.withOpacity(0.3)
                : Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: SafeArea(
        child: Container(
          height: 70.h,
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildNavItem(
                theme: theme,
                colorScheme: colorScheme,
                icon: Icons.home_rounded,
                label: 'Accueil',
                index: 0,
              ),
              _buildNavItem(
                theme: theme,
                colorScheme: colorScheme,
                icon: Icons.history_rounded,
                label: 'Historique',
                index: 1,
              ),
              _buildNavItem(
                theme: theme,
                colorScheme: colorScheme,
                icon: Icons.send_rounded,
                label: 'Send',
                index: 2,
              ),
              _buildNavItem(
                theme: theme,
                colorScheme: colorScheme,
                icon: Icons.person_rounded,
                label: 'Profil',
                index: 3,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem({
    required ThemeData theme,
    required ColorScheme colorScheme,
    required IconData icon,
    required String label,
    required int index,
  }) {
    final bool isActive = _currentIndex == index;
    final bool isTilted = icon == Icons.send_rounded;

    final activeColor = colorScheme.primary;
    final inactiveColor = theme.textTheme.bodySmall?.color?.withOpacity(0.6);

    return Expanded(
      child: GestureDetector(
        onTap: () => _onTabTapped(index),
        behavior: HitTestBehavior.opaque,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Transform.rotate(
              angle: isTilted ? -45 * 3.1415926535 / 180 : 0,
              child: Icon(
                icon,
                size: 24.sp,
                color: isActive ? activeColor : inactiveColor,
              ),
            ),
            SizedBox(height: 4.h),
            Text(
              label,
              style: TextStyle(
                fontSize: 11.sp,
                color: isActive ? activeColor : inactiveColor,
                fontWeight: isActive ? FontWeight.w600 : FontWeight.w400,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
