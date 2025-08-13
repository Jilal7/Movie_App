import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:task11/helper/constant/images_resource.dart';
import 'package:task11/presentation/router/route_constants.dart';

import '../../../businessLogic/bloc/authbloc/auth_bloc.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    BlocProvider.of<AuthBloc>(context).add(AppStarted());
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state is Authenticated) {
          context.go(HOME_SCREEN_ROUTE);
        } else if (state is Unauthenticated) {
          context.go(ONBOARDING_SCREEN_ROUTE);
        }
      },
      child: BlocBuilder<AuthBloc, AuthState>(
        builder: (context, state) {
          bool showSplash = true;

          if (state is SplashState) {
            showSplash = state.showSplash;
          }
          return Scaffold(
            body:
                showSplash
                    ? Stack(
                      fit: StackFit.expand,
                      children: [
                        Image.asset(
                          ImageResource.IMAGE_SPLASH_BACKGROUND,
                          fit: BoxFit.cover,
                        ),
                      ],
                    )
                    : Container(),
          );
        },
      ),
    );
  }
}
