import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_colors.dart';
import '../../providers/user_provider.dart';
import '../../components/settings/settings_section.dart';
import '../../components/settings/settings_toggle_tile.dart';
import '../../components/settings/settings_tile.dart';

class AppearanceScreen extends StatelessWidget {
  const AppearanceScreen({super.key});

  static const _themes = [
    {'label': 'Mint Green', 'color': Color(0xFF0DCE99)},
    {'label': 'Ocean Blue', 'color': Color(0xFF2196F3)},
    {'label': 'Royal Purple', 'color': Color(0xFF9C27B0)},
    {'label': 'Coral Red', 'color': Color(0xFFFF5722)},
    {'label': 'Golden', 'color': Color(0xFFFF9800)},
    {'label': 'Slate', 'color': Color(0xFF607D8B)},
  ];

  @override
  Widget build(BuildContext context) {
    final user = context.watch<UserProvider>();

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
                  const Text('Appearance', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: AppColors.textDark)),
                ],
              ),
            ),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // ── Display ──
                    SettingsSection(
                      title: 'Display',
                      children: [
                        SettingsToggleTile(
                          icon: Icons.dark_mode_outlined,
                          label: 'Dark Mode',
                          subtitle: user.darkMode ? 'Currently on' : 'Currently off',
                          value: user.darkMode,
                          onChanged: (v) => context.read<UserProvider>().toggleDarkMode(v),
                        ),
                        SettingsTile(
                          icon: Icons.text_fields_rounded,
                          label: 'Text Size',
                          subtitle: 'Medium',
                          trailing: const _TextSizePreview(),
                        ),
                      ],
                    ),

                    const SizedBox(height: 24),

                    // ── Theme Color ──
                    const Text(
                      'ACCENT COLOR',
                      style: TextStyle(color: AppColors.textGrey, fontSize: 11, fontWeight: FontWeight.w700, letterSpacing: 1.0),
                    ),
                    const SizedBox(height: 10),
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 10, offset: const Offset(0, 2))],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('Choose accent color', style: TextStyle(color: AppColors.textGrey, fontSize: 12)),
                          const SizedBox(height: 14),
                          Wrap(
                            spacing: 12,
                            runSpacing: 12,
                            children: _themes.map((t) {
                              final color = t['color'] as Color;
                              final isSelected = color == AppColors.primaryGreen;
                              return GestureDetector(
                                onTap: () {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text('Theme: ${t['label']} (coming soon)'),
                                      behavior: SnackBarBehavior.floating,
                                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                                      duration: const Duration(seconds: 1),
                                    ),
                                  );
                                },
                                child: Column(
                                  children: [
                                    AnimatedContainer(
                                      duration: const Duration(milliseconds: 200),
                                      width: 48,
                                      height: 48,
                                      decoration: BoxDecoration(
                                        color: color,
                                        shape: BoxShape.circle,
                                        border: isSelected ? Border.all(color: AppColors.textDark, width: 3) : null,
                                        boxShadow: [BoxShadow(color: color.withValues(alpha: 0.4), blurRadius: 8, offset: const Offset(0, 3))],
                                      ),
                                      child: isSelected ? const Icon(Icons.check_rounded, color: Colors.white, size: 20) : null,
                                    ),
                                    const SizedBox(height: 6),
                                    Text(t['label'] as String, style: const TextStyle(fontSize: 10, color: AppColors.textGrey)),
                                  ],
                                ),
                              );
                            }).toList(),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 24),

                    // ── Preview ──
                    const Text(
                      'PREVIEW',
                      style: TextStyle(color: AppColors.textGrey, fontSize: 11, fontWeight: FontWeight.w700, letterSpacing: 1.0),
                    ),
                    const SizedBox(height: 10),
                    _AppPreviewCard(isDark: user.darkMode),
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

class _TextSizePreview extends StatelessWidget {
  const _TextSizePreview();

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Text('A', style: TextStyle(fontSize: 11, color: AppColors.textGrey)),
        const SizedBox(width: 4),
        Container(width: 40, height: 4, decoration: BoxDecoration(color: AppColors.primaryGreen, borderRadius: BorderRadius.circular(4))),
        const SizedBox(width: 4),
        const Text('A', style: TextStyle(fontSize: 17, color: AppColors.textDark, fontWeight: FontWeight.bold)),
      ],
    );
  }
}

class _AppPreviewCard extends StatelessWidget {
  final bool isDark;
  const _AppPreviewCard({required this.isDark});

  @override
  Widget build(BuildContext context) {
    final bg = isDark ? const Color(0xFF1A1A2E) : Colors.white;
    final cardBg = isDark ? const Color(0xFF252540) : AppColors.lightMint;
    final textColor = isDark ? Colors.white : AppColors.textDark;
    final subColor = isDark ? Colors.white54 : AppColors.textGrey;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.08), blurRadius: 12, offset: const Offset(0, 4))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Preview', style: TextStyle(color: textColor, fontWeight: FontWeight.bold, fontSize: 14)),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(color: AppColors.primaryGreen, borderRadius: BorderRadius.circular(10)),
                child: Text(isDark ? 'Dark' : 'Light', style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w600)),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(color: cardBg, borderRadius: BorderRadius.circular(14)),
            child: Row(
              children: [
                Container(width: 36, height: 36, decoration: BoxDecoration(color: AppColors.primaryGreen.withValues(alpha: 0.2), borderRadius: BorderRadius.circular(10))),
                const SizedBox(width: 10),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Salary', style: TextStyle(color: textColor, fontWeight: FontWeight.w600, fontSize: 13)),
                    Text('Income', style: TextStyle(color: subColor, fontSize: 11)),
                  ],
                ),
                const Spacer(),
                Text('+\$4,000', style: const TextStyle(color: AppColors.income, fontWeight: FontWeight.bold, fontSize: 13)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
