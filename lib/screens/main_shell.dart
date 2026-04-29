import 'package:flutter/material.dart';
import 'home/home_screen.dart';
import 'statistics/statistics_screen.dart';
import 'transactions/transactions_screen.dart';
import 'budget/budget_screen.dart';
import 'profile/profile_screen.dart';
import 'addexpense/add_transaction_screen.dart';
import '../core/constants/app_colors.dart';

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _currentIndex = 0;

  // Indices: 0=Home, 1=Stats, 2=Transactions, 3=Budget, 4=Profile
  // FAB (center) opens AddTransaction — not a tab
  final List<Widget> _screens = const [
    HomeScreen(),
    StatisticsScreen(),
    TransactionsScreen(),
    BudgetScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: _currentIndex, children: _screens),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const AddTransactionScreen())),
        backgroundColor: AppColors.primaryGreen,
        shape: const CircleBorder(),
        elevation: 4,
        child: const Icon(Icons.add_rounded, color: Colors.white, size: 28),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: _BottomBar(currentIndex: _currentIndex, onTap: (i) => setState(() => _currentIndex = i)),
    );
  }
}

class _BottomBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const _BottomBar({required this.currentIndex, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 76,
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.07), blurRadius: 16, offset: const Offset(0, -4))],
        borderRadius: const BorderRadius.only(topLeft: Radius.circular(28), topRight: Radius.circular(28)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _item(Icons.home_rounded, 'Home', 0),
          _item(Icons.bar_chart_rounded, 'Stats', 1),
          const SizedBox(width: 60), // FAB gap
          _item(Icons.layers_rounded, 'Budget', 3),
          _item(Icons.person_outline_rounded, 'Profile', 4),
        ],
      ),
    );
  }

  Widget _item(IconData icon, String label, int index) {
    final isActive = currentIndex == index;
    return GestureDetector(
      onTap: () => onTap(index),
      behavior: HitTestBehavior.opaque,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: isActive ? AppColors.primaryGreen.withValues(alpha: 0.12) : Colors.transparent,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: isActive ? AppColors.primaryGreen : Colors.grey, size: 24),
            ),
            const SizedBox(height: 2),
            Text(label, style: TextStyle(color: isActive ? AppColors.primaryGreen : Colors.grey, fontSize: 10, fontWeight: isActive ? FontWeight.w700 : FontWeight.normal)),
          ],
        ),
      ),
    );
  }
}
