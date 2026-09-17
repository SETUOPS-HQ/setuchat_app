
import 'package:flutter/material.dart';
import 'package:setuchat/constants/text_font_style.dart';
import 'package:setuchat/gen/colors.gen.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          color: AppColors.c000000
        ),
        child: Center(
          child: Text("LOGO",style: TextFontStyle.headline24w700c303030Inter.copyWith(fontSize: 60),),
        ),
      ),
    );
  }
}