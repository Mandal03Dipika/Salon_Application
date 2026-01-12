import 'package:flutter/cupertino.dart';
import 'package:salon_management/ui/createAccount/select_category_page.dart';
import 'package:salon_management/ui/onBoarding/on_boarding_page.dart';
import 'package:salon_management/ui/splash/splash_page.dart';

class AppRoutes {
  static const String splash_page="/splash";
  static const String on_boarding_page="/boarding";
  static const String create_account="/create";

  static Map<String,Widget Function(BuildContext)> getRoutes() => {
    splash_page:(context)=>SplashPage(),
    on_boarding_page:(context)=>OnBoardingPage(),
    create_account:(context)=>SelectCategoryPage(),

  };

}
