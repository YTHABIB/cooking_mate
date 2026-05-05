import 'package:flutter/material.dart';
import 'package:cooking_mate/screens/onboarding/onboarding_screen.dart'; // আপনার ইমপোর্ট পাথ ঠিক করে নেবেন
import '../../core/constants/app_colors.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    // ৩ সেকেন্ড পর স্বয়ংক্রিয়ভাবে Onboarding স্ক্রিনে যাবে
    Future.delayed(const Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const OnboardingScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // আপনার লোগোর ছবি এখানে দিন
            Image.asset(
              'assets/images/logo.png', // লোগোর পাথ
              height: 100,
              errorBuilder: (context, error, stackTrace) =>
              const Icon(Icons.restaurant_menu, size: 100, color: AppColors.primary),
            ),
            const SizedBox(height: 16),
            const Text(
              'CookingMate',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: AppColors.primary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}