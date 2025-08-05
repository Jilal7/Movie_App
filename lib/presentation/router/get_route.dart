import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:task11/presentation/router/routes.dart';
import 'package:task11/presentation/screens/forget_password_screen.dart';
import 'package:task11/presentation/screens/home_screen.dart';
import 'package:task11/presentation/screens/login_screen.dart';
import 'package:task11/presentation/screens/new_password_screen.dart';
import 'package:task11/presentation/screens/onboarding_screen.dart';
import 'package:task11/presentation/screens/otp_verification_screen.dart';
import 'package:task11/presentation/screens/signup_screen.dart';
import 'package:task11/presentation/screens/splash_screen.dart';

import '../screens/change_password_screen.dart';

class RouteGenerator {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.splash:
        return MaterialPageRoute(builder: (_) => const SplashScreen());
      case AppRoutes.onbording:
        return MaterialPageRoute(builder: (_) => const OnboardingScreen());
      case AppRoutes.login:
        return MaterialPageRoute(builder: (_) => const LoginScreen());
      case AppRoutes.signup:
        return MaterialPageRoute(builder: (_) => const SignupScreen());
      case AppRoutes.home:
        return MaterialPageRoute(builder: (_) => const HomeScreen());
      case AppRoutes.forgetPassword:
        return MaterialPageRoute(builder: (_) => const ForgetPasswordScreen());
      case AppRoutes.otpVerification:
        return MaterialPageRoute(builder: (_) => const OtpVerificationScreen());
      case AppRoutes.newPassword:
        return MaterialPageRoute(builder: (_) => const NewPasswordScreen());
      case AppRoutes.passwordChange:
        return MaterialPageRoute(builder: (_) => const ChangePasswordScreen());

      default:
        return MaterialPageRoute(
          builder: (_) => const Scaffold(body: Center(child: Text('Error'))),
        );
    }
  }
}
