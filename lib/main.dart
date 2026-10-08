import 'dart:developer';
import 'dart:io';

import 'package:auto_animated/auto_animated.dart';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_displaymode/flutter_displaymode.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:setuchat/constants/custome_theme.dart';
import 'package:setuchat/gen/colors.gen.dart';
import 'package:setuchat/helpers/all_routes.dart';
import 'package:setuchat/helpers/di.dart';
import 'package:setuchat/helpers/helpers_method.dart';
import 'package:setuchat/helpers/navigation_service.dart';
import 'package:setuchat/helpers/register_provider.dart';

import 'package:setuchat/loading.dart';
import 'package:setuchat/networks/dio/dio.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await GetStorage.init();
  diSetUp();

  DioSingleton.instance.create();
  try {
    bool isSimulator = false;
    if (Platform.isIOS) {
      isSimulator = Platform.environment.containsKey('SIMULATOR_DEVICE_NAME');
    } else if (Platform.isAndroid) {
      final androidInfo = await DeviceInfoPlugin().androidInfo;
      isSimulator = !androidInfo.isPhysicalDevice;
    }

    if (isSimulator) {
      log('Running on a simulator/emulator. Skipping high refresh rate setting.');
    } else {
      await FlutterDisplayMode.setHighRefreshRate();
      log('High refresh rate mode set successfully.');
    }
  } catch (e) {
    log('Error setting high refresh rate: $e');
  }

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    rotation();
    setInitValue();
    return MultiProvider(
      providers: providers,
      child: AnimateIfVisibleWrapper(
        showItemInterval: const Duration(milliseconds: 150),
        child: PopScope(
          canPop: false,
          onPopInvokedWithResult: (bool didPop, dynamic result) async {
            // showMaterialDialog(context);
          },
          child: LayoutBuilder(
            builder: (context, constraints) {
              return const UtillScreenMobile();
            },
          ),
        ),
      ),
    );
  }
}

class UtillScreenMobile extends StatelessWidget {
  const UtillScreenMobile({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (_, child) {
        return GetMaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'SetuChat',
          theme: ThemeData(
            fontFamily: 'Poppins',
            primarySwatch: CustomTheme.kToDark,
            primaryColor: AppColors.allPrimaryColor,
            useMaterial3: false,
            appBarTheme: const AppBarTheme(
              backgroundColor: AppColors.scaffoldColor,
              elevation: 0,
              foregroundColor: AppColors.c000000,
            ),
            textSelectionTheme: const TextSelectionThemeData(
              cursorColor: AppColors.allPrimaryColor,
            ),
            scaffoldBackgroundColor: AppColors.scaffoldColor,
            pageTransitionsTheme: const PageTransitionsTheme(
              builders: {
                TargetPlatform.android: CupertinoPageTransitionsBuilder(),
                TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
                TargetPlatform.windows: CupertinoPageTransitionsBuilder(),
                TargetPlatform.macOS: CupertinoPageTransitionsBuilder(),
                TargetPlatform.linux: CupertinoPageTransitionsBuilder(),
              },
            ),
          ),
          builder: (context, widget) {
            return MediaQuery(data: MediaQuery.of(context), child: widget!);
          },
          navigatorKey: NavigationService.navigatorKey,
          onGenerateRoute: RouteGenerator.generateRoute,
          home: const Loading(),
        );
      },
    );
  }
}
