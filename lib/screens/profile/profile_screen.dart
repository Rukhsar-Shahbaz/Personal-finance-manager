import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_colors.dart';
import '../../providers/transaction_provider.dart';
import '../../providers/user_provider.dart';
import '../../providers/auth_provider.dart' as app;
import '../../components/settings/settings_section.dart';
import '../../components/settings/settings_tile.dart';
import '../../components/settings/settings_toggle_tile.dart';
import '../notifications/notifications_screen.dart';
import 'edit_profile_screen.dart';
import 'change_password_screen.dart';
import 'language_screen.dart';
import 'appearance_screen.dart';
import 'help_faq_screen.dart';
import 'privacy_policy_screen.dart';
import 'about_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = context.watch<UserProvider>();
    final txProvider = context.watch<TransactionProvider>();

    return Scaffold(
      backgroundColor: AppColors.lightMint,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // ── Profile Header ──
              _ProfileHeader(user: user, txProvider: txProvider),

              const SizedBox(height: 24),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  children: [
                    // ── Account ──
                    SettingsSection(
                      title: 'Account',
                      children: [
                        SettingsTile(
                          icon: Icons.person_outline_rounded,
                          label: 'Edit Profile',
                          subtitle: user.name,
                          onTap: () => _push(context, const EditProfileScreen()),
                        ),
                        SettingsTile(
                          icon: Icons.lock_outline_rounded,
                          label: 'Change Password',
                          onTap: () => _push(context, const ChangePasswordScreen()),
                        ),
                        SettingsTile(
                          icon: Icons.notifications_none_rounded,
                          label: 'Notifications',
                          onTap: () => _push(context, const NotificationsScreen()),
                        ),
                      ],
                    ),

                    const SizedBox(height: 20),

                    // ── Preferences ──
                    SettingsSection(
                      title: 'Preferences',
                      children: [
                        SettingsToggleTile(
                          icon: Icons.notifications_active_outlined,
                          label: 'Push Notifications',
                          subtitle: user.notificationsEnabled ? 'Enabled' : 'Disabled',
                          value: user.notificationsEnabled,
                          onChanged: (v) => context.read<UserProvider>().toggleNotifications(v),
                        ),
                        SettingsToggleTile(
                          icon: Icons.dark_mode_outlined,
                          label: 'Dark Mode',
                          subtitle: user.darkMode ? 'On' : 'Off',
                          value: user.darkMode,
                          onChanged: (v) => context.read<UserProvider>().toggleDarkMode(v),
                        ),
                        SettingsTile(
                          icon: Icons.palette_outlined,
                          label: 'Appearance',
                          subtitle: 'Theme & display settings',
                          onTap: () => _push(context, const AppearanceScreen()),
                        ),
                        SettingsTile(
                          icon: Icons.language_rounded,
                          label: 'Language',
                          trailing: _ValueBadge(user.language),
                          onTap: () => _push(context, const LanguageScreen()),
                        ),
                        SettingsTile(
                          icon: Icons.attach_money_rounded,
                          label: 'Currency',
                          trailing: _ValueBadge(user.currency),
                          onTap: () => _showCurrencyPicker(context, user),
                        ),
                      ],
                    ),

                    const SizedBox(height: 20),

                    // ── Support ──
                    SettingsSection(
                      title: 'Support',
                      children: [
                        SettingsTile(
                          icon: Icons.help_outline_rounded,
                          label: 'Help & FAQ',
                          onTap: () => _push(context, const HelpFaqScreen()),
                        ),
                        SettingsTile(
                          icon: Icons.privacy_tip_outlined,
                          label: 'Privacy Policy',
                          onTap: () => _push(context, const PrivacyPolicyScreen()),
                        ),
                        SettingsTile(
                          icon: Icons.info_outline_rounded,
                          label: 'About FinWise',
                          subtitle: 'Version 1.0.0',
                          onTap: () => _push(context, const AboutScreen()),
                        ),
                      ],
                    ),

                    const SizedBox(height: 20),

                    // ── Danger zone ──
                    SettingsSection(
                      children: [
                        SettingsTile(
                          icon: Icons.logout_rounded,
                          label: 'Log Out',
                          isDestructive: true,
                          onTap: () => _confirmLogout(context),
                        ),
                      ],
                    ),

                    const SizedBox(height: 32),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _push(BuildContext context, Widget screen) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => screen));
  }

  void _showCurrencyPicker(BuildContext context, UserProvider user) {
    final currencies = [
      {'code': 'USD', 'symbol': '\$', 'name': 'US Dollar'},
      {'code': 'EUR', 'symbol': '€', 'name': 'Euro'},
      {'code': 'GBP', 'symbol': '£', 'name': 'British Pound'},
      {'code': 'PKR', 'symbol': '₨', 'name': 'Pakistani Rupee'},
      {'code': 'INR', 'symbol': '₹', 'name': 'Indian Rupee'},
      {'code': 'AED', 'symbol': 'د.إ', 'name': 'UAE Dirham'},
      {'code': 'SAR', 'symbol': '﷼', 'name': 'Saudi Riyal'},
      {'code': 'JPY', 'symbol': '¥', 'name': 'Japanese Yen'},
    ];

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(28))),
      builder: (_) => Padding(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 36),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Select Currency', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.textDark)),
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Container(
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(color: AppColors.softGreen, shape: BoxShape.circle),
                    child: const Icon(Icons.close_rounded, size: 16, color: AppColors.textDark),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            ...currencies.map((c) {
              final isSelected = user.currency == c['code'];
              return GestureDetector(
                onTap: () {
                  context.read<UserProvider>().setCurrency(c['code']!);
                  Navigator.pop(context);
                },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 180),
                  margin: const EdgeInsets.only(bottom: 8),
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                  decoration: BoxDecoration(
                    color: isSelected ? AppColors.primaryGreen : AppColors.lightMint,
                    borderRadius: BorderRadius.circular(16),
                    border: isSelected ? null : Border.all(color: Colors.transparent),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 36,
                        height: 36,
                        decoration: BoxDecoration(
                          color: isSelected ? Colors.white.withValues(alpha: 0.2) : Colors.white,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Center(
                          child: Text(c['symbol']!, style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: isSelected ? Colors.white : AppColors.textDark)),
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(c['code']!, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: isSelected ? Colors.white : AppColors.textDark)),
                            Text(c['name']!, style: TextStyle(fontSize: 12, color: isSelected ? Colors.white70 : AppColors.textGrey)),
                          ],
                        ),
                      ),
                      if (isSelected) const Icon(Icons.check_circle_rounded, color: Colors.white, size: 20),
                    ],
                  ),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }

  void _confirmLogout(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Row(
          children: [
            Icon(Icons.logout_rounded, color: AppColors.expense, size: 22),
            SizedBox(width: 10),
            Text('Log Out'),
          ],
        ),
        content: const Text('Are you sure you want to log out of FinWise?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel', style: TextStyle(color: AppColors.textGrey))),
          ElevatedButton(
            onPressed: () async {
              Navigator.pop(context); // close dialog
              await context.read<app.AuthProvider>().signOut();
              if (context.mounted) {
                Navigator.of(context).popUntil((r) => r.isFirst);
              }
            },
            style: ElevatedButton.styleFrom(backgroundColor: AppColors.expense, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)), elevation: 0),
            child: const Text('Log Out', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}

// ── Profile Header ──
class _ProfileHeader extends StatelessWidget {
  final UserProvider user;
  final TransactionProvider txProvider;

  const _ProfileHeader({required this.user, required this.txProvider});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(24, 24, 24, 28),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF0DCE99), Color(0xFF00A878)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.only(bottomLeft: Radius.circular(40), bottomRight: Radius.circular(40)),
      ),
      child: Column(
        children: [
          Stack(
            children: [
              CircleAvatar(
                radius: 44,
                backgroundColor: Colors.white,
                child: Text(user.initials, style: const TextStyle(color: AppColors.primaryGreen, fontSize: 30, fontWeight: FontWeight.bold)),
              ),
              Positioned(
                bottom: 0,
                right: 0,
                child: GestureDetector(
                  onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const EditProfileScreen())),
                  child: Container(
                    padding: const EdgeInsets.all(7),
                    decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                    child: const Icon(Icons.edit_rounded, size: 14, color: AppColors.primaryGreen),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(user.name, style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 3),
          Text(user.email, style: const TextStyle(color: Colors.white70, fontSize: 13)),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _stat('Balance', '\$${txProvider.totalBalance.toStringAsFixed(0)}'),
              Container(width: 1, height: 36, color: Colors.white24),
              _stat('Income', '\$${txProvider.totalIncome.toStringAsFixed(0)}'),
              Container(width: 1, height: 36, color: Colors.white24),
              _stat('Expense', '\$${txProvider.totalExpense.toStringAsFixed(0)}'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _stat(String label, String value) {
    return Column(
      children: [
        Text(value, style: const TextStyle(color: Colors.white, fontSize: 17, fontWeight: FontWeight.bold)),
        const SizedBox(height: 2),
        Text(label, style: const TextStyle(color: Colors.white70, fontSize: 11)),
      ],
    );
  }
}

// ── Value badge shown as trailing in tiles ──
class _ValueBadge extends StatelessWidget {
  final String value;
  const _ValueBadge(this.value);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(color: AppColors.softGreen, borderRadius: BorderRadius.circular(12)),
      child: Text(value, style: const TextStyle(color: AppColors.primaryGreen, fontWeight: FontWeight.w700, fontSize: 12)),
    );
  }
}
