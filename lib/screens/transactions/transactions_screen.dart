import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_colors.dart';
import '../../models/transaction_model.dart';
import '../../providers/transaction_provider.dart';
import '../../utils/category_helper.dart';
import 'transaction_detail_screen.dart';

// Yeh Transactions Screen hai — saari transactions ki complete list dikhata hai
class TransactionsScreen extends StatefulWidget {
  const TransactionsScreen({super.key});

  @override
  State<TransactionsScreen> createState() => _TransactionsScreenState();
}

class _TransactionsScreenState extends State<TransactionsScreen> {
  // Active filter — All, Income, ya Expense
  String _filter = 'All';
  final List<String> _filters = ['All', 'Income', 'Expense'];

  // Filter apply karo transactions par
  List<TransactionModel> _applyFilter(List<TransactionModel> all) {
    if (_filter == 'Income') return all.where((t) => t.isIncome).toList();
    if (_filter == 'Expense') return all.where((t) => !t.isIncome).toList();
    return all;
  }

  @override
  Widget build(BuildContext context) {
    // Provider se latest transactions lo
    final provider = context.watch<TransactionProvider>();
    final filtered = _applyFilter(provider.transactions);

    return Scaffold(
      backgroundColor: AppColors.lightMint,
      body: SafeArea(
        child: Column(
          children: [
            // ── Header — title aur record count ──
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Transactions',
                      style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: AppColors.textDark)),
                  // Filtered records ki count dikhao
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                        color: AppColors.softGreen,
                        borderRadius: BorderRadius.circular(20)),
                    child: Text('${filtered.length} records',
                        style: const TextStyle(
                            color: AppColors.primaryGreen,
                            fontSize: 12,
                            fontWeight: FontWeight.w600)),
                  ),
                ],
              ),
            ),

            // ── Filter Tabs — horizontally scroll karne wale chips ──
            SizedBox(
              height: 40,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 20),
                children: _filters.map((f) {
                  final isSelected = _filter == f;
                  return GestureDetector(
                    onTap: () => setState(() => _filter = f),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      margin: const EdgeInsets.only(right: 10),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 20, vertical: 8),
                      decoration: BoxDecoration(
                        // Selected chip green, baaki white
                        color: isSelected
                            ? AppColors.primaryGreen
                            : Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                              color: Colors.black.withValues(alpha: 0.04),
                              blurRadius: 6)
                        ],
                      ),
                      child: Text(f,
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

            const SizedBox(height: 16),

            // ── Transactions List — white rounded container mein ──
            Expanded(
              child: Container(
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(30),
                      topRight: Radius.circular(30)),
                ),
                child: filtered.isEmpty
                    // Koi transaction nahi — empty state
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.receipt_long_outlined,
                                size: 52,
                                color: AppColors.textGrey
                                    .withValues(alpha: 0.5)),
                            const SizedBox(height: 12),
                            const Text('No transactions',
                                style: TextStyle(
                                    color: AppColors.textGrey,
                                    fontSize: 15)),
                          ],
                        ),
                      )
                    : ListView.builder(
                        padding: const EdgeInsets.all(20),
                        itemCount: filtered.length,
                        itemBuilder: (context, i) {
                          final t = filtered[i];
                          final color =
                              CategoryHelper.getColor(t.category);
                          // Har transaction ek card hai
                          return GestureDetector(
                            // Tap karne par detail screen par jao
                            onTap: () => Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (_) =>
                                        TransactionDetailScreen(
                                            transaction: t))),
                            child: Container(
                              margin: const EdgeInsets.only(bottom: 12),
                              padding: const EdgeInsets.all(14),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(18),
                                boxShadow: [
                                  BoxShadow(
                                      color: Colors.black
                                          .withValues(alpha: 0.04),
                                      blurRadius: 8,
                                      offset: const Offset(0, 2))
                                ],
                              ),
                              child: Row(
                                children: [
                                  // Category icon
                                  Container(
                                    padding: const EdgeInsets.all(11),
                                    decoration: BoxDecoration(
                                        color: color.withValues(alpha: 0.12),
                                        borderRadius:
                                            BorderRadius.circular(14)),
                                    child: Icon(
                                        CategoryHelper.getIcon(t.category),
                                        color: color,
                                        size: 22),
                                  ),
                                  const SizedBox(width: 14),
                                  // Title aur category naam
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(t.title,
                                            style: const TextStyle(
                                                fontWeight: FontWeight.w600,
                                                fontSize: 14,
                                                color: AppColors.textDark)),
                                        const SizedBox(height: 3),
                                        Text(
                                            CategoryHelper.getName(
                                                t.category),
                                            style: const TextStyle(
                                                color: AppColors.textGrey,
                                                fontSize: 12)),
                                      ],
                                    ),
                                  ),
                                  // Amount aur date — income + green, expense - red
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.end,
                                    children: [
                                      Text(
                                        '${t.isIncome ? '+' : '-'}\$${t.amount.toStringAsFixed(2)}',
                                        style: TextStyle(
                                            fontWeight: FontWeight.bold,
                                            fontSize: 14,
                                            color: t.isIncome
                                                ? AppColors.income
                                                : AppColors.expense),
                                      ),
                                      const SizedBox(height: 3),
                                      Text(_fmt(t.date),
                                          style: const TextStyle(
                                              color: AppColors.textGrey,
                                              fontSize: 11)),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Date ko short format mein dikhao — e.g. "Apr 28"
  String _fmt(DateTime d) {
    const m = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
    ];
    return '${m[d.month - 1]} ${d.day}';
  }
}
