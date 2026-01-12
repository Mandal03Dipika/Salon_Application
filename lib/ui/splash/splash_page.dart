import 'dart:async';

import 'package:flutter/material.dart';
import 'package:salon_management/domain/colors/app_colors.dart';
import 'package:salon_management/domain/routes/app_routes.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {

  double _logoSize=200;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_){
      setState(() {
        _logoSize=300;
      });
    });
    Timer(Duration(seconds: 3),(){
      Navigator.pushReplacementNamed(context, AppRoutes.on_boarding_page);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryColor,
      body: Center(
        child: AnimatedContainer(
          duration: Duration(milliseconds: 800),
          curve: Curves.easeOut,
          width: _logoSize,
          height: _logoSize,
          child: Image.asset("assets/logo/logo_name.png",),
        ),
      ),
    );
  }
}
