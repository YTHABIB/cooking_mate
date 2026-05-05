import 'package:flutter/material.dart';
import '../main_screen.dart';
import '../../core/constants/app_colors.dart';

class SignInScreen extends StatelessWidget {
  const SignInScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Illustration Placeholder
            Center(
              child: Container(
                height: 200,
                width: 200,
                color: Colors.grey.shade100, // Replace with Image.asset
                child: const Icon(Icons.person, size: 100, color: Colors.grey),
              ),
            ),
            const SizedBox(height: 40),
            const Text(
              "Sign In",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              "If you already have an account please login",
              style: TextStyle(color: AppColors.textSubtitle),
            ),
            const SizedBox(height: 30),

            // Email Input
            TextField(
              decoration: InputDecoration(
                hintText: "Enter your email address",
                filled: true,
                fillColor: AppColors.inputBackground,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: BorderSide.none,
                ),
                contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              ),
            ),
            const SizedBox(height: 16),

            // Password Input
            TextField(
              obscureText: true,
              decoration: InputDecoration(
                hintText: "Enter your password",
                filled: true,
                fillColor: AppColors.inputBackground,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: BorderSide.none,
                ),
                contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              ),
            ),
            const SizedBox(height: 30),

            // Log In Button
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () {
                  // লগইন সফল হলে সরাসরি MainScreen-এ নিয়ে যাবে এবং পেছনের সব স্ক্রিন ক্লিয়ার করে দেবে
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (context) => const MainScreen()),
                        (Route<dynamic> route) => false,
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                ),
                child: const Text("Log In", style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
              ),
            ),
            const SizedBox(height: 16),

            // Forget Password
            Center(
              child: TextButton(
                onPressed: () {},
                child: const Text("Forget Password", style: TextStyle(color: AppColors.primary)),
              ),
            )
          ],
        ),
      ),
    );
  }
}