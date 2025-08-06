import 'package:finance_app/core/routing/app_routes.dart';
import 'package:finance_app/features/auth/login_screen.dart';
import 'package:finance_app/features/auth/password_changed.dart';
import 'package:finance_app/features/auth/regester_screen.dart';
import 'package:finance_app/features/main_screen/main_screen.dart';
import 'package:finance_app/features/verify_otp/verify_otp_screen.dart';
import 'package:go_router/go_router.dart';

import '../../features/auth/create_new_password.dart';
import '../../features/auth/forget_password.dart';
import '../../features/onBording_screen.dart';

class RouteGenerationConfig {
  static GoRouter goRouter = GoRouter(
    initialLocation: AppRoutes.onBordingScreen,
    routes: [
      GoRoute(
        path: AppRoutes.onBordingScreen,
        name: AppRoutes.onBordingScreen,
        builder: (context, state) => OnBordingScreen(),
      ),
      GoRoute(
        path: AppRoutes.login,
        name: AppRoutes.login,
        builder: (context, state) => LoginScreen(),
      ),
      GoRoute(
        path: AppRoutes.register,
        name: AppRoutes.register,
        builder: (context, state) => RegesterScreen(),
      ),
      GoRoute(
        path: AppRoutes.forgotPassword,
        name: AppRoutes.forgotPassword,
        builder: (context, state) => ForgetPassword(),
      ),
      GoRoute(
        path: AppRoutes.createNewPassword,
        name: AppRoutes.createNewPassword,
        builder: (context, state) => CreateNewPassword(),
      ),
      GoRoute(
        path: AppRoutes.passwordChanged,
        name: AppRoutes.passwordChanged,
        builder: (context, state) => PasswordChanged(),
      ),
      GoRoute(path: AppRoutes.verifyOtpScreen,
      name:  AppRoutes.verifyOtpScreen,
        builder: (context, state) => VerifyOtpScreen(),
      ),
      GoRoute(
          path:AppRoutes.mainScreen,
        name: AppRoutes.mainScreen,
        builder: (context, state) => MainScreen(),
      )
    ],
  );
}
