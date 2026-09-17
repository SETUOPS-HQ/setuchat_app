import 'package:get_it/get_it.dart';
import 'package:get_storage/get_storage.dart';

import '../features/auth/sign_in/view_models/signin_view_model.dart';
import '../features/auth/sign_up/view_models/signup_view_model.dart';
import '../features/onboarding/view_models/onboarding_view_model.dart';
import '../features/splash/view_models/splash_view_model.dart';

final locator = GetIt.instance;
final appData = locator.get<GetStorage>();

void diSetUp() {
  // Storage
  locator.registerSingleton<GetStorage>(GetStorage());

  // ViewModels (Static design mode - No API dependencies)
  locator.registerFactory<SplashViewModel>(
    () => SplashViewModel(),
  );
  locator.registerFactory<SigninViewModel>(
    () => SigninViewModel(),
  );
  locator.registerFactory<SignupViewModel>(
    () => SignupViewModel(),
  );
  locator.registerFactory<OnboardingViewModel>(
    () => OnboardingViewModel(),
  );
}
