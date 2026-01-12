import 'package:flutter/material.dart';
import 'package:salon_management/components/custom_button.dart';
import 'package:salon_management/domain/colors/app_colors.dart';
import 'package:salon_management/domain/routes/app_routes.dart';

class OnBoardingPage extends StatefulWidget {
  const OnBoardingPage({super.key});

  @override
  State<OnBoardingPage> createState() => _OnBoardingPageState();
}

class _OnBoardingPageState extends State<OnBoardingPage> {

  final PageController _pageController = PageController();
  int currentPage=0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryColor,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: PageView(
            controller: _pageController,
            onPageChanged: (index) {
              setState(() => currentPage = index);
            },
            children: [
              step1(context),
              step2(context),
            ],
          ),
        ),
      ),
    );
  }

  Widget step1(BuildContext context) => Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Stack(
              children:[
                Container(
                  margin: EdgeInsets.only(top: 20),
                  height: 500,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(24),
                    image: DecorationImage(
                      image: AssetImage("assets/images/chair.png"),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                Positioned.fill(
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(24),
                        image: DecorationImage(
                          image: AssetImage("assets/images/rectangle.png"),
                          fit: BoxFit.cover,
                        ),
                      ),
                    )
                )
              ]
          ),
          SizedBox(height: 24),
          Text(
            "Effortless Elegance, Every\nVisit Redefines Beauty\nStandards",
            textAlign: TextAlign.center,
            style: TextStyle(
              color: AppColors.whiteColor,
              fontWeight: FontWeight.bold,
              fontSize: 22,
              height: 1.3,
            ),
          ),
          SizedBox(height: 12),
          Text(
            "Experience confidence and beauty at WishAlpha.\n"
                "Our experts unleash your inner glow, ensuring you\n"
                "feel beautiful, empowered, and radiant.",
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Colors.grey,
              fontSize: 16,
              height: 1.5,
            ),
          ),
          SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _dot(isActive: true),
              const SizedBox(width: 8),
              _dot(isActive: false),
            ],
          ),
          Spacer(),
          CustomButton(
            onTap: () {
              _pageController.nextPage(
                  duration: const Duration(milliseconds: 400),
                  curve: Curves.easeInOut,);
            },
            text: "Continue",
          ),
          SizedBox(height: 30),
        ],
      );

  Widget step2(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.center,
    children: [
      Stack(
        children:[
          Container(
            margin: EdgeInsets.only(top: 20),
            height: 500,
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              image: DecorationImage(
                image: AssetImage("assets/images/hair_cutting.png"),
                fit: BoxFit.cover,
              ),
            ),
          ),
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(24),
                image: DecorationImage(
                  image: AssetImage("assets/images/rectangle.png"),
                  fit: BoxFit.cover,
                ),
              ),
            )
          )
        ]
      ),
      SizedBox(height: 24),
      Text(
        "Indulge in Glamour, Discover\nConfidence Pampers You to\nPerfection",
        textAlign: TextAlign.center,
        style: TextStyle(
          color: AppColors.whiteColor,
          fontWeight: FontWeight.bold,
          fontSize: 22,
          height: 1.3,
        ),
      ),
      SizedBox(height: 12),
      Text(
        "Indulge in serenity at WishAlpha, where style\nconverges with tranquility. Your haven of beauty\nawaits, a sanctuary for self-care.",
        textAlign: TextAlign.center,
        style: const TextStyle(
          color: Colors.grey,
          fontSize: 16,
          height: 1.5,
        ),
      ),
      SizedBox(height: 24),
      Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _dot(isActive: false),
          const SizedBox(width: 8),
          _dot(isActive: true),
        ],
      ),
      Spacer(),
      CustomButton(
        onTap: () {
          Navigator.pushReplacementNamed(context, AppRoutes.create_account);
        },
        text: "Continue",
      ),
      SizedBox(height: 30),
    ],
  );

  Widget _dot({required bool isActive}) {
    return Container(
      width: isActive ? 10 : 6,
      height: isActive ? 10 : 6,
      decoration: BoxDecoration(
        color: isActive ? Colors.blueAccent : Colors.grey,
        borderRadius: BorderRadius.circular(4),
      ),
    );
  }
}
