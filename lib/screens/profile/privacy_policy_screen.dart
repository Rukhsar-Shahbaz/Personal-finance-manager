import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';

class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

  static const _sections = [
    {
      'title': 'Information We Collect',
      'icon': Icons.info_outline_rounded,
      'body':
          'FinWise stores all your financial data — including transactions, budgets, and profile information — locally on your device. We do not collect, transmit, or store any personal data on external servers.',
    },
    {
      'title': 'How We Use Your Data',
      'icon': Icons.data_usage_rounded,
      'body':
          'Your data is used solely to provide the features of the app: tracking income and expenses, displaying statistics, and managing budgets. No data is shared with third parties.',
    },
    {
      'title': 'Data Storage & Security',
      'icon': Icons.security_rounded,
      'body':
          'All data is stored locally on your device using secure storage. We recommend enabling device-level security (PIN, fingerprint, or face unlock) to protect your financial information.',
    },
    {
      'title': 'Third-Party Services',
      'icon': Icons.share_outlined,
      'body':
          'FinWise does not integrate with any third-party analytics, advertising, or tracking services. Your usage data stays entirely on your device.',
    },
    {
      'title': 'Your Rights',
      'icon': Icons.verified_user_outlined,
      'body':
          'You have full control over your data. You can delete any transaction, clear all data, or uninstall the app at any time. Uninstalling the app will permanently remove all stored data.',
    },
    {
      'title': 'Changes to This Policy',
      'icon': Icons.update_rounded,
      'body':
          'We may update this Privacy Policy from time to time. Any changes will be reflected in the app. Continued use of the app after changes constitutes acceptance of the updated policy.',
    },
    {
      'title': 'Contact Us',
      'icon': Icons.mail_outline_rounded,
      'body':
          'If you have any questions about this Privacy Policy, please contact us at privacy@finwise.app.',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.lightMint,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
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
                  const Text('Privacy Policy', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: AppColors.textDark)),
                ],
              ),
            ),

            // ── Last updated ──
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 4, 20, 16),
              child: Text(
                'Last updated: April 18, 2026',
                style: TextStyle(color: AppColors.textGrey.withValues(alpha: 0.8), fontSize: 12),
              ),
            ),

            // ── Content ──
            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                itemCount: _sections.length + 1,
                separatorBuilder: (_, __) => const SizedBox(height: 12),
                itemBuilder: (context, i) {
                  if (i == 0) {
                    return Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFF0DCE99), Color(0xFF00A878)],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: const Row(
                        children: [
                          Icon(Icons.shield_outlined, color: Colors.white, size: 28),
                          SizedBox(width: 14),
                          Expanded(
                            child: Text(
                              'Your privacy matters to us. FinWise is built with a privacy-first approach.',
                              style: TextStyle(color: Colors.white, fontSize: 13, height: 1.4),
                            ),
                          ),
                        ],
                      ),
                    );
                  }
                  final s = _sections[i - 1];
                  return Container(
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(18),
                      boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 8, offset: const Offset(0, 2))],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(color: AppColors.softGreen, borderRadius: BorderRadius.circular(10)),
                              child: Icon(s['icon'] as IconData, color: AppColors.primaryGreen, size: 18),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                s['title'] as String,
                                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: AppColors.textDark),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Text(
                          s['body'] as String,
                          style: const TextStyle(color: AppColors.textGrey, fontSize: 13, height: 1.6),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
