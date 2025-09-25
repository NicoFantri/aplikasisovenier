import 'package:get/get.dart';

import '../modules/home/bindings/auth_binding.dart';
import '../modules/home/views/home_view.dart';
import '../modules/home/views/login_view.dart';
import '../modules/home/views/register_view.dart';
import '../modules/home/views/forgot_password_view.dart';
import '../modules/home/views/splas_view.dart';
import '../modules/home/views/onbording_view.dart';

part 'app_routes.dart';

class AppPages {
  AppPages._();

  // Initial route is now SPLASH
  static const INITIAL = Routes.SPLASH;

  static final routes = [
    GetPage(
      name: _Paths.SPLASH,
      page: () => const SplashScreen(),
    ),
    GetPage(
      name: _Paths.ONBOARDING,
      page: () => const OnboardingPage(),
    ),
    GetPage(
      name: _Paths.LOGIN,
      page: () => const LoginView(),
      binding: AuthBinding(),
    ),
    GetPage(
      name: _Paths.REGISTER,
      page: () => const RegisterView(),
      binding: AuthBinding(),
    ),
    GetPage(
      name: _Paths.FORGOT_PASSWORD,
      page: () => const ForgotPasswordView(),
      binding: AuthBinding(),
    ),
    GetPage(
      name: _Paths.HOME,
      page: () => const HomeView(),
      binding: AuthBinding(),
    ),
  ];
}