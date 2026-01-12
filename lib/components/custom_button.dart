import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:salon_management/domain/colors/app_colors.dart';

class CustomButton extends StatelessWidget {

  VoidCallback onTap;
  double mWidth,mHeight;
  bool isActive;
  String text;
  String? mIconPath;

  CustomButton({
    required this.onTap,
    required this.text,
    this.mIconPath,
    this.mHeight=60,
    this.mWidth=350,
    this.isActive=true
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(30),
        onTap: onTap,
        child: Container(
          width: mWidth,
          height: mHeight,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(30),
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: isActive? [
                Color(0xFF76C4FF),
                Color(0xFF0449D3),
              ] : [
                Color(0xFF181C2A),
                Color(0xFF131723),
              ]
            ),
          ),
          alignment: Alignment.center,
          child: mIconPath!=null ? Row(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              SvgPicture.asset(mIconPath!,),
              SizedBox(width: 15,),
              Text(
                text,
                style: TextStyle(
                  color: AppColors.whiteColor,
                  fontWeight: FontWeight.bold,
                  fontSize: 20
                )
              )
            ],
          ) :
          Text(
              text,
              style: TextStyle(
                  color: AppColors.whiteColor,
                  fontWeight: FontWeight.bold,
                  fontSize: 20
              )
          ),
        ),
      ),
    );
  }
}
