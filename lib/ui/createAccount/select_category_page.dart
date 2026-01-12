import 'package:flutter/material.dart';
import 'package:salon_management/components/custom_button.dart';
import 'package:salon_management/domain/colors/app_colors.dart';

class SelectCategoryPage extends StatefulWidget {
  const SelectCategoryPage({super.key});

  @override
  State<SelectCategoryPage> createState() => _SelectCategoryPageState();
}

class _SelectCategoryPageState extends State<SelectCategoryPage> {
  String selectedCategory = "Customer";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryColor,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: [
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Container(
                      height: 160,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        image: DecorationImage(
                          image: AssetImage("assets/logo/logo.png"),
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),
                    SizedBox(height: 20),
                    Text(
                      "Feel Beautiful, Be Confident\nUnleashes Your Inner Glow",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: AppColors.whiteColor,
                        fontWeight: FontWeight.bold,
                        fontSize: 22,
                        height: 1.4,
                      ),
                    ),
                    SizedBox(height: 16),
                    Text(
                      "Create a profile, follow other accounts,\nmake your own Account",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.grey,
                        fontSize: 16,
                        height: 1.4,
                      ),
                    ),
                    SizedBox(height: 28),
                    CustomButton(
                      onTap: () {},
                      text: "Continue with Google",
                      isActive: false,
                      mIconPath: "assets/svg/google.svg",
                    ),
                    SizedBox(height: 12),
                    CustomButton(
                      onTap: () {},
                      text: "Continue with Facebook",
                      isActive: false,
                      mIconPath: "assets/svg/facebook.svg",
                    ),
                    SizedBox(height: 12),
                    CustomButton(
                      onTap: () {},
                      text: "Continue with Apple",
                      isActive: false,
                      mIconPath: "assets/svg/apple.svg",
                    ),
                    SizedBox(height: 12),
                    CustomButton(
                      onTap: () {},
                      text: "Use phone or email",
                      mIconPath: "assets/svg/user.svg",
                    ),
                    SizedBox(height: 24),
                    RichText(
                      textAlign: TextAlign.center,
                      text: TextSpan(
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.grey,
                          height: 1.4,
                        ),
                        children: [
                          TextSpan(text: "By continuing, you agree to our "),
                          TextSpan(
                            text: "Terms of Service ",
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          TextSpan(text: "and acknowledge that you have read our "),
                          TextSpan(
                            text: "Privacy Policy ",
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          TextSpan(
                            text:
                            "to learn how we collect, use and share your data.",
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              RichText(
                textAlign: TextAlign.center,
                text: TextSpan(
                  style: TextStyle(
                    fontSize: 20,
                    color: Colors.grey,
                  ),
                  children: [
                    TextSpan(text: "Already have an account? "),
                    TextSpan(
                      text: "Log in",
                      style: TextStyle(
                        color: AppColors.primaryBlueColor,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget step1(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        "Create Account",
        style: TextStyle(
          color: AppColors.whiteColor,
          fontWeight: FontWeight.bold,
          fontSize: 22,
        ),
      ),
      SizedBox(height: 5),
      Text(
        "Welcome to WishAlpha",
        style: const TextStyle(
          color: Colors.grey,
          fontSize: 16,
        ),
      ),
      Container(
        height: 300,
        width: double.infinity,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          image: DecorationImage(
            image: AssetImage("assets/images/salon.png"),
            fit: BoxFit.contain,
          ),
        ),
      ),
      Text(
        "Select Category",
        style: TextStyle(
          color: AppColors.whiteColor,
          fontWeight: FontWeight.bold,
          fontSize: 22,
        ),
      ),
      SizedBox(height: 12),
      _categoryTile(
        title: "Saloon Owners",
        subtitle: "Those who have the shop",
        icon: Icons.store,
      ),
      _categoryTile(
        title: "Barber",
        subtitle: "Those who sell Service",
        icon: Icons.content_cut,
      ),
      _categoryTile(
        title: "Customer",
        subtitle: "Those who need Service",
        icon: Icons.person,
      ),
      SizedBox(height: 12),
      Text(
        "Once you are done selecting your profession, proceed by clicking on the next button",
        style: const TextStyle(
          color: Colors.grey,
          fontSize: 16,
        ),
      ),
      Spacer(),
      CustomButton(
        onTap: () {
        },
        text: "Next",
      ),
      SizedBox(height: 30),
    ],
  );

  Widget step2(BuildContext context) => Scaffold();

  Widget _categoryTile({
    required String title,
    required String subtitle,
    required IconData icon,
  }) {
    final bool isSelected = selectedCategory == title;
    return GestureDetector(
      onTap: () {
        setState(() {
          selectedCategory = title;
        });
      },
      child: Container(
        margin: EdgeInsets.symmetric(vertical: 8),
        padding: EdgeInsets.all(14),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: Colors.white.withOpacity(0.05),
          border: Border.all(
            color: isSelected ? Colors.blueAccent : Colors.transparent,
            width: 1.5,
          ),
        ),
        child: Row(
          children: [
            CircleAvatar(
              backgroundColor: Colors.blueAccent.withOpacity(0.15),
              child: Icon(icon, color: Colors.blueAccent),
            ),
            SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      color: AppColors.whiteColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: TextStyle(
                      color: Colors.grey.shade400,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              isSelected
                  ? Icons.radio_button_checked
                  : Icons.radio_button_unchecked,
              color: isSelected ? Colors.blueAccent : Colors.grey,
            ),
          ],
        ),
      ),
    );
  }

}
