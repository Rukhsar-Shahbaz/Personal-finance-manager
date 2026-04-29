import 'services/database_helper.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'core/constants/app_colors.dart';
import 'firebase_options.dart';
import 'providers/auth_provider.dart' as app;
import 'providers/transaction_provider.dart';
import 'providers/notification_provider.dart';
import 'providers/user_provider.dart';
import 'screens/splash/splash_screen.dart';

Future<void> main() async {
  // ── 1. Flutter engine binding ──────────────────────────────────────────
  WidgetsFlutterBinding.ensureInitialized();

  // ── 2. Firebase init — platform-aware ─────────────────────────────────
  // On Web: Firebase is pre-initialized by the <script> tags in index.html.
  // DefaultFirebaseOptions ensures the correct config per platform.
  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
    debugPrint('✅ Firebase Initialized Successfully (platform: ${kIsWeb ? "web" : "native"})');
  } catch (e, stack) {
    debugPrint('❌ Firebase init FAILED: $e');
    debugPrint(stack.toString());
    // App still launches — SplashScreen handles the unauthenticated state
  }

  // ── 3. Status bar styling (native only) ───────────────────────────────
  if (!kIsWeb) {
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
      ),
    );

    // ── 4. Portrait lock (mobile only — web is always free) ─────────────
    await SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);
  }

  runApp(const MyApp());
}

// ══════════════════════════════════════════════════════════════════════════════
// Root widget
// ══════════════════════════════════════════════════════════════════════════════
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        // AuthProvider must be first — others react to its state
        ChangeNotifierProvider(create: (_) => app.AuthProvider()),
        ChangeNotifierProvider(create: (_) => TransactionProvider()),
        ChangeNotifierProvider(create: (_) => NotificationProvider()),
        ChangeNotifierProvider(create: (_) => UserProvider()),
      ],
      child: const _AppRoot(),
    );
  }
}

// ══════════════════════════════════════════════════════════════════════════════
// _AppRoot — wires auth state → UserProvider + TransactionProvider
// ══════════════════════════════════════════════════════════════════════════════
class _AppRoot extends StatefulWidget {
  const _AppRoot();

  @override
  State<_AppRoot> createState() => _AppRootState();
}

class _AppRootState extends State<_AppRoot> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<app.AuthProvider>().addListener(_onAuthChanged);
    });
  }

  void _onAuthChanged() {
    final authProvider = context.read<app.AuthProvider>();
    final userProvider = context.read<UserProvider>();
    final txProvider   = context.read<TransactionProvider>();

    debugPrint('🔄 Auth state → ${authProvider.status}');

    if (authProvider.isAuthenticated && authProvider.userModel != null) {
      userProvider.syncFromFirestore(authProvider.userModel!);
      txProvider.loadFromFirestore(authProvider.userModel!.uid);

      // Ye check karega ke SQLite engine Web par sahi behavior dikha raha hai
      DatabaseHelper.instance.saveTestTransaction(authProvider.userModel!.uid);
      // ──────────────────────────────────────────────────────────────────

    } else if (authProvider.status == app.AuthStatus.unauthenticated) {
      userProvider.reset();
      txProvider.resetToSeed();
    }
  }

  @override
  void dispose() {
    context.read<app.AuthProvider>().removeListener(_onAuthChanged);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'FinWise',
      theme: ThemeData(
        colorSchemeSeed: AppColors.primaryGreen,
        fontFamily: 'Roboto',
        useMaterial3: true,
        scaffoldBackgroundColor: AppColors.lightMint,
        textTheme: const TextTheme(
          bodyMedium: TextStyle(color: AppColors.textDark),
        ),
      ),
      // SplashScreen waits for auth state then routes accordingly
      home: const SplashScreen(),
    );
  }
}
