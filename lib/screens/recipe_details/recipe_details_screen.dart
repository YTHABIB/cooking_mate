import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../widgets/recipe_card.dart';
import 'cooking_steps_screen.dart';

class RecipeDetailsScreen extends StatefulWidget {
  const RecipeDetailsScreen({super.key});

  @override
  State<RecipeDetailsScreen> createState() => _RecipeDetailsScreenState();
}

class _RecipeDetailsScreenState extends State<RecipeDetailsScreen> {
  // State Variables (ইউজার এক্সপেরিয়েন্সের জন্য)
  int servings = 1;
  bool isFollowing = false;
  bool isFavorite = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      // CustomScrollView ব্যবহার করা হয়েছে Smooth Scrolling এর জন্য
      body: CustomScrollView(
        slivers: [
          _buildSliverAppBar(),
          SliverToBoxAdapter(
            child: _buildBodyContent(),
          ),
        ],
      ),
      // নিচে স্টিকি 'Start Cook' বাটন
      bottomNavigationBar: _buildBottomBar(),
    );
  }

  // ১. হেডার ইমেজ এবং অ্যাপবার (SliverAppBar)
  Widget _buildSliverAppBar() {
    return SliverAppBar(
      expandedHeight: 300,
      pinned: true,
      backgroundColor: AppColors.background,
      leading: IconButton(
        icon: const CircleAvatar(
          backgroundColor: Colors.white,
          child: Icon(Icons.arrow_back, color: Colors.black, size: 20),
        ),
        onPressed: () => Navigator.pop(context),
      ),
      actions: [
        IconButton(
          icon: const CircleAvatar(
            backgroundColor: Colors.white,
            child: Icon(Icons.share_outlined, color: Colors.black, size: 20),
          ),
          onPressed: () {},
        ),
      ],
      flexibleSpace: FlexibleSpaceBar(
        background: Stack(
          fit: StackFit.expand,
          children: [
            // রেসিপির ছবি
            Image.network(
              'https://imrs.foodibd.com/api/v1/image-resize?imageUrl=https%3A%2F%2Fs3.ap-southeast-1.amazonaws.com%2Fcdn.foodibd.com%2Frestaurant-service%2Fmenu%2F2%20Pcs%20Hot%20%26%20Crispy%20Chicken_c89c_20240417082527615.webp&width=400',
              fit: BoxFit.cover,
            ),
            // লাইক কাউন্ট
            Positioned(
              bottom: 40, // কন্টেইনারের নিচে যেন ঢাকা না পড়ে
              left: 20,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.9),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  children: [
                    Icon(isFavorite ? Icons.favorite : Icons.favorite_border,
                        color: isFavorite ? Colors.red : Colors.grey, size: 18),
                    const SizedBox(width: 5),
                    const Text("64", style: TextStyle(fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ২. মূল কন্টেন্ট (সাদা কার্ড যা ইমেজের ওপর ওভারল্যাপ করবে)
  Widget _buildBodyContent() {
    return Container(
      // ট্রিক: ইমেজের ওপর একটু উঠিয়ে দেওয়ার জন্য transform ব্যবহার করা হয়েছে
      transform: Matrix4.translationValues(0, -30, 0),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
      ),
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ছোট্ট ড্র্যাগ হ্যান্ডেল
          Center(
            child: Container(
              height: 4, width: 40,
              decoration: BoxDecoration(color: Colors.grey.shade300, borderRadius: BorderRadius.circular(2)),
            ),
          ),
          const SizedBox(height: 20),

          _buildTitleAndDescription(),
          const SizedBox(height: 20),
          _buildInfoRow(),
          const SizedBox(height: 20),
          _buildChefProfile(),
          const SizedBox(height: 24),
          _buildIngredientsSection(),
          const SizedBox(height: 20),
          _buildNutritionSection(),
          const SizedBox(height: 24),
          _buildReviewSection(),
          const SizedBox(height: 24),
          _buildSimilarRecipes(),
        ],
      ),
    );
  }

  Widget _buildTitleAndDescription() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text("Royal Chicken Biryani", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
        const SizedBox(height: 5),
        Row(
          children: [
            Icon(Icons.restaurant, color: AppColors.primary.withOpacity(0.8), size: 16),
            const SizedBox(width: 5),
            Text("Lunch", style: TextStyle(color: AppColors.primary.withOpacity(0.8), fontWeight: FontWeight.w500)),
          ],
        ),
        const SizedBox(height: 12),
        const Text(
          "Spicy Beef Bhuna is a rich and flavorful South Asian dish made with tender beef, slow-cooked in a thick, aromatic gravy.",
          style: TextStyle(color: AppColors.textSubtitle, height: 1.5),
        ),
      ],
    );
  }

  Widget _buildInfoRow() {
    return Row(
      children: [
        Expanded(child: _buildInfoCard(Icons.access_time, "Cooking Time", "1hr 40minutes")),
        const SizedBox(width: 15),
        Expanded(child: _buildInfoCard(Icons.kitchen, "Missing ingredient", "1")),
      ],
    );
  }

  Widget _buildInfoCard(IconData icon, String title, String subtitle) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: Colors.grey.shade50, borderRadius: BorderRadius.circular(15)),
      child: Row(
        children: [
          Icon(icon, color: Colors.grey, size: 24),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontSize: 10, color: Colors.grey)),
                Text(subtitle, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _buildChefProfile() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        children: [
          const CircleAvatar(
            backgroundImage: NetworkImage('https://images.unsplash.com/photo-1583394293214-28ded15ee548?w=500&auto=format&fit=crop&q=60'),
          ),
          const SizedBox(width: 12),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Noman Khan", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                Text("12 Followers", style: TextStyle(color: Colors.grey, fontSize: 12)),
              ],
            ),
          ),
          ElevatedButton(
            onPressed: () => setState(() => isFollowing = !isFollowing),
            style: ElevatedButton.styleFrom(
              backgroundColor: isFollowing ? Colors.grey.shade200 : AppColors.primary,
              elevation: 0,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            ),
            child: Text(
              isFollowing ? "Following" : "Follow",
              style: TextStyle(color: isFollowing ? Colors.black : Colors.white),
            ),
          ),
        ],
      ),
    );
  }

  // ৩. ডাইনামিক ইনগ্রেডিয়েন্টস সেকশন (State Management Example)
  Widget _buildIngredientsSection() {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade200),
        borderRadius: BorderRadius.circular(15),
      ),
      child: ExpansionTile(
        initiallyExpanded: true,
        title: const Text("Ingredients Measurement", style: TextStyle(fontWeight: FontWeight.bold)),
        children: [
          // Serving Adjuster
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildServingButton(Icons.remove, () {
                  if (servings > 1) setState(() => servings--);
                }),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    children: [
                      Text("$servings", style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                      const Text("Serving", style: TextStyle(fontSize: 12, color: Colors.grey)),
                    ],
                  ),
                ),
                _buildServingButton(Icons.add, () => setState(() => servings++)),
              ],
            ),
          ),
          const Divider(),
          // Ingredients List (Multiplied by servings)
          _buildIngredientItem("Rice", 2 * servings, "cups", 400 * servings, "g", true),
          _buildIngredientItem("Chicken", 1 * servings, "", 500 * servings, "g", true),
          _buildIngredientItem("Yogurt", 1 * servings, "cup", 250 * servings, "ml", false), // Missing item
          _buildIngredientItem("Oil", 4 * servings, "tablespoons", 60 * servings, "ml", true),
          const SizedBox(height: 10),
        ],
      ),
    );
  }

  Widget _buildServingButton(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(color: AppColors.primary.withOpacity(0.8), borderRadius: BorderRadius.circular(8)),
        child: Icon(icon, color: Colors.white, size: 20),
      ),
    );
  }

  Widget _buildIngredientItem(String name, num qty1, String unit1, num qty2, String unit2, bool hasItem) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      child: Row(
        children: [
          Icon(hasItem ? Icons.check_circle : Icons.cancel, color: hasItem ? Colors.grey.shade400 : Colors.red, size: 20),
          const SizedBox(width: 10),
          Text(name, style: const TextStyle(fontWeight: FontWeight.w500)),
          const Spacer(),
          Text(
            "${qty1 > 0 ? '$qty1 $unit1 OR ' : ''}$qty2$unit2",
            style: const TextStyle(color: Colors.grey, fontSize: 12),
          ),
        ],
      ),
    );
  }

  Widget _buildNutritionSection() {
    return ExpansionTile(
      title: const Text("Nutrition per serving", style: TextStyle(fontWeight: FontWeight.bold)),
      children: [
        _buildNutritionItem("Carbohydrates", "1020g"),
        _buildNutritionItem("Protein", "250g"),
        _buildNutritionItem("Fat", "300g"),
      ],
    );
  }

  Widget _buildNutritionItem(String name, String amount) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(name, style: const TextStyle(color: Colors.grey)),
          Text(amount, style: const TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _buildReviewSection() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.grey.shade100, borderRadius: BorderRadius.circular(15)),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text("All Reviews (12)", style: TextStyle(fontWeight: FontWeight.bold)),
              Text("View All", style: TextStyle(color: Colors.grey.shade600, fontSize: 12)),
            ],
          ),
          const SizedBox(height: 15),
          Row(
            children: [
              const CircleAvatar(radius: 16, backgroundImage: NetworkImage('https://cdn.interactivecares.com/backend/user/2c75f8100adf4172a8542404e35071c8.png')),
              const SizedBox(width: 10),
              Expanded(
                child: Container(
                  height: 40,
                  padding: const EdgeInsets.symmetric(horizontal: 15),
                  decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20)),
                  alignment: Alignment.centerLeft,
                  child: const Text("Write your comment...", style: TextStyle(color: Colors.grey, fontSize: 12)),
                ),
              ),
            ],
          )
        ],
      ),
    );
  }

  Widget _buildSimilarRecipes() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text("Similar Recipe", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 15),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2, crossAxisSpacing: 15, mainAxisSpacing: 15, childAspectRatio: 0.75,
          ),
          itemCount: 4,
          itemBuilder: (context, index) {
            return const RecipeCard(
              title: "Spicy Beef Bhuna",
              imageUrl: 'https://imrs.foodibd.com/api/v1/image-resize?imageUrl=https%3A%2F%2Fs3.ap-southeast-1.amazonaws.com%2Fcdn.foodibd.com%2Frestaurant-service%2FApon-Shipon-Biryani-House-1d28-20241214072546847.jpg&width=400',
              time: "45 minutes",
            );
          },
        ),
      ],
    );
  }

  // ৪. ফ্লোটিং স্টার্ট কুক বাটন
  Widget _buildBottomBar() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.1), blurRadius: 10, offset: const Offset(0, -5))],
      ),
      child: SafeArea(
        child: ElevatedButton.icon(
          onPressed: () {
            // 💡 এখানে Navigation যুক্ত করা হলো
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const CookingStepsScreen()),
            );
          },
          icon: const Icon(Icons.play_arrow, color: Colors.white),
          label: const Text("Start Cook", style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primary,
            minimumSize: const Size(double.infinity, 50),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
          ),
        ),
      ),
    );
  }
}