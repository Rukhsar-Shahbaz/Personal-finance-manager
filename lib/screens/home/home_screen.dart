import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_colors.dart';
import '../../models/transaction_model.dart';
import '../../providers/transaction_provider.dart';
import '../../providers/notification_provider.dart';
import '../../providers/user_provider.dart';
import '../../utils/category_helper.dart';
import '../transactions/transaction_detail_screen.dart';
import '../notifications/notifications_screen.dart';

// Yeh Home Screen hai — app ka main dashboard jahan balance aur transactions dikhte hain
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // Filter ki current value — All, Income, ya Expense
  String _filter = 'All';
  final List<String> _filters = ['All', 'Income', 'Expense'];

  // Filter ke hisaab se transactions filter karo
  List<TransactionModel> _applyFilter(List<TransactionModel> all) {
    if (_filter == 'Income') return all.where((t) => t.isIncome).toList();
    if (_filter == 'Expense') return all.where((t) => !t.isIncome).toList();
    return all;
  }

  @override
  Widget build(BuildContext context) {
    // Providers se data le rahe hain — yeh automatically update hote hain
    final provider = context.watch<TransactionProvider>();
    final notifProvider = context.watch<NotificationProvider>();
    final user = context.watch<UserProvider>();
    final filtered = _applyFilter(provider.transactions);

    return Scaffold(
      backgroundColor: AppColors.lightMint,
      body: SafeArea(
        child: Column(
          children: [
            // ── Top Header — user ka naam aur notification bell ──
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      // User ke initials ka circle avatar
                      CircleAvatar(
                        radius: 22,
                        backgroundColor: AppColors.primaryGreen,
                        child: Text(
                          user.initials,
                          style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 15),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Greeting message
                          const Text('Good Morning 👋',
                              style: TextStyle(
                                  color: AppColors.textGrey, fontSize: 12)),
                          // User ka naam provider se aa raha hai
                          Text(user.name,
                              style: const TextStyle(
                                  color: AppColors.textDark,
                                  fontSize: 15,
                                  fontWeight: FontWeight.bold)),
                        ],
                      ),
                    ],
                  ),
                  // Notification bell — unread count ke saath red dot dikhata hai
                  GestureDetector(
                    onTap: () => Navigator.push(context,
                        MaterialPageRoute(
                            builder: (_) => const NotificationsScreen())),
                    child: Stack(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                  color: Colors.black.withValues(alpha: 0.07),
                                  blurRadius: 8,
                                  offset: const Offset(0, 2))
                            ],
                          ),
                          child: const Icon(Icons.notifications_none_rounded,
                              color: AppColors.textDark, size: 22),
                        ),
                        // Agar unread notifications hain toh red dot dikhao
                        if (notifProvider.unreadCount > 0)
                          Positioned(
                            right: 6,
                            top: 6,
                            child: Container(
                              width: 10,
                              height: 10,
                              decoration: const BoxDecoration(
                                  color: AppColors.expense,
                                  shape: BoxShape.circle),
                            ),
                          ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // ── Balance Card — total balance, income aur expense dikhata hai ──
            Container(
              margin: const EdgeInsets.fromLTRB(20, 16, 20, 0),
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF0DCE99), Color(0xFF00A878)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(28),
                boxShadow: [
                  BoxShadow(
                      color: AppColors.primaryGreen.withValues(alpha: 0.35),
                      blurRadius: 20,
                      offset: const Offset(0, 8))
                ],
              ),
              child: Column(
                children: [
                  const Text('Total Balance',
                      style: TextStyle(color: Colors.white70, fontSize: 14)),
                  const SizedBox(height: 6),
                  // Provider se total balance le rahe hain
                  Text(
                    '\$${provider.totalBalance.toStringAsFixed(2)}',
                    style: const TextStyle(
                        color: Colors.white,
                        fontSize: 36,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1),
                  ),
                  const SizedBox(height: 20),
                  // Income aur Expense side by side
                  Row(
                    children: [
                      Expanded(
                          child: _balanceStat(Icons.arrow_downward_rounded,
                              'Income', provider.totalIncome)),
                      Container(width: 1, height: 40, color: Colors.white24),
                      Expanded(
                          child: _balanceStat(Icons.arrow_upward_rounded,
                              'Expense', provider.totalExpense)),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // ── Transactions List — filtered transactions ki list ──
            Expanded(
              child: Container(
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(30),
                      topRight: Radius.circular(30)),
                ),
                child: Column(
                  children: [
                    // Header row — title aur filter chips
                    Padding(
                      padding: const EdgeInsets.fromLTRB(20, 20, 20, 10),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text('Transactions',
                              style: TextStyle(
                                  fontSize: 17,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.textDark)),
                          // Filter chips — All, Income, Expense
                          Row(
                              children: _filters.map(_filterChip).toList()),
                        ],
                      ),
                    ),
                    // Transactions ki actual list
                    Expanded(
                      child: filtered.isEmpty
                          ? const Center(
                              child: Text('No transactions yet',
                                  style:
                                      TextStyle(color: AppColors.textGrey)))
                          : ListView.builder(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 20),
                              itemCount: filtered.length,
                              itemBuilder: (context, i) => _TransactionTile(
                                transaction: filtered[i],
                                // Tap karne par detail screen par jao
                                onTap: () => Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                        builder: (_) => TransactionDetailScreen(
                                            transaction: filtered[i]))),
                              ),
                            ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Balance card ke andar income/expense stat widget
  Widget _balanceStat(IconData icon, String label, double amount) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.2),
                  shape: BoxShape.circle),
              child: Icon(icon, color: Colors.white, size: 13),
            ),
            const SizedBox(width: 6),
            Text(label,
                style:
                    const TextStyle(color: Colors.white70, fontSize: 12)),
          ],
        ),
        const SizedBox(height: 4),
        Text('\$${amount.toStringAsFixed(2)}',
            style: const TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.bold)),
      ],
    );
  }

  // Filter chip widget — selected hone par green ho jata hai
  Widget _filterChip(String label) {
    final isSelected = _filter == label;
    return GestureDetector(
      onTap: () => setState(() => _filter = label),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        margin: const EdgeInsets.only(left: 6),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primaryGreen : AppColors.softGreen,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(label,
            style: TextStyle(
                color: isSelected ? Colors.white : AppColors.textGrey,
                fontSize: 12,
                fontWeight: FontWeight.w600)),
      ),
    );
  }
}

// ── Transaction Tile — har ek transaction ka card ──
class _TransactionTile extends StatelessWidget {
  final TransactionModel transaction;
  final VoidCallback onTap;

  const _TransactionTile({required this.transaction, required this.onTap});

  @override
  Widget build(BuildContext context) {
    // Category ke hisaab se color aur icon lo
    final color = CategoryHelper.getColor(transaction.category);
    final icon = CategoryHelper.getIcon(transaction.category);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
                color: Colors.black.withValues(alpha: 0.04),
                blurRadius: 8,
                offset: const Offset(0, 2))
          ],
        ),
        child: Row(
          children: [
            // Category icon circle
            Container(
              padding: const EdgeInsets.all(11),
              decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(14)),
              child: Icon(icon, color: color, size: 22),
            ),
            const SizedBox(width: 14),
            // Transaction title aur category naam
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(transaction.title,
                      style: const TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 14,
                          color: AppColors.textDark)),
                  const SizedBox(height: 3),
                  Text(CategoryHelper.getName(transaction.category),
                      style: const TextStyle(
                          color: AppColors.textGrey, fontSize: 12)),
                ],
              ),
            ),
            // Amount aur date — income green, expense red
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  '${transaction.isIncome ? '+' : '-'}\$${transaction.amount.toStringAsFixed(2)}',
                  style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                      color: transaction.isIncome
                          ? AppColors.income
                          : AppColors.expense),
                ),
                const SizedBox(height: 3),
                Text(_fmt(transaction.date),
                    style: const TextStyle(
                        color: AppColors.textGrey, fontSize: 11)),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // Date ko readable format mein convert karo
  String _fmt(DateTime d) {
    const m = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
    ];
    return '${m[d.month - 1]} ${d.day}';
  }
}
