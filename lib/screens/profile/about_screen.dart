import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.lightMint,
      body: SafeArea(
        child: Column(
          children: [
            // ── App Bar ──
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.06), blurRadius: 8)],
                      ),
                      child: const Icon(Icons.arrow_back_ios_new_rounded, size: 17, color: AppColors.textDark),
                    ),
                  ),
                  const SizedBox(width: 16),
                  const Text('About FinWise', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: AppColors.textDark)),
                ],
              ),
            ),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    // ── Logo hero ──
                    Container(
                      padding: const EdgeInsets.symmetric(vertical: 36),
                      child: Column(
                        children: [
                          Container(
                            width: 90,
                            height: 90,
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                colors: [Color(0xFF0DCE99), Color(0xFF00A878)],
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              ),
                              borderRadius: BorderRadius.circular(24),
                              boxShadow: [BoxShadow(color: AppColors.primaryGreen.withValues(alpha: 0.35), blurRadius: 20, offset: const Offset(0, 8))],
                            ),
                            child: const Center(
                              child: Icon(Icons.account_balance_wallet_rounded, color: Colors.white, size: 44),
                            ),
                          ),
                          const SizedBox(height: 16),
                          const Text('FinWise', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: AppColors.textDark, letterSpacing: 1)),
                          const SizedBox(height: 4),
                          const Text('Version 1.0.0', style: TextStyle(color: AppColors.textGrey, fontSize: 13)),
                          const SizedBox(height: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                            decoration: BoxDecoration(color: AppColors.softGreen, borderRadius: BorderRadius.circular(20)),
                            child: const Text('Finance Manager', style: TextStyle(color: AppColors.primaryGreen, fontSize: 12, fontWeight: FontWeight.w600)),
                          ),
                        ],
                      ),
                    ),

                    // ── Description ──
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 10, offset: const Offset(0, 2))],
                      ),
                      child: const Text(
                        'FinWise is a clean, elegant personal finance manager designed to help you take control of your money. Track income and expenses, set budgets, and visualize your spending — all in one beautiful app.',
                        style: TextStyle(color: AppColors.textGrey, fontSize: 14, height: 1.6),
                        textAlign: TextAlign.center,
                      ),
                    ),

                    const SizedBox(height: 20),

                    // ── Features ──
                    _featureRow(Icons.receipt_long_rounded, 'Transaction Tracking', 'Log income & expenses with categories'),
                    const SizedBox(height: 12),
                    _featureRow(Icons.bar_chart_rounded, 'Spending Statistics', 'Visual breakdowns by category'),
                    const SizedBox(height: 12),
                    _featureRow(Icons.layers_rounded, 'Budget Management', 'Set and track monthly budgets'),
                    const SizedBox(height: 12),
                    _featureRow(Icons.notifications_none_rounded, 'Smart Notifications', 'Alerts for spending and bills'),
                    const SizedBox(height: 12),
                    _featureRow(Icons.lock_outline_rounded, 'Privacy First', 'All data stored locally on device'),

                    const SizedBox(height: 28),

                    // ── Tech info ──
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 10, offset: const Offset(0, 2))],
                      ),
                      child: Column(
                        children: [
                          _infoRow('Framework', 'Flutter'),
                          const Divider(height: 20, color: Color(0xFFF5F5F5)),
                          _infoRow('State Management', 'Provider'),
                          const Divider(height: 20, color: Color(0xFFF5F5F5)),
                          _infoRow('Platform', 'Android & iOS'),
                          const Divider(height: 20, color: Color(0xFFF5F5F5)),
                          _infoRow('Contact', 'support@finwise.app'),
                        ],
                      ),
                    ),

                    const SizedBox(height: 28),
                    const Text('Made with ❤️ for better finances', style: TextStyle(color: AppColors.textGrey, fontSize: 12)),
                    const SizedBox(height: 8),
                    const Text('© 2026 FinWise. All rights reserved.', style: TextStyle(color: AppColors.textGrey, fontSize: 11)),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _featureRow(IconData icon, String title, String subtitle) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.03), blurRadius: 8, offset: const Offset(0, 2))],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(9),
            decoration: BoxDecoration(color: AppColors.softGreen, borderRadius: BorderRadius.circular(12)),
            child: Icon(icon, color: AppColors.primaryGreen, size: 18),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13, color: AppColors.textDark)),
                Text(subtitle, style: const TextStyle(color: AppColors.textGrey, fontSize: 12)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _infoRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: const TextStyle(color: AppColors.textGrey, fontSize: 13)),
        Text(value, style: const TextStyle(color: AppColors.textDark, fontWeight: FontWeight.w600, fontSize: 13)),
      ],
    );
  }
}
