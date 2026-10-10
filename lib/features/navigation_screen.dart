import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../gen/assets.gen.dart';
import '../gen/colors.gen.dart';
import '../helpers/ui_helpers.dart';
import '../home_screen.dart';
import 'ai_agent/presentation/ai_agent_screen.dart';
import 'inbox/presentation/inbox_screen.dart';
import 'manage/presentation/manage_screen.dart';
import 'settings/presentation/settings_screen.dart';

class NavigationScreen extends StatefulWidget {
  final int initialIndex;

  const NavigationScreen({super.key, this.initialIndex = 0});

  @override
  State<NavigationScreen> createState() => _NavigationScreenState();
}

class _NavigationScreenState extends State<NavigationScreen> {
  late int _currentIndex;
  late final List<Widget> _screens;

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.initialIndex;
    _screens = [
      const HomeScreen(),
      const AiAgentScreen(),
      const InboxScreen(),
      const ManageScreen(),
      const SettingsScreen(),
    ];
  }

  void onTabSwitch(int index) {
    if (index >= 0 && index < _screens.length) {
      setState(() {
        _currentIndex = index;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: _currentIndex == 0,
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop && _currentIndex != 0) {
          setState(() {
            _currentIndex = 0;
          });
        }
      },
      child: Scaffold(
        backgroundColor: AppColors.scaffoldColor,
        resizeToAvoidBottomInset: false,
        extendBody: true,
        body: Stack(
          children: [
            // Page content with preserved state via IndexedStack
            Positioned.fill(
              child: IndexedStack(index: _currentIndex, children: _screens),
            ),

            // Production-grade custom notched floating bottom navigation bar
            // Hidden when keyboard is open so it NEVER floats above the keyboard
            if (MediaQuery.of(context).viewInsets.bottom == 0)
              Positioned(
                left: 0,
                right: 0,
                bottom: 0,
                child: _buildBottomNavigationBar(context),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildBottomNavigationBar(BuildContext context) {
    final bottomInset = MediaQuery.of(context).padding.bottom;
    final double barHeight = 66.h;
    final double topProtrusion = 28.h;
    final double totalHeight = barHeight + topProtrusion + bottomInset;
    final double circleSize = 60.r;
    final double circleRadius = circleSize / 2;
    final double circleTop = 2.h;
    final double circleCenterY = circleTop + circleRadius;
    final double clearance = 7.r;

    return SizedBox(
      height: totalHeight,
      width: double.infinity,
      child: Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.bottomCenter,
        children: [
          // 1. Custom Notched Background with Top Edge Contour Border
          Positioned.fill(
            child: CustomPaint(
              size: Size(double.infinity, totalHeight),
              painter: _NotchedNavBarPainter(
                backgroundColor: const Color(0xFF060E17),
                borderColor: const Color(0xFF182A3A),
                topY: topProtrusion,
                circleCenterY: circleCenterY,
                circleRadius: circleRadius,
                clearance: clearance,
              ),
            ),
          ),

          // 2. Regular 4 Nav Items (Home, AI Agent, Manage, Settings)
          Positioned(
            left: 0,
            right: 0,
            bottom: bottomInset,
            height: barHeight,
            child: Padding(
              padding: EdgeInsets.only(top: 8.h, bottom: 4.h),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // Tab 0: Home
                  Expanded(
                    child: _buildNavItem(
                      index: 0,
                      icon: Assets.icons.navHome,
                      label: 'Home',
                    ),
                  ),

                  // Tab 1: AI Agent
                  Expanded(
                    child: _buildNavItem(
                      index: 1,
                      icon: Assets.icons.navAiAgent,
                      label: 'AI Agent',
                    ),
                  ),

                  // Center gap allocated precisely for the elevated Inbox button and notch clearance
                  SizedBox(width: (circleRadius + clearance) * 2 + 10.w),

                  // Tab 3: Manage
                  Expanded(
                    child: _buildNavItem(
                      index: 3,
                      icon: Assets.icons.navManage,
                      label: 'Manage',
                    ),
                  ),

                  // Tab 4: Settings
                  Expanded(
                    child: _buildNavItem(
                      index: 4,
                      icon: Assets.icons.navSettings,
                      label: 'Settings',
                    ),
                  ),
                ],
              ),
            ),
          ),

          // 3. Center Elevated Circular "Inbox" Button with safe clearance underneath
          Positioned(
            top: circleTop,
            left: 0,
            right: 0,
            child: Center(child: _buildCenterInboxButton(circleSize)),
          ),
        ],
      ),
    );
  }

  Widget _buildNavItem({
    required int index,
    required String icon,
    required String label,
  }) {
    final bool isSelected = _currentIndex == index;
    // Vivid blue when selected matching design screenshot; crisp white when unselected
    final Color activeColor = AppColors.c0C8DF8;
    final Color inactiveColor = Colors.white;

    return GestureDetector(
      onTap: () => onTabSwitch(index),
      behavior: HitTestBehavior.opaque,
      child: AnimatedScale(
        scale: isSelected ? 1.04 : 1.0,
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOutCubic,
        child: Center(
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                SvgPicture.asset(
                  icon,
                  width: 20.w,
                  height: 20.h,
                  colorFilter: ColorFilter.mode(
                    isSelected ? activeColor : inactiveColor,
                    BlendMode.srcIn,
                  ),
                ),
                UIHelper.verticalSpace(3.h),
                Text(
                  label,
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 11.5.sp,
                    fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                    color: isSelected ? activeColor : inactiveColor,
                    height: 1.1,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCenterInboxButton(double size) {
    final bool isSelected = _currentIndex == 2;

    return GestureDetector(
      onTap: () => onTabSwitch(2),
      behavior: HitTestBehavior.opaque,
      child: AnimatedScale(
        scale: isSelected ? 1.05 : 1.0,
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOutCubic,
        child: Container(
          width: size,
          height: size,
          padding: EdgeInsets.all(4.r),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: const LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Color(0xFF007BFF), // Vivid Sky/Azure Blue
                Color(0xFF00E5FF), // Vibrant Electric Cyan
              ],
            ),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF00D4FF).withValues(alpha: 0.38),
                blurRadius: 16,
                spreadRadius: 1,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Center(
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Stack(
                    clipBehavior: Clip.none,
                    children: [
                      SvgPicture.asset(
                        Assets.icons.navInbox,
                        width: 20.w,
                        height: 20.h,
                        colorFilter: const ColorFilter.mode(
                          Colors.white,
                          BlendMode.srcIn,
                        ),
                      ),

                      // Notification Badge (Red pill with "8")
                      Positioned(
                        top: -5.h,
                        right: -7.w,
                        child: Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 3.5.w,
                            vertical: 0.6.h,
                          ),
                          constraints: BoxConstraints(
                            minWidth: 12.r,
                            minHeight: 12.r,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFFFF2D55),
                            borderRadius: BorderRadius.circular(10.r),
                            border: Border.all(
                              color: Colors.white.withValues(alpha: 0.3),
                              width: 0.8,
                            ),
                          ),
                          alignment: Alignment.center,
                          child: Text(
                            '8',
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              color: Colors.white,
                              fontSize: 8.sp,
                              fontWeight: FontWeight.w700,
                              height: 1.0,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  UIHelper.verticalSpace(2.h),
                  Text(
                    'Inbox',
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 10.5.sp,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                      height: 1.0,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Custom painter that draws the dark navbar background with a graceful concave notch and top border contour
class _NotchedNavBarPainter extends CustomPainter {
  final Color backgroundColor;
  final Color borderColor;
  final double topY;
  final double circleCenterY;
  final double circleRadius;
  final double clearance;

  _NotchedNavBarPainter({
    required this.backgroundColor,
    required this.borderColor,
    required this.topY,
    required this.circleCenterY,
    required this.circleRadius,
    required this.clearance,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final double cx = size.width / 2;
    final double r = circleRadius + clearance;
    final double s = 18.w; // Shoulder transition width
    // Bottom of the notch guarantees a clear gap below the circle
    final double depth = circleCenterY + circleRadius + clearance;

    final fillPaint = Paint()
      ..color = backgroundColor
      ..style = PaintingStyle.fill;

    final borderPaint = Paint()
      ..color = borderColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.0;

    // Build the top contoured path
    final topPath = Path();
    topPath.moveTo(0, topY);
    topPath.lineTo(cx - r - s, topY);

    // Smooth ease-in into notch
    topPath.cubicTo(
      cx - r - (s * 0.35),
      topY,
      cx - r - 2,
      topY + (depth - topY) * 0.22,
      cx - r * 0.72,
      topY + (depth - topY) * 0.68,
    );
    // Smooth trough of notch with clear gap under circle
    topPath.cubicTo(cx - r * 0.38, depth, cx - r * 0.15, depth, cx, depth);
    topPath.cubicTo(
      cx + r * 0.15,
      depth,
      cx + r * 0.38,
      depth,
      cx + r * 0.72,
      topY + (depth - topY) * 0.68,
    );
    // Smooth ease-out from notch to flat top line
    topPath.cubicTo(
      cx + r + 2,
      topY + (depth - topY) * 0.22,
      cx + r + (s * 0.35),
      topY,
      cx + r + s,
      topY,
    );
    topPath.lineTo(size.width, topY);

    // Build fill path by closing around bottom corners
    final fillPath = Path.from(topPath);
    fillPath.lineTo(size.width, size.height);
    fillPath.lineTo(0, size.height);
    fillPath.close();

    // 1. Draw solid dark background
    canvas.drawPath(fillPath, fillPaint);

    // 2. Draw subtle top contoured border stroke
    canvas.drawPath(topPath, borderPaint);
  }

  @override
  bool shouldRepaint(covariant _NotchedNavBarPainter oldDelegate) {
    return oldDelegate.backgroundColor != backgroundColor ||
        oldDelegate.borderColor != borderColor ||
        oldDelegate.topY != topY ||
        oldDelegate.circleCenterY != circleCenterY ||
        oldDelegate.circleRadius != circleRadius ||
        oldDelegate.clearance != clearance;
  }
}

/// Generic placeholder screen with safe bottom padding for tabs
class _NavPlaceholderScreen extends StatelessWidget {
  final String title;

  const _NavPlaceholderScreen({required this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldColor,
      body: SafeArea(
        bottom: false,
        child: Center(
          child: Padding(
            padding: EdgeInsets.only(bottom: 90.h),
            child: Text(
              '$title Screen',
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 22.sp,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
