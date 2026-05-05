import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../main_screen.dart';

class CongratulationsScreen extends StatelessWidget {
  const CongratulationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const CircleAvatar(
            backgroundColor: Colors.white,
            child: Icon(Icons.arrow_back, color: Colors.black, size: 20),
          ),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 40.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // কনফেটি বা সেলিব্রেশন ইমেজ (আপনার লোকাল ইমেজ ব্যবহার করতে পারেন)
              Image.network(
                'https://cdn-icons-png.flaticon.com/512/1068/1068800.png', // ডামি কনফেটি ইমেজ
                height: 150,
              ),
              const SizedBox(height: 40),

              const Text(
                "Congratulation",
                style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: AppColors.textTitle),
              ),
              const SizedBox(height: 12),

              const Text(
                "You have completed this recipe cooking !!",
                textAlign: TextAlign.center,
                style: TextStyle(color: AppColors.textSubtitle, fontSize: 14, height: 1.5),
              ),
            ],
          ),
        ),
      ),

      // Completed Button
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(24),
        child: SafeArea(
          child: ElevatedButton.icon(
            onPressed: () {
              // পেছনের সব স্ক্রিন ডিলিট করে সরাসরি MainScreen (Home) এ নিয়ে যাবে
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (context) => const MainScreen()),
                    (Route<dynamic> route) => false,
              );
            },
            icon: const Icon(Icons.verified, color: Colors.white),
            label: const Text("Completed", style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              minimumSize: const Size(double.infinity, 55),
              elevation: 0,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
            ),
          ),
        ),
      ),
    );
  }
}