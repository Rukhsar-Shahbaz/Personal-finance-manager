import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import 'auth_welcome_screen.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentIndex = 0;

  // Data list matching your image filenames
  final List<Map<String, String>> _onboardingData = [
    {
      "title": "Welcome To\nExpense Manager",
      "image": "assets/images/onboard1.png",
    },
    {
      "title": "¿Are You Ready To\nTake Control Of\nYour Finances?",
      "image": "assets/images/onboard2.png",
    },
  ];

  @override
  Widget build(BuildContext context) {
    final Size screenSize = MediaQuery.of(context).size;
    final double screenHeight = screenSize.height;

    return Scaffold(
      backgroundColor: AppColors.primaryGreen,
      body: SafeArea(
        child: Column(
          children: [
            Container(
              height: screenHeight * 0.22,
              alignment: Alignment.center,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: PageView.builder(
                controller: _pageController,
                onPageChanged: (index) {
                  setState(() {
                    _currentIndex = index;
                  });
                },
                itemCount: _onboardingData.length,
                itemBuilder: (context, index) {
                  return Center(
                    child: Text(
                      _onboardingData[index]['title']!,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        fontFamily: 'SFProDisplay',
                      ),
                    ),
                  );
                },
              ),
            ),

            // 2. Bottom Section: White Container
            Expanded(
              child: Container(
                width: double.infinity,
                decoration: const BoxDecoration(
                  color: Color(0xFFF1FDF8), // Design ka exact Light Mint background
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(80), // Slightly less rounding professional feel k liye
                    topRight: Radius.circular(80),
                  ),
                ),
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(), // Professional scrolling feel
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const SizedBox(height: 30), // Spacing container k top k neechay professional layout k liye

                      // --- PROFESSIONAL IMAGE IN CIRCLE ---
                      // Design ke mutabiq image ko light green circle k andar centered rkhny k liye
                      Container(
                        height: screenHeight * 0.4, // Responsive height responsive layout k liye
                        width: screenSize.width * 0.8, // Responsive width
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: const Color(0xFFE0F7EF), // Design ka exact light Green circle background
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(25.0), // Padding image k ooper taky wo centered lagy professional
                          child: Center(
                            child: Image.asset(
                              _onboardingData[_currentIndex]['image']!,
                              fit: BoxFit.contain, // Image centered lagy professional
                              errorBuilder: (context, error, stackTrace) {
                                return Text(
                                  "Image not found: ${_onboardingData[_currentIndex]['image']}",
                                  style: const TextStyle(color: Colors.red),
                                );
                              },
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 30), // Spacing image k neechay professional layout k liye

                      // "Next" Button
                      GestureDetector(
                        onTap: () {
                          if (_currentIndex < _onboardingData.length - 1) {
                            _pageController.nextPage(
                              duration: const Duration(milliseconds: 500),
                              curve: Curves.easeInOut,
                            );
                          } else {
                            // Aakhri screen ke baad Welcome screen par professional navigation replacement pushReplacement use kr k
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const AuthWelcomeScreen(),
                              ),
                            );
                          }
                        },
                        child: const Text(
                          "Next",
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF074D3A), // Design ka exact dark Green professional feel k liye
                          ),
                        ),
                      ),

                      const SizedBox(height: 20), // Spacing next button k neechay professional layout k liye

                      // Dots Indicator
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(
                          _onboardingData.length,
                              (index) => AnimatedContainer(
                            duration: const Duration(milliseconds: 300),
                            margin: const EdgeInsets.only(right: 8),
                            height: 12,
                            width: 12,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: _currentIndex == index
                                  ? AppColors.primaryGreen
                                  : Colors.transparent,
                              border: Border.all(
                                color: AppColors.primaryGreen,
                                width: 2,
                              ),
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 40),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}