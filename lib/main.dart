import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';

// আপনার তৈরি করা কনস্ট্যান্ট এবং স্ক্রিন ইমপোর্ট করুন
import 'core/constants/app_colors.dart';
import 'screens/splash/splash_screen.dart';

void main() {
  // Riverpod স্টেট ম্যানেজমেন্ট কাজ করার জন্য পুরো অ্যাপকে ProviderScope-এ রাখতে হবে
  runApp(const ProviderScope(child: CookingMateApp()));
}

class CookingMateApp extends StatelessWidget {
  const CookingMateApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CookingMate',
      debugShowCheckedModeBanner: false, // ডানদিকের কোণার 'DEBUG' ব্যানার সরানোর জন্য

      // অ্যাপের গ্লোবাল থিম (এখান থেকেই পুরো অ্যাপের কালার ও ফন্ট কন্ট্রোল হবে)
      theme: ThemeData(
        primaryColor: AppColors.primary,
        scaffoldBackgroundColor: AppColors.background,
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.primary,
          primary: AppColors.primary,
        ),
        useMaterial3: true,

        // পুরো অ্যাপে স্বয়ংক্রিয়ভাবে Poppins ফন্ট ব্যবহার করার জন্য
        textTheme: GoogleFonts.poppinsTextTheme(
          Theme.of(context).textTheme,
        ),
      ),

      // অ্যাপ ওপেন করলেই প্রথমে Splash Screen আসবে
      home: const SplashScreen(),
    );
  }
}