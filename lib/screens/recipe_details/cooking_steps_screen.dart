import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import 'congratulations_screen.dart';

class CookingStepsScreen extends StatefulWidget {
  const CookingStepsScreen({super.key});

  @override
  State<CookingStepsScreen> createState() => _CookingStepsScreenState();
}

class _CookingStepsScreenState extends State<CookingStepsScreen> {
  final PageController _pageController = PageController();
  int _currentStep = 0;
  final int _totalSteps = 4; // ডামি হিসেবে ৪টি স্টেপ নিলাম

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {
            if (_currentStep > 0) {
              _pageController.previousPage(duration: const Duration(milliseconds: 300), curve: Curves.ease);
            } else {
              Navigator.pop(context);
            }
          },
        ),
        title: Text(
          "Step ${_currentStep + 1}",
          style: const TextStyle(color: Colors.black, fontSize: 18, fontWeight: FontWeight.bold),
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(10),
          child: _buildProgressIndicator(),
        ),
      ),
      body: PageView.builder(
        controller: _pageController,
        physics: const BouncingScrollPhysics(),
        onPageChanged: (index) {
          setState(() => _currentStep = index);
        },
        itemCount: _totalSteps,
        itemBuilder: (context, index) {
          return _buildStepContent(index);
        },
      ),
      bottomNavigationBar: _buildBottomButtons(),
    );
  }

  // 1. Progress Indicator (স্ক্রিনশটের ওপরের অরেঞ্জ লাইন)
  Widget _buildProgressIndicator() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      child: Row(
        children: List.generate(_totalSteps, (index) {
          return Expanded(
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 2),
              height: 4,
              decoration: BoxDecoration(
                color: index <= _currentStep ? AppColors.primary : Colors.grey.shade300,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          );
        }),
      ),
    );
  }

  // 2. Main Step Content
  Widget _buildStepContent(int index) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Rice Soaking & Meat Marination",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: AppColors.textTitle),
          ),
          const SizedBox(height: 20),

          // Video/Image Container
          Container(
            height: 200,
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              image: const DecorationImage(
                image: NetworkImage('https://imrs.foodibd.com/api/v1/image-resize?imageUrl=https%3A%2F%2Fs3.ap-southeast-1.amazonaws.com%2Fcdn.foodibd.com%2Frestaurant-service%2Fmenu%2F2%20Pcs%20Hot%20%26%20Crispy%20Chicken_c89c_20240417082527615.webp&width=400'),
                fit: BoxFit.cover,
              ),
            ),
            child: Center(
              child: Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(color: Colors.white.withOpacity(0.8), shape: BoxShape.circle),
                child: const Icon(Icons.play_arrow, color: AppColors.primary, size: 30),
              ),
            ),
          ),
          const SizedBox(height: 24),

          // Ingredients Measurement Collapse
          _buildExpansionTile(
            title: "Ingredients Measurement",
            children: [
              _buildIngredientItem("Rice", "2 cups OR 400g", true),
              _buildIngredientItem("Chicken", "- OR 500g", true),
              _buildIngredientItem("Salt", "- OR 5g", true),
              _buildIngredientItem("Yogurt", "1 cup OR 250ml", false), // Missing item example
            ],
          ),
          const SizedBox(height: 16),

          // Cooking Instruction Collapse
          _buildExpansionTile(
            title: "Cooking Instruction",
            children: [
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                child: Text(
                  "Rinse 400 grams of basmati rice under cold water until the water runs clear. "
                      "Then soak it in water for 30 minutes. Drain and set aside.\n\n"
                      "In a large bowl, combine chicken pieces with yogurt, spices, and let it marinate.",
                  style: TextStyle(color: AppColors.textSubtitle, height: 1.6),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // Reusable Expansion Tile
  Widget _buildExpansionTile({required String title, required List<Widget> children}) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.grey.shade200),
        borderRadius: BorderRadius.circular(15),
      ),
      child: ExpansionTile(
        initiallyExpanded: true,
        iconColor: Colors.black,
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
        children: children,
      ),
    );
  }

  // Reusable Ingredient Item
  Widget _buildIngredientItem(String name, String measurement, bool hasItem) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: [
          Icon(hasItem ? Icons.check_circle : Icons.cancel,
              color: hasItem ? Colors.grey.shade400 : Colors.red, size: 20),
          const SizedBox(width: 10),
          Text(name, style: const TextStyle(fontWeight: FontWeight.w500)),
          const Spacer(),
          Text(measurement, style: const TextStyle(color: Colors.grey, fontSize: 12)),
        ],
      ),
    );
  }

  // 3. Bottom Navigation Buttons
  Widget _buildBottomButtons() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.1), blurRadius: 10, offset: const Offset(0, -5))],
      ),
      child: SafeArea(
        child: Row(
          children: [
            // যদি স্টেপ ১ এর বেশি হয়, তবেই Previous বাটন দেখাবে
            if (_currentStep > 0) ...[
              Expanded(
                flex: 1,
                child: OutlinedButton.icon(
                  onPressed: () {
                    _pageController.previousPage(duration: const Duration(milliseconds: 300), curve: Curves.ease);
                  },
                  icon: const Icon(Icons.arrow_back, color: AppColors.primary, size: 18),
                  label: const Text("Previous", style: TextStyle(color: AppColors.primary)),
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    side: const BorderSide(color: AppColors.primary),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
                  ),
                ),
              ),
              const SizedBox(width: 15),
            ],

            // Next বা Finish বাটন
            Expanded(
              flex: 1,
              child: ElevatedButton(
                onPressed: () {
                  if (_currentStep < _totalSteps - 1) {
                    _pageController.nextPage(duration: const Duration(milliseconds: 300), curve: Curves.ease);
                  } else {
                    // শেষ স্টেপ হলে Congratulations পেইজে যাবে
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) => const CongratulationsScreen()),
                    );
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  elevation: 0,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(_currentStep == _totalSteps - 1 ? "Finish" : "Next",
                        style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                    const SizedBox(width: 5),
                    const Icon(Icons.arrow_forward, color: Colors.white, size: 18),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}