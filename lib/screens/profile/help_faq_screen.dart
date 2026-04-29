import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';

class HelpFaqScreen extends StatefulWidget {
  const HelpFaqScreen({super.key});

  @override
  State<HelpFaqScreen> createState() => _HelpFaqScreenState();
}

class _HelpFaqScreenState extends State<HelpFaqScreen> {
  int? _expandedIndex;

  static const _faqs = [
    {
      'q': 'How do I add a transaction?',
      'a': 'Tap the green + button at the bottom center of the screen. Fill in the amount, title, category, and optional note, then tap "Save Transaction".',
    },
    {
      'q': 'How do I delete a transaction?',
      'a': 'Open any transaction by tapping on it. On the detail screen, tap the delete icon (trash) in the top right corner and confirm.',
    },
    {
      'q': 'How do I set a budget?',
      'a': 'Go to the Budget tab from the bottom navigation. Tap "Set Budget" in the top right to configure monthly limits per category.',
    },
    {
      'q': 'How do I change my currency?',
      'a': 'Go to Profile → Preferences → Currency. Select your preferred currency from the list.',
    },
    {
      'q': 'Can I edit my profile name and email?',
      'a': 'Yes. Go to Profile → Edit Profile (or tap the pencil icon on your avatar). Update your name and email, then tap "Save Changes".',
    },
    {
      'q': 'How do I view spending statistics?',
      'a': 'Tap the Stats tab in the bottom navigation. Toggle between Expense and Income to see category breakdowns with progress bars.',
    },
    {
      'q': 'How do I turn off notifications?',
      'a': 'Go to Profile → Preferences → Push Notifications and toggle it off.',
    },
    {
      'q': 'Is my data stored securely?',
      'a': 'All your data is stored locally on your device. No data is sent to external servers.',
    },
    {
      'q': 'How do I change the app language?',
      'a': 'Go to Profile → Preferences → Language and select your preferred language from the list.',
    },
    {
      'q': 'How do I log out?',
      'a': 'Scroll to the bottom of the Profile screen and tap "Log Out". Confirm in the dialog that appears.',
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
                  const Text('Help & FAQ', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: AppColors.textDark)),
                ],
              ),
            ),

            // ── Contact card ──
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF0DCE99), Color(0xFF00A878)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.2), shape: BoxShape.circle),
                      child: const Icon(Icons.support_agent_rounded, color: Colors.white, size: 24),
                    ),
                    const SizedBox(width: 14),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Need more help?', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14)),
                          SizedBox(height: 2),
                          Text('Contact us at support@finwise.app', style: TextStyle(color: Colors.white70, fontSize: 12)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // ── FAQ list ──
            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                itemCount: _faqs.length,
                separatorBuilder: (_, __) => const SizedBox(height: 10),
                itemBuilder: (context, i) {
                  final isExpanded = _expandedIndex == i;
                  return GestureDetector(
                    onTap: () => setState(() => _expandedIndex = isExpanded ? null : i),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 250),
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(18),
                        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 8, offset: const Offset(0, 2))],
                        border: isExpanded ? Border.all(color: AppColors.primaryGreen.withValues(alpha: 0.3)) : null,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(6),
                                decoration: BoxDecoration(
                                  color: isExpanded ? AppColors.primaryGreen : AppColors.softGreen,
                                  shape: BoxShape.circle,
                                ),
                                child: Icon(
                                  isExpanded ? Icons.remove_rounded : Icons.add_rounded,
                                  color: isExpanded ? Colors.white : AppColors.primaryGreen,
                                  size: 14,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Text(
                                  _faqs[i]['q']!,
                                  style: TextStyle(
                                    fontWeight: FontWeight.w600,
                                    fontSize: 14,
                                    color: isExpanded ? AppColors.primaryGreen : AppColors.textDark,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          if (isExpanded) ...[
                            const SizedBox(height: 12),
                            Padding(
                              padding: const EdgeInsets.only(left: 34),
                              child: Text(
                                _faqs[i]['a']!,
                                style: const TextStyle(color: AppColors.textGrey, fontSize: 13, height: 1.5),
                              ),
                            ),
                          ],
                        ],
                      ),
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
