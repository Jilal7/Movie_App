import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:task11/businessLogic/homebloc/home_bloc.dart';
import 'package:task11/presentation/repository/movie_repository.dart';
import 'package:task11/presentation/router/route_constants.dart';
import 'package:task11/presentation/screens/authScreen/forget_password_screen.dart';
import 'package:task11/presentation/screens/authScreen/login_screen.dart';
import 'package:task11/presentation/screens/authScreen/new_password_screen.dart';
import 'package:task11/presentation/screens/authScreen/otp_verification_screen.dart';
import 'package:task11/presentation/screens/authScreen/signup_screen.dart';
import 'package:task11/presentation/screens/homeScreen/home_screen.dart';
import 'package:task11/presentation/screens/onboardingScreen/onboarding_screen.dart';
import 'package:task11/presentation/screens/onboardingScreen/splash_screen.dart';
import 'package:task11/presentation/screens/authScreen/change_password_screen.dart';

import '../../businessLogic/bloc/authbloc/auth_bloc.dart';
import '../../repository/auth_repository.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: SPLASH_SCREEN_ROUTE,
    routes: [
      GoRoute(
        path: SPLASH_SCREEN_ROUTE,
        builder: (context, state) {
          return BlocProvider(
            create: (_) => AuthBloc(authRepository: AuthRepository()),
            child: const SplashScreen(),
          );
        },
      ),
      GoRoute(
        path: ONBOARDING_SCREEN_ROUTE,
        builder: (context, state) => const OnboardingScreen(),
      ),
      GoRoute(
        path: LOGIN_SCREEN_ROUTE,
        builder: (context, state) {
          return BlocProvider(
            create: (_) => AuthBloc(authRepository: AuthRepository()),
            child: const LoginScreen(),
          );
        },
      ),
      GoRoute(
        path: SIGNUP_SCREEN_ROUTE,
        builder: (context, state) {
          return BlocProvider(
            create: (_) => AuthBloc(authRepository: AuthRepository()),
            child: const SignupScreen(),
          );
        },
      ),
      GoRoute(
        path: HOME_SCREEN_ROUTE,
        builder: (context, state) {
          return BlocProvider(
            create:
                (_) =>
                    HomeBloc(movieRepository: MovieRepository())
                      ..add(LoadAllMoviesEvent()),
            child: const HomeScreen(),
          );
        },
      ),
      GoRoute(
        path: FORGET_PASSWORD_SCREEN_ROUTE,
        builder: (context, state) {
          return BlocProvider(
            create: (_) => AuthBloc(authRepository: AuthRepository()),
            child: const ForgetPasswordScreen(),
          );
        },
      ),
      GoRoute(
        path: OTP_VERIFICATION_SCREEN_ROUTE,
        builder: (context, state) {
          return BlocProvider(
            create: (_) => AuthBloc(authRepository: AuthRepository()),
            child: const OtpVerificationScreen(),
          );
        },
      ),
      GoRoute(
        path: NEW_PASSWORD_SCREEN_ROUTE,
        builder: (context, state) {
          return BlocProvider(
            create: (_) => AuthBloc(authRepository: AuthRepository()),
            child: const NewPasswordScreen(),
          );
        },
      ),
      GoRoute(
        path: PASSWORD_CHANGE_SCREEN_ROUTE,
        builder: (context, state) => const ChangePasswordScreen(),
      ),
    ],
    errorBuilder:
        (context, state) =>
            Scaffold(body: Center(child: Text(state.error.toString()))),
  );
}
