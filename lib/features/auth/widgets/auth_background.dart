import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../gen/assets.gen.dart';
import '../../../gen/colors.gen.dart';

class AuthBackground extends StatelessWidget {
  final Widget child;

  const AuthBackground({
    super.key,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldColor,
      body: SizedBox.expand(
        child: Stack(
          children: [
            // Background subtle glows isolated in a single RepaintBoundary
            Positioned.fill(
              child: RepaintBoundary(
                child: IgnorePointer(
                  child: Stack(
                    children: [
                      Positioned(
                        top: 50.h,
                        left: -80.w,
                        child: Image.asset(
                          Assets.images.leftGlow.path,
                          width: 280.w,
                          cacheWidth: 600,
                          fit: BoxFit.contain,
                        ),
                      ),
                      Positioned(
                        top: 130.h,
                        right: -70.w,
                        child: Image.asset(
                          Assets.images.rightGlow.path,
                          width: 260.w,
                          cacheWidth: 550,
                          fit: BoxFit.contain,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // Screen content
            SafeArea(
              child: child,
            ),
          ],
        ),
      ),
    );
  }
}
