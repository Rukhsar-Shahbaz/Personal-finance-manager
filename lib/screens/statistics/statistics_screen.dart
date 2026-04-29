import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_colors.dart';
import '../../models/transaction_model.dart';
import '../../providers/transaction_provider.dart';
import '../../utils/category_helper.dart';

// Yeh Statistics Screen hai — spending aur income ka category-wise breakdown dikhata hai
class StatisticsScreen extends StatefulWidget {
  const StatisticsScreen({super.key});

  @override
  State<StatisticsScreen> createState() => _StatisticsScreenState();
}

class _StatisticsScreenState extends State<StatisticsScreen> {
  // Default mein Expense dikhao
  String _type = 'Expense';

  @override
  Widget build(BuildContext context) {
    // Provider se data lo — Expense ya Income ke hisaab se
    final provider = context.watch<TransactionProvider>();
    final txType =
        _type == 'Expense' ? TransactionType.expense : TransactionType.income;
    final filtered = provider.getByType(txType);
    final totals = provider.getCategoryTotals(txType);
    final total = filtered.fold(0.0, (s, t) => s + t.amount);

    // Categories ko amount ke hisaab se sort karo — sabse zyada pehle
    final sorted = totals.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));

    return Scaffold(
      backgroundColor: AppColors.lightMint,
      body: SafeArea(
        child: Column(
          children: [
            // ── Header — title aur Expense/Income toggle ──
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Statistics',
                      style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: AppColors.textDark)),
                  // Toggle button — Expense ya Income select karo
                  Container(
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20)),
                    child: Row(
                      children: ['Expense', 'Income'].map((type) {
                        final isSelected = _type == type;
                        return GestureDetector(
                          onTap: () => setState(() => _type = type),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            padding: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 8),
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? AppColors.primaryGreen
                                  : Colors.transparent,
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Text(type,
                                style: TextStyle(
                                    color: isSelected
                                        ? Colors.white
                                        : AppColors.textGrey,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 13)),
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // ── Summary Card — total amount aur transaction count ──
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 20),
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                // Expense ke liye red gradient, Income ke liye green
                gradient: LinearGradient(
                  colors: _type == 'Expense'
                      ? [const Color(0xFFFF6B6B), const Color(0xFFFF8E53)]
                      : [const Color(0xFF0DCE99), const Color(0xFF00A878)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(24),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Total $_type',
                          style: const TextStyle(
                              color: Colors.white70, fontSize: 13)),
                      const SizedBox(height: 4),
                      // Total amount bold mein
                      Text('\$${total.toStringAsFixed(2)}',
                          style: const TextStyle(
                              color: Colors.white,
                              fontSize: 28,
                              fontWeight: FontWeight.bold)),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text('${filtered.length} transactions',
                          style: const TextStyle(
                              color: Colors.white70, fontSize: 13)),
                      const SizedBox(height: 4),
                      Text('${sorted.length} categories',
                          style: const TextStyle(
                              color: Colors.white60, fontSize: 12)),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // ── Category Bars — har category ka progress bar ──
            Expanded(
              child: Container(
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(30),
                      topRight: Radius.circular(30)),
                ),
                child: sorted.isEmpty
                    // Agar koi data nahi toh empty state dikhao
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.bar_chart_rounded,
                                size: 52,
                                color: AppColors.textGrey
                                    .withValues(alpha: 0.4)),
                            const SizedBox(height: 12),
                            const Text('No data yet',
                                style:
                                    TextStyle(color: AppColors.textGrey)),
                          ],
                        ),
                      )
                    : ListView(
                        padding: const EdgeInsets.all(20),
                        children: [
                          const Text('By Category',
                              style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.textDark)),
                          const SizedBox(height: 16),
                          // Har category ke liye progress bar
                          ...sorted.map((e) {
                            final pct = total > 0 ? e.value / total : 0.0;
                            final color = CategoryHelper.getColor(e.key);
                            return _CategoryBar(
                              name: CategoryHelper.getName(e.key),
                              icon: CategoryHelper.getIcon(e.key),
                              amount: e.value,
                              percent: pct,
                              color: color,
                            );
                          }),
                        ],
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Category Bar Widget — ek category ka icon, naam, amount aur progress bar ──
class _CategoryBar extends StatelessWidget {
  final String name;
  final IconData icon;
  final double amount;
  final double percent;
  final Color color;

  const _CategoryBar(
      {required this.name,
      required this.icon,
      required this.amount,
      required this.percent,
      required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      child: Row(
        children: [
          // Category icon
          Container(
            padding: const EdgeInsets.all(9),
            decoration: BoxDecoration(
                color: color.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(12)),
            child: Icon(icon, color: color, size: 18),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Category naam aur amount
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(name,
                        style: const TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 13,
                            color: AppColors.textDark)),
                    Text('\$${amount.toStringAsFixed(2)}',
                        style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 13,
                            color: AppColors.textDark)),
                  ],
                ),
                const SizedBox(height: 6),
                // Progress bar — percentage dikhata hai
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: LinearProgressIndicator(
                    value: percent,
                    backgroundColor: color.withValues(alpha: 0.1),
                    valueColor: AlwaysStoppedAnimation<Color>(color),
                    minHeight: 7,
                  ),
                ),
                const SizedBox(height: 3),
                // Percentage text
                Text('${(percent * 100).toStringAsFixed(1)}%',
                    style: TextStyle(
                        color: color,
                        fontSize: 11,
                        fontWeight: FontWeight.w500)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
