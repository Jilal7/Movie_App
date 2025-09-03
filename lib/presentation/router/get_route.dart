import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:task11/businessLogic/bloc/bottom_nav_bloc/bottom_nav_cubit.dart';
import 'package:task11/businessLogic/bloc/detailbloc/detailbloc_bloc.dart';
import 'package:task11/businessLogic/bloc/favouritebloc/favorite_bloc.dart';
import 'package:task11/businessLogic/bloc/genresbloc/genres_bloc.dart';
import 'package:task11/businessLogic/bloc/searchbloc/search_bloc.dart';
import 'package:task11/dataProvider/network/network_api_client.dart';
import 'package:task11/helper/constant/constants_resource.dart';
import 'package:task11/presentation/router/route_constants.dart';
import 'package:task11/presentation/screens/authScreen/forget_password_screen.dart';
import 'package:task11/presentation/screens/authScreen/login_screen.dart';
import 'package:task11/presentation/screens/authScreen/new_password_screen.dart';
import 'package:task11/presentation/screens/authScreen/otp_verification_screen.dart';
import 'package:task11/presentation/screens/authScreen/signup_screen.dart';
import 'package:task11/presentation/screens/genresScreen/genres_screen.dart';
import 'package:task11/presentation/screens/detailScreen/detail_screen.dart';
import 'package:task11/presentation/screens/favouriteScreen/favourite_screen.dart';
import 'package:task11/presentation/screens/onboardingScreen/onboarding_screen.dart';
import 'package:task11/presentation/screens/onboardingScreen/splash_screen.dart';
import 'package:task11/presentation/screens/authScreen/change_password_screen.dart';
import 'package:task11/presentation/screens/searchScreen/search_screen.dart';
import 'package:task11/repository/data_manager.dart';
import 'package:task11/repository/favourite_repository.dart';

import '../../businessLogic/bloc/authbloc/auth_bloc.dart';
import '../../businessLogic/bloc/homebloc/home_bloc.dart';
import '../../dataProvider/network/network_interceptor.dart';
import '../../repository/auth_repository.dart';
import '../screens/bottom_Nav/bottom_nav_screen.dart';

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
                          // baseUrl: ConstantResources.BASE_URL,
                        ),
                      ),
                    )..add(LoadAllMoviesEvent()),
              ),

              BlocProvider(create: (_) => BottomNavCubit()),

              BlocProvider(
                create:
                    (_) => DetailBloc(
                      dataManager: DataManager(
                        networkApiClient: NetworkApiClient(
                          dio,
                          // baseUrl: ConstantResources.BASE_URL,
                        ),
                      ),
                    ),
              ),
            ],
            child: BottomNavScreen(),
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
        path: DETAIL_SCREEN_ROUTE,
        builder: (context, state) {
          final dio = Dio();
          dio.interceptors.add(NetworkInterceptor());

          final movieId = state.uri.queryParameters['id']; // 'id' parameter

          return MultiBlocProvider(
            providers: [
              BlocProvider(
                create:
                    (_) => DetailBloc(
                      dataManager: DataManager(
                        networkApiClient: NetworkApiClient(dio),
                      ),
                    ),
              ),
              BlocProvider(
                create: (_) => FavoriteBloc(repository: FavoriteRepository()),
              ),
            ],
            child: DetailScreen(
              movieId: movieId != null ? int.parse(movieId) : null,
            ),
          );
        },
      ),
      GoRoute(
        path: FAVOURITE_SCREEN_ROUTE,
        builder: (context, state) {
          return const FavouriteScreen();
        },
      ),
      GoRoute(
        path: SEARCH_SCREEN_ROUTE,
        builder: (context, state) {
          final dio = Dio();
          dio.interceptors.add(NetworkInterceptor());

          return MultiBlocProvider(
            providers: [
              BlocProvider(
                create:
                    (_) => HomeBloc(
                      dataManager: DataManager(
                        networkApiClient: NetworkApiClient(dio),
                      ),
                    )..add(LoadAllMoviesEvent()),
              ),
              BlocProvider(
                create:
                    (_) => SearchBloc(
                      dataManager: DataManager(
                        networkApiClient: NetworkApiClient(dio),
                      ),
                    ),
              ),
            ],
            child: const SearchScreen(),
          );
        },
      ),
      GoRoute(
        path: GENRES_SCREEN_ROUTE,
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
                          // baseUrl: ConstantResources.BASE_URL,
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
