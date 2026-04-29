import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../components/buttons/custom_button.dart';
import 'login_screen.dart';
import 'signup_screen.dart';

class AuthWelcomeScreen extends StatelessWidget {
  const AuthWelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF1FDF8), // Light mint background
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Spacer(flex: 2),

              // --- LOGO SECTION ---
              Center(
                child: Image.asset(
                  'assets/images/app_logo.png',
                  height: 180,
                  width: 180,
                  fit: BoxFit.contain,
                ),
              ),

              const SizedBox(height: 60),

              // Log In Button
              CustomButton(
                text: 'Log In',
                backgroundColor: AppColors.primaryGreen,
                textColor: Colors.white,
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const LoginScreen()),
                  );
                },
              ),

              const SizedBox(height: 20),

              // Sign Up Button
              CustomButton(
                text: 'Sign Up',
                backgroundColor: const Color(0xFFE0F7EF),
                textColor: const Color(0xFF074D3A),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const SignupScreen()),
                  );
                },
              ),

              const Spacer(flex: 3),
              
            ],
          ),
        ),
      ),
    );
  }
}