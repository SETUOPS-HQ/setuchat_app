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
import '../features/manage/customers/view_models/customers_view_model.dart';
import '../features/manage/orders/view_models/orders_view_model.dart';
import '../features/manage/products/view_models/products_view_model.dart';
import '../features/manage/saved_replies/view_models/saved_replies_view_model.dart';
import '../features/manage/view_models/manage_view_model.dart';
import '../features/notification/view_models/notification_view_model.dart';
import '../features/onboarding/view_models/onboarding_view_model.dart';
import '../features/settings/account_settings/view_models/account_settings_view_model.dart';
import '../features/settings/automation_workflows/view_models/automation_workflows_view_model.dart';
import '../features/settings/channel_integrations/view_models/channel_integrations_view_model.dart';
import '../features/settings/ecommerce_integrations/view_models/ecommerce_integrations_view_model.dart';
import '../features/settings/courier_integrations/view_models/courier_integrations_view_model.dart';
import '../features/settings/billing_payments/view_models/billing_payments_view_model.dart';
import '../features/settings/general_preferences/view_models/general_preferences_view_model.dart';
import '../features/settings/team_management/view_models/team_management_view_model.dart';
import '../features/settings/view_models/settings_view_model.dart';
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
  locator.registerFactory<ManageViewModel>(
    () => ManageViewModel(),
  );
  locator.registerFactory<OrdersViewModel>(
    () => OrdersViewModel(),
  );
  locator.registerFactory<ProductsViewModel>(
    () => ProductsViewModel(),
  );
  locator.registerFactory<CustomersViewModel>(
    () => CustomersViewModel(),
  );
  locator.registerFactory<SavedRepliesViewModel>(
    () => SavedRepliesViewModel(),
  );
  locator.registerFactory<SettingsViewModel>(
    () => SettingsViewModel(),
  );
  locator.registerFactory<AccountSettingsViewModel>(
    () => AccountSettingsViewModel(),
  );
  locator.registerFactory<TeamManagementViewModel>(
    () => TeamManagementViewModel(),
  );
  locator.registerFactory<BillingPaymentsViewModel>(
    () => BillingPaymentsViewModel(),
  );
  locator.registerFactory<GeneralPreferencesViewModel>(
    () => GeneralPreferencesViewModel(),
  );
  locator.registerFactory<AutomationWorkflowsViewModel>(
    () => AutomationWorkflowsViewModel(),
  );
  locator.registerFactory<ChannelIntegrationsViewModel>(
    () => ChannelIntegrationsViewModel(),
  );
  locator.registerFactory<EcommerceIntegrationsViewModel>(
    () => EcommerceIntegrationsViewModel(),
  );
  locator.registerFactory<CourierIntegrationsViewModel>(
    () => CourierIntegrationsViewModel(),
  );
}
