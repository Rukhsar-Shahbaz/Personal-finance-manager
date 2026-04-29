import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../components/buttons/custom_button.dart';
import '../../components/inputs/custom_text_field.dart';
import '../../components/headers/auth_header.dart';
import 'password_success_screen.dart';

class NewPasswordScreen extends StatelessWidget {
  const NewPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryGreen,
      body: Column(
        children: [
          const SizedBox(height: 60),
          const Text(
            'New Password',
            style: TextStyle(
              color: Colors.white,
              fontSize: 32,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 30),
          Expanded(
            child: Container(
              width: double.infinity,
              decoration: const BoxDecoration(
                color: Color(0xFFF1FDF8),
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(80),
                  topRight: Radius.circular(80),
                ),
              ),
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 30),
                child: Column(
                  children: [
                    const SizedBox(height: 60),

                    // Header
                    const AuthHeader(title: "New Password"),

                    const SizedBox(height: 40),

                    // New Password Field
                    const Align(
                      alignment: Alignment.centerLeft,
                      child: Text("  New Password", style: TextStyle(fontWeight: FontWeight.bold)),
                    ),
                    const SizedBox(height: 10),
                    const CustomTextField(
                      hintText: '••••••••',
                      isPassword: true,
                    ),

                    const SizedBox(height: 25),

                    // Confirm Password Field
                    const Align(
                      alignment: Alignment.centerLeft,
                      child: Text("  Confirm New Password", style: TextStyle(fontWeight: FontWeight.bold)),
                    ),
                    const SizedBox(height: 10),
                    const CustomTextField(
                      hintText: '••••••••',
                      isPassword: true,
                    ),

                    const SizedBox(height: 50),

                    // Change Password Button
                    CustomButton(
                      text: 'Change Password',
                      backgroundColor: AppColors.primaryGreen,
                      textColor: Colors.white,
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const PasswordSuccessScreen()),
                        );
                      },
                    ),
                    const SizedBox(height: 40),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}