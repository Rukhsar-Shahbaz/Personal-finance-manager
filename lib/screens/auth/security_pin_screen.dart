import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../components/buttons/custom_button.dart';
import '../../components/inputs/otp_field.dart';
import 'signup_screen.dart';
import 'new_password_screen.dart';

class SecurityPinScreen extends StatelessWidget {
  const SecurityPinScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryGreen,
      body: Column(
        children: [
          const SizedBox(height: 60),
          const Text(
            'Security Pin',
            style: TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.bold),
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
                    const SizedBox(height: 80),
                    const Text(
                      "Enter Security Pin",
                      style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Color(0xFF074D3A)),
                    ),
                    const SizedBox(height: 40),


                    const Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        OtpField(), // No value passed
                        OtpField(),
                        OtpField(),
                        OtpField(),
                        OtpField(),
                        OtpField(),
                      ],
                    ),

                    const SizedBox(height: 60),

                    CustomButton(
                      text: 'Accept',
                      backgroundColor: AppColors.primaryGreen,
                      textColor: Colors.white,
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const NewPasswordScreen()),
                        );
                      },
                    ),

                    const SizedBox(height: 20),

                    CustomButton(
                      text: 'Send Again',
                      backgroundColor: const Color(0xFFE0F7EF),
                      textColor: const Color(0xFF074D3A),
                      onPressed: () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(builder: (context) => const SecurityPinScreen()),
                        );
                      },
                    ),

                    const SizedBox(height: 120),

                    // Bottom Sign Up Link
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text("Don’t have an account? "),
                        GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (context) => const SignupScreen()),
                            );
                          },
                          child: const Text(
                            "Sign Up",
                            style: TextStyle(color: Colors.blue, fontWeight: FontWeight.bold),
                          ),
                        ),
                      ],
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