import 'package:get_it/get_it.dart';
import 'package:get_storage/get_storage.dart';

import '../core/network/api_client.dart';
import '../features/auth/sign_in/data/auth_local_data_source.dart';
import '../features/auth/sign_in/data/auth_remote_data_source.dart';
import '../features/auth/sign_in/repositories/auth_repository.dart';
import '../features/auth/sign_in/view_models/signin_view_model.dart';
import '../features/onboarding/view_models/onboarding_view_model.dart';
import '../features/splash/view_models/splash_view_model.dart';

final locator = GetIt.instance;
final appData = locator.get<GetStorage>();

void diSetUp() {
  // Storage
  locator.registerSingleton<GetStorage>(GetStorage());

  // Network Client
  locator.registerLazySingleton<ApiClient>(() => DioApiClient());

  // Auth DataSources & Repository
  locator.registerLazySingleton<AuthLocalDataSource>(
    () => AuthLocalDataSourceImpl(storage: locator<GetStorage>()),
  );
  locator.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSourceImpl(apiClient: locator<ApiClient>()),
  );
  locator.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(
      remoteDataSource: locator<AuthRemoteDataSource>(),
      localDataSource: locator<AuthLocalDataSource>(),
    ),
  );

  // ViewModels
  locator.registerFactory<SplashViewModel>(
    () => SplashViewModel(authRepository: locator<AuthRepository>()),
  );
  locator.registerFactory<SigninViewModel>(
    () => SigninViewModel(authRepository: locator<AuthRepository>()),
  );
  locator.registerFactory<OnboardingViewModel>(
    () => OnboardingViewModel(),
  );
}
