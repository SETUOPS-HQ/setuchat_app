import 'package:flutter/material.dart';
import '../../../core/base/base_view_model.dart';
import '../../../gen/assets.gen.dart';
import '../../../helpers/all_routes.dart';
import '../../../helpers/navigation_service.dart';
import '../models/onboard_model.dart';

class OnboardingViewModel extends BaseViewModel {
  final PageController pageController = PageController();
  int _currentPage = 0;

  int get currentPage => _currentPage;
  bool get isLastPage => _currentPage == items.length - 1;

  final List<OnboardModel> items = [
    OnboardModel(
      imagePath: Assets.images.onboarding1original.path,
      titleLine1: 'All Conversations',
      titleLine2: 'One Inbox',
      subtitle:
          'Manage chats from Facebook, Instagram, WhatsApp and your website\nin one place.',
    ),
    OnboardModel(
      imagePath: Assets.images.onboarding2.path,
      titleLine1: 'AI That Sells',
      titleLine2: '24/7',
      subtitle:
          'Answer questions, check stock,\nshare products and confirm orders\nautomatically — in Bangla & English.',
    ),
    OnboardModel(
      imagePath: Assets.images.onboarding3.path,
      titleLine1: 'Orders & Growth',
      titleLine2: 'Made Simple',
      subtitle:
          'WhatsApp, Messenger, Instagram\nDM every message flows into a\nsingle, unified inbox.',
    ),
  ];

  void onPageChanged(int index) {
    _currentPage = index;
    notifyListeners();
  }

  void nextPage() {
    if (_currentPage < items.length - 1) {
      pageController.nextPage(
        duration: const Duration(milliseconds: 450),
        curve: Curves.fastOutSlowIn,
      );
    }
  }

  void onSkip() {
    NavigationService.navigateToReplacement(Routes.signinScreen);
  }

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }
}
