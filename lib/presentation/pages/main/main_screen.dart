import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rubipay/l10n/generated/app_localizations.dart';

import '../../bloc/exchange_rate/exchange_rate_bloc.dart';
import '../../bloc/exchange_rate/exchange_rate_event.dart';
import '../../bloc/transfer/transfer_bloc.dart';
import '../../bloc/transfer/transfer_event.dart';
import '../home/home_screen.dart';
import '../profile/profile_screen.dart';
import '../transfer/send_transfer_screen.dart';
import '../transfer/transaction_history_screen.dart';

class MainScreen extends StatefulWidget {
  final int initialTab;
  const MainScreen({super.key, this.initialTab = 0});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  late int _currentIndex;
  late final List<Widget> _screens;

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.initialTab;

    // Charger les transferts UNE SEULE FOIS
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ExchangeRateBloc>().add(const ExchangeRateLoadAll());
      context.read<TransferBloc>().add(const TransferLoadList());
    });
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
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final colorScheme = theme.colorScheme;
    return Scaffold(
      body: IndexedStack(index: _currentIndex, children: _screens),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: _onTabTapped,
        indicatorColor: colorScheme.primary,

        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
        elevation: 3,
        destinations: [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home_rounded),
            label: l10n.bottomNavHome,
          ),
          NavigationDestination(
            icon: Icon(Icons.history_outlined),
            selectedIcon: Icon(Icons.history_rounded),
            label: l10n.bottomNavHistory,
          ),
          NavigationDestination(
            icon: Transform.rotate(
              angle: -45 * 3.1415926535 / 180,
              child: Icon(Icons.send_outlined),
            ),
            selectedIcon: Transform.rotate(
              angle: -45 * 3.1415926535 / 180,
              child: Icon(Icons.send_rounded),
            ),
            label: l10n.bottomNavSend,
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outlined),
            selectedIcon: Icon(Icons.person_rounded),
            label: l10n.bottomNavProfile,
          ),
        ],
      ),
    );
  }
}
