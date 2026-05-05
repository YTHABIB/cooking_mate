import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../widgets/section_title.dart'; // Reusable Widget ইমপোর্ট করা হলো
import '../../widgets/recipe_card.dart';   // Reusable Widget ইমপোর্ট করা হলো
import '../recipe_details/recipe_details_screen.dart'; // 💡 ফাইল ইমপোর্ট

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(),
              const SizedBox(height: 20),
              _buildSearchBar(),
              const SizedBox(height: 20),
              _buildBanner(),
              const SizedBox(height: 20),

              // Clean Component Usage
              const SectionTitle(title: "Categories Recipe"),
              _buildCategories(),
              const SizedBox(height: 20),

              SectionTitle(title: "Popular Recipe", onSeeAllTap: () {}),
              _buildPopularRecipes(),
              const SizedBox(height: 20),

              SectionTitle(title: "Top Chef", onSeeAllTap: () {}),
              _buildTopChefs(),
              const SizedBox(height: 20),

              const SectionTitle(title: "Recommended Recipe"),
              _buildRecommendedRecipes(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            const CircleAvatar(
              radius: 20,
              backgroundImage: NetworkImage('https://cdn.interactivecares.com/backend/user/2c75f8100adf4172a8542404e35071c8.png'),
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text("Good Morning,", style: TextStyle(color: AppColors.textSubtitle, fontSize: 12)),
                const Text("Habib!", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              ],
            ),
          ],
        ),
        Stack(
          children: [
            const Icon(Icons.notifications_none, size: 28),
            Positioned(
              right: 2,
              top: 2,
              child: Container(
                height: 10,
                width: 10,
                decoration: const BoxDecoration(color: AppColors.primary, shape: BoxShape.circle),
              ),
            ),
          ],
        )
      ],
    );
  }

  Widget _buildSearchBar() {
    // আগের কোড ঠিক আছে
    return Row(
      children: [
        Expanded(
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            height: 50,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(25),
              boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.1), blurRadius: 10)],
            ),
            child: const Row(
              children: [
                Icon(Icons.search, color: Colors.grey),
                SizedBox(width: 10),
                Expanded(child: TextField(decoration: InputDecoration(hintText: "Search Recipe", border: InputBorder.none))),
                Icon(Icons.tune, color: Colors.grey),
              ],
            ),
          ),
        ),
        const SizedBox(width: 10),
        Container(
          height: 50,
          width: 50,
          decoration: const BoxDecoration(color: AppColors.primary, shape: BoxShape.circle),
          child: const Icon(Icons.restaurant_menu, color: Colors.white),
        ),
      ],
    );
  }

  Widget _buildBanner() {
    // আগের কোড ঠিক আছে
    return Container(
      height: 140,
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        image: const DecorationImage(
          image: NetworkImage('https://imrs.foodibd.com/api/v1/image-resize?imageUrl=https%3A%2F%2Fs3.ap-southeast-1.amazonaws.com%2Fcdn.foodibd.com%2Frestaurant-service%2Fcampaign%2FKFC-Details-16-9-77ff-20260428104143305.png&width=400'),
          fit: BoxFit.cover,
        ),
      ),
    );
  }

  Widget _buildCategories() {
    List<String> categories = ["Breakfast", "Lunch", "Dinner"];
    return SizedBox(
      height: 40,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        itemBuilder: (context, index) {
          return Container(
            margin: const EdgeInsets.only(right: 10),
            padding: const EdgeInsets.symmetric(horizontal: 20),
            decoration: BoxDecoration(
              color: index == 0 ? AppColors.primary.withOpacity(0.1) : Colors.white,
              border: Border.all(color: index == 0 ? AppColors.primary : Colors.grey.shade300),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              children: [
                Icon(Icons.fastfood, size: 16, color: index == 0 ? AppColors.primary : Colors.grey),
                const SizedBox(width: 8),
                Text(categories[index], style: TextStyle(color: index == 0 ? AppColors.primary : Colors.black)),
              ],
            ),
          );
        },
      ),
    );
  }

  // 💡 ম্যাজিক দেখুন! কোড কতটা ছোট হয়ে গেছে Reusable উইজেটের কারণে
  Widget _buildPopularRecipes() {
    return SizedBox(
      height: 220,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: 3,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.only(right: 15),
            child: RecipeCard(
              width: 160,
              title: "Royal Chicken Pulao",
              imageUrl: 'https://imrs.foodibd.com/api/v1/image-resize?imageUrl=https%3A%2F%2Fs3.ap-southeast-1.amazonaws.com%2Fcdn.foodibd.com%2Frestaurant-service%2Fmenu%2F2%20Pcs%20Hot%20%26%20Crispy%20Chicken_c89c_20240417082527615.webp&width=300',
              time: "30 minutes",
              likes: "4.5",
              onTap: () { // 💡 এখানে ক্লিক করলে ডিটেইলস পেইজে যাবে
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const RecipeDetailsScreen()),
                );
              },
            ),
          );
        },
      ),
    );
  }

  Widget _buildTopChefs() {
    // আগের কোড ঠিক আছে
    return SizedBox(
      height: 90,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: 4,
        itemBuilder: (context, index) {
          return const Padding(
            padding: EdgeInsets.only(right: 20.0),
            child: Column(
              children: [
                CircleAvatar(radius: 30, backgroundImage: NetworkImage('https://images.unsplash.com/photo-1583394293214-28ded15ee548?w=500&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8N3x8Y2hlZnxlbnwwfHwwfHx8MA%3D%3D')),
                SizedBox(height: 8),
                Text("Hasan", style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500)),
              ],
            ),
          );
        },
      ),
    );
  }

  // 💡 এখানেও GridView এর ভেতরে RecipeCard উইজেট ব্যবহার করা হয়েছে
  Widget _buildRecommendedRecipes() {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 15,
        mainAxisSpacing: 15,
        childAspectRatio: 0.75,
      ),
      itemCount: 4,
      itemBuilder: (context, index) {
        return RecipeCard(
          title: "Spicy Beef Bhuna",
          imageUrl: 'https://imrs.foodibd.com/api/v1/image-resize?imageUrl=https%3A%2F%2Fs3.ap-southeast-1.amazonaws.com%2Fcdn.foodibd.com%2Frestaurant-service%2FApon-Shipon-Biryani-House-1d28-20241214072546847.jpg&width=400',
          time: "45 minutes",
          onTap: () { // 💡 এখানেও ক্লিক করলে ডিটেইলস পেইজে যাবে
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const RecipeDetailsScreen()),
            );
          },
        );
      },
    );
  }
}