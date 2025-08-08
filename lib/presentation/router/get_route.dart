import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:task11/presentation/router/routes.dart';
import 'package:task11/presentation/screens/authScreen/forget_password_screen.dart';
import 'package:task11/presentation/screens/authScreen/login_screen.dart';
import 'package:task11/presentation/screens/authScreen/new_password_screen.dart';
import 'package:task11/presentation/screens/authScreen/otp_verification_screen.dart';
import 'package:task11/presentation/screens/authScreen/signup_screen.dart';
import 'package:task11/presentation/screens/home_screen.dart';
import 'package:task11/presentation/screens/onboardingScreen/onboarding_screen.dart';
import 'package:task11/presentation/screens/onboardingScreen/splash_screen.dart';
import 'package:task11/presentation/screens/authScreen/change_password_screen.dart';

import '../../businessLogic/bloc/authbloc/auth_bloc.dart';
import '../../repository/auth_repository.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: AppRoutes.splash,
    routes: [
      GoRoute(
        path: AppRoutes.splash,
        builder: (context, state) {
          return BlocProvider(
            create: (_) => AuthBloc(authRepository: AuthRepository()),
            child: const SplashScreen(),
          );
        },
      ),
      GoRoute(
        path: AppRoutes.onbording,
        builder: (context, state) => const OnboardingScreen(),
      ),
      GoRoute(
        path: AppRoutes.login,
        builder: (context, state) {
          return BlocProvider(
            create: (_) => AuthBloc(authRepository: AuthRepository()),
            child: const LoginScreen(),
          );
        },
      ),
      GoRoute(
        path: AppRoutes.signup,
        builder: (context, state) {
          return BlocProvider(
            create: (_) => AuthBloc(authRepository: AuthRepository()),
            child: const SignupScreen(),
          );
        },
      ),
      GoRoute(
        path: AppRoutes.home,
        builder: (context, state) => const HomeScreen(),
      ),
      GoRoute(
        path: AppRoutes.forgetPassword,
        builder: (context, state) => const ForgetPasswordScreen(),
      ),
      GoRoute(
        path: AppRoutes.otpVerification,
        builder: (context, state) => const OtpVerificationScreen(),
      ),
      GoRoute(
        path: AppRoutes.newPassword,
        builder: (context, state) => const NewPasswordScreen(),
      ),
      GoRoute(
        path: AppRoutes.passwordChange,
        builder: (context, state) => const ChangePasswordScreen(),
      ),
    ],
    errorBuilder:
        (context, state) =>
            Scaffold(body: Center(child: Text(state.error.toString()))),
  );
}
