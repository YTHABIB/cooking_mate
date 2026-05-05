import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),
              // Profile Header
              const Center(
                child: Column(
                  children: [
                    CircleAvatar(
                      radius: 50,
                      backgroundImage: NetworkImage('https://cdn.interactivecares.com/backend/user/2c75f8100adf4172a8542404e35071c8.png'),
                    ),
                    SizedBox(height: 16),
                    Text(
                      "Habib",
                      style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 40),

              // Account Section
              _buildSectionTitle("Account"),
              _buildMenuItem(Icons.person_outline, "Profile Information"),
              _buildMenuItem(Icons.menu_book_outlined, "My Recipe"),
              _buildMenuItem(Icons.emoji_events_outlined, "Achievement"),
              _buildMenuItem(Icons.lock_outline, "Change Password"),
              _buildMenuItem(Icons.delete_outline, "Delete Account"),

              const SizedBox(height: 20),

              // Preferences Section
              _buildSectionTitle("Preferences"),
              _buildMenuItem(Icons.language, "Language", trailingText: "English"),
              _buildMenuItem(
                  Icons.notifications_none,
                  "Notification",
                  trailingWidget: Switch(
                    value: true,
                    onChanged: (val) {},
                    activeColor: AppColors.primary,
                  )
              ),

              const SizedBox(height: 20),

              // About Section
              _buildSectionTitle("About"),
              _buildMenuItem(Icons.verified_user_outlined, "Terms & Condition"),
              _buildMenuItem(Icons.privacy_tip_outlined, "Privacy Policy"),
              _buildMenuItem(Icons.info_outline, "About CookingMate"),
              _buildMenuItem(Icons.logout, "Log Out", isDestructive: true),

              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0, left: 4.0),
      child: Text(
        title,
        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.textSubtitle),
      ),
    );
  }

  Widget _buildMenuItem(IconData icon, String title, {String? trailingText, Widget? trailingWidget, bool isDestructive = false}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.05), blurRadius: 10)],
      ),
      child: ListTile(
        leading: Icon(icon, color: isDestructive ? Colors.red : Colors.black87),
        title: Text(
          title,
          style: TextStyle(
            fontWeight: FontWeight.w500,
            color: isDestructive ? Colors.red : Colors.black87,
          ),
        ),
        trailing: trailingWidget ?? (trailingText != null
            ? Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(trailingText, style: const TextStyle(color: Colors.grey)),
            const SizedBox(width: 5),
            const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
          ],
        )
            : const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey)),
        onTap: () {
          // নেভিগেশন বা অ্যাকশন এখানে যুক্ত হবে
        },
      ),
    );
  }
}