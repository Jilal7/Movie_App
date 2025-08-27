import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:task11/businessLogic/bloc/bottom_nav_bloc/bottom_nav_cubit.dart';
import 'package:task11/businessLogic/bloc/genresbloc/genres_bloc.dart';
import 'package:task11/businessLogic/bloc/searchbloc/search_bloc.dart';
import 'package:task11/dataProvider/network/network_api_client.dart';
import 'package:task11/presentation/router/route_constants.dart';
import 'package:task11/presentation/screens/authScreen/forget_password_screen.dart';
import 'package:task11/presentation/screens/authScreen/login_screen.dart';
import 'package:task11/presentation/screens/authScreen/new_password_screen.dart';
import 'package:task11/presentation/screens/authScreen/otp_verification_screen.dart';
import 'package:task11/presentation/screens/authScreen/signup_screen.dart';
import 'package:task11/presentation/screens/genresScreen/genres_screen.dart';
import 'package:task11/presentation/screens/homeScreen/home_screen.dart';
import 'package:task11/presentation/screens/onboardingScreen/onboarding_screen.dart';
import 'package:task11/presentation/screens/onboardingScreen/splash_screen.dart';
import 'package:task11/presentation/screens/authScreen/change_password_screen.dart';
import 'package:task11/presentation/screens/searchScreen/search_screen.dart';
import 'package:task11/repository/data_manager.dart';

import '../../businessLogic/bloc/authbloc/auth_bloc.dart';
import '../../businessLogic/bloc/homebloc/home_bloc.dart';
import '../../dataProvider/network/network_interceptor.dart';
import '../../repository/auth_repository.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: Search_SCREEN_ROUTE,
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
          final dio = Dio();
          dio.interceptors.add(NetworkInterceptor());

          return MultiBlocProvider(
            providers: [
              BlocProvider(
                create:
                    (_) => HomeBloc(
                      dataManager: DataManager(
                        networkApiClient: NetworkApiClient(
                          dio,
                          baseUrl: "https://dummyapi.com/",
                        ),
                      ),
                    )..add(LoadAllMoviesEvent()),
              ),
              BlocProvider(create: (_) => BottomNavCubit()),
            ],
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
      GoRoute(
        path: Search_SCREEN_ROUTE,
        builder: (context, state) {
          final dio = Dio();
          dio.interceptors.add(NetworkInterceptor());

          return MultiBlocProvider(
            providers: [
              BlocProvider(
                create:
                    (_) => HomeBloc(
                      dataManager: DataManager(
                        networkApiClient: NetworkApiClient(
                          dio,
                          baseUrl: "https://dummyapi.com/",
                        ),
                      ),
                    )..add(LoadAllMoviesEvent()),
              ),
              BlocProvider(create: (_) => SearchBloc()),
            ],
            child: const SearchScreen(),
          );
        },
      ),
      GoRoute(
        path: Genres_SCREEN_ROUTE,
        builder: (context, state) {
          final dio = Dio();
          dio.interceptors.add(NetworkInterceptor());
          return MultiBlocProvider(
            providers: [
              BlocProvider(create: (_) => GenreBloc()),
              BlocProvider(
                create:
                    (_) => HomeBloc(
                      dataManager: DataManager(
                        networkApiClient: NetworkApiClient(
                          dio,
                          baseUrl: "https://dummyapi.com/",
                        ),
                      ),
                    )..add(LoadAllMoviesEvent()),
              ),
            ],
            child: const GenresScreen(),
          );
        },
      ),
    ],
    errorBuilder:
        (context, state) =>
            Scaffold(body: Center(child: Text(state.error.toString()))),
  );
}
