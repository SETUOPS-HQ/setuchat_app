import 'package:get_it/get_it.dart';
import 'package:get_storage/get_storage.dart';

import '../features/auth/create_new_password/view_models/create_new_password_view_model.dart';
import '../features/auth/forgot_password/view_models/forgot_password_view_model.dart';
import '../features/auth/otp/view_models/otp_view_model.dart';
import '../features/auth/password_updated/view_models/password_updated_view_model.dart';
import '../features/auth/sign_in/view_models/signin_view_model.dart';
import '../features/auth/sign_up/view_models/signup_view_model.dart';
import '../features/ai_agent/view_models/ai_agent_view_model.dart';
import '../features/chat/view_models/chat_view_model.dart';
import '../features/home/view_models/home_view_model.dart';
import '../features/inbox/view_models/inbox_view_model.dart';
import '../features/notification/view_models/notification_view_model.dart';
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
  locator.registerFactory<ForgotPasswordViewModel>(
    () => ForgotPasswordViewModel(),
  );
  locator.registerFactory<OtpViewModel>(
    () => OtpViewModel(),
  );
  locator.registerFactory<CreateNewPasswordViewModel>(
    () => CreateNewPasswordViewModel(),
  );
  locator.registerFactory<PasswordUpdatedViewModel>(
    () => PasswordUpdatedViewModel(),
  );
  locator.registerFactory<OnboardingViewModel>(
    () => OnboardingViewModel(),
  );
  locator.registerFactory<HomeViewModel>(
    () => HomeViewModel(),
  );
  locator.registerFactory<NotificationViewModel>(
    () => NotificationViewModel(),
  );
  locator.registerFactory<InboxViewModel>(
    () => InboxViewModel(),
  );
  locator.registerFactory<ChatViewModel>(
    () => ChatViewModel(),
  );
  locator.registerFactory<AiAgentViewModel>(
    () => AiAgentViewModel(),
  );
}
