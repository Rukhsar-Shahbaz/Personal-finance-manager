import 'dart:async';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_colors.dart';
import '../../providers/auth_provider.dart' as app;
import '../auth/onboarding_screen.dart';
import '../main_shell.dart';

// Yeh Splash Screen hai — app open hone par sabse pehle yeh screen dikhti hai
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  // Animation ke liye controller aur animations declare kar rahe hain
  late AnimationController _animCtrl;
  late Animation<double> _fadeAnim;
  late Animation<double> _scaleAnim;

  // Kam se kam itna waqt splash screen dikhni chahiye
  static const _minSplashDuration = Duration(milliseconds: 1800);

  // Agar Firebase kabhi resolve na ho toh 6 second baad navigate kar do
  static const _maxWait = Duration(seconds: 6);

  bool _navigated = false;
  Timer? _maxWaitTimer;

  @override
  void initState() {
    super.initState();

    // Fade aur scale animation shuru kar rahe hain
    _animCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );
    _fadeAnim = CurvedAnimation(parent: _animCtrl, curve: Curves.easeIn);
    _scaleAnim = Tween<double>(begin: 0.85, end: 1.0).animate(
      CurvedAnimation(parent: _animCtrl, curve: Curves.easeOutBack),
    );
    _animCtrl.forward();

    // Auth state check karne ke baad navigate karo
    _waitAndNavigate();

    // Safety timer — kabhi bhi hang na ho
    _maxWaitTimer = Timer(_maxWait, () => _navigate());
  }

  Future<void> _waitAndNavigate() async {
    // Pehle minimum splash time wait karo taake branding dikh sake
    await Future.delayed(_minSplashDuration);
    if (!mounted) return;

    // Ab auth state ka wait karo — unknown se bahar aane tak
    if (context.read<app.AuthProvider>().status == app.AuthStatus.unknown) {
      debugPrint('⏳ Splash: auth state ka intezaar hai...');
      while (mounted) {
        await Future.delayed(const Duration(milliseconds: 100));
        if (!mounted) return;
        final status = context.read<app.AuthProvider>().status;
        if (status != app.AuthStatus.unknown) break;
      }
    }

    _navigate();
  }

  void _navigate() {
    // Agar pehle se navigate ho chuka hai ya widget unmount ho gaya toh kuch mat karo
    if (_navigated || !mounted) return;
    _navigated = true;
    _maxWaitTimer?.cancel();

    final status = context.read<app.AuthProvider>().status;
    debugPrint('🚀 Navigate kar rahe hain — auth status: $status');

    // Agar user logged in hai toh Dashboard, warna Onboarding
    final Widget destination = status == app.AuthStatus.authenticated
        ? const MainShell()
        : const OnboardingScreen();

    Navigator.of(context).pushReplacement(
      PageRouteBuilder(
        pageBuilder: (_, __, ___) => destination,
        transitionsBuilder: (_, anim, __, child) =>
            FadeTransition(opacity: anim, child: child),
        transitionDuration: const Duration(milliseconds: 350),
      ),
    );
  }

  @override
  void dispose() {
    // Resources free kar rahe hain
    _maxWaitTimer?.cancel();
    _animCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Screen ka background color — yahi green color logo ke peeche bhi hoga
      backgroundColor: AppColors.primaryGreen,
      body: Center(
        child: FadeTransition(
          opacity: _fadeAnim,
          child: ScaleTransition(
            scale: _scaleAnim,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // ── App Logo ──
                // Logo ko seedha dikhao bina kisi container ke
                // Transparent background use kar rahe hain taake screen ka green color match kare
                SizedBox(
                  width: 110,
                  height: 110,
                  child: Image.asset(
                    'assets/images/app_logo.png',
                    fit: BoxFit.contain,
                    // Agar image load na ho toh white icon dikhao
                    errorBuilder: (_, __, ___) => const Icon(
                      Icons.account_balance_wallet_rounded,
                      size: 80,
                      color: Colors.white,
                    ),
                  ),
                ),

                const SizedBox(height: 22),

                // ── App ka naam ──
                const Text(
                  'FinWise',
                  style: TextStyle(
                    fontSize: 36,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    letterSpacing: 2.5,
                  ),
                ),

                const SizedBox(height: 6),

                // ── Tagline ──
                const Text(
                  'Smart Finance Manager',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 14,
                    letterSpacing: 0.5,
                  ),
                ),

                const SizedBox(height: 52),

                // ── Loading spinner — Firebase ka wait kar raha hai ──
                const SizedBox(
                  width: 22,
                  height: 22,
                  child: CircularProgressIndicator(
                    color: Colors.white60,
                    strokeWidth: 2.5,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
