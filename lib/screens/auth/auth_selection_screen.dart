import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import 'sign_in_screen.dart';
import 'sign_up_screen.dart';

class AuthSelectionScreen extends StatelessWidget {
  const AuthSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Spacer(),

              // 1. Illustration (উপরের ছবি)
              Image.asset(
                'assets/images/auth_illustration.png', // আপনার ছবির পাথ দিন
                height: 250,
                errorBuilder: (context, error, stackTrace) =>
                const Icon(Icons.fastfood, size: 150, color: Colors.grey),
              ),

              const SizedBox(height: 40),

              // 2. Titles and Subtitle
              const Text(
                "Get Started",
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textTitle,
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                "Discover tasty recipes, step by step guidance, and a world of flavor at your fingertips",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14,
                  color: AppColors.textSubtitle,
                  height: 1.5,
                ),
              ),

              const Spacer(),

              // 3. Log In Button
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    // Log In পেইজে যাওয়ার কোড
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const SignInScreen()),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  child: const Text(
                    "Log In",
                    style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ),
              ),

              const SizedBox(height: 16),

              // 4. Create New Account Button (Outlined)
              SizedBox(
                width: double.infinity,
                height: 50,
                child: OutlinedButton(
                  onPressed: () {
                    // Sign Up পেইজে যাওয়ার কোড
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const SignUpScreen()),
                    );
                  },
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: AppColors.primary, width: 1.5),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  child: const Text(
                    "Create New Account",
                    style: TextStyle(color: AppColors.primary, fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ),
              ),

              const SizedBox(height: 30),

              // 5. Or continue with Text & Divider
              Row(
                children: [
                  Expanded(child: Divider(color: Colors.grey.shade300, thickness: 1)),
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 10),
                    child: Text(
                      "Or continue with",
                      style: TextStyle(color: Colors.grey, fontSize: 12),
                    ),
                  ),
                  Expanded(child: Divider(color: Colors.grey.shade300, thickness: 1)),
                ],
              ),

              const SizedBox(height: 20),

              // 6. Social Login Buttons (Google & Apple)
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildSocialButton(
                    iconPath: 'assets/images/google_icon.png', // Google আইকনের পাথ
                    fallbackIcon: Icons.g_mobiledata,
                  ),
                  _buildSocialButton(
                    iconPath: 'assets/images/apple_icon.png', // Apple আইকনের পাথ
                    fallbackIcon: Icons.facebook,
                  ),
                ],
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  // সোশ্যাল বাটন তৈরি করার জন্য একটি ছোট Reusable Widget
  Widget _buildSocialButton({required String iconPath, required IconData fallbackIcon}) {
    return Container(
      width: 140,
      height: 50,
      decoration: BoxDecoration(
        color: AppColors.inputBackground, // হালকা ব্যাকগ্রাউন্ড
        borderRadius: BorderRadius.circular(30),
      ),
      child: Center(
        child: Image.asset(
          iconPath,
          height: 24,
          errorBuilder: (context, error, stackTrace) =>
              Icon(fallbackIcon, size: 28, color: Colors.black),
        ),
      ),
    );
  }
}