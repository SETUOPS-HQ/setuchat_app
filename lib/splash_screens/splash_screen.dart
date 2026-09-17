import 'package:flutter/material.dart';
import 'package:setuchat/constants/text_font_style.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Text(
          "LOGO ",
          style: TextFontStyle.headline24w700c303030Inter.copyWith(
            fontSize: 50,
          ),
        ),
      ),
    );
  }
}
