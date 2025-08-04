import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task11/helper/constant/images_resource.dart';
import 'package:task11/presentation/router/routes.dart';

import '../../businessLogic/bloc/authbloc/auth_bloc.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  bool _showSplash = true;

  @override
  void initState() {
    super.initState();

    Future.delayed(const Duration(seconds: 3), () {
      setState(() {
        _showSplash = false;
      });
      BlocProvider.of<AuthBloc>(context).add(AppStarted());
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthBloc, AuthState>(
      listener: (context, state) {
        print(state);
        if (!_showSplash) {
          if (state is Authenticated) {
            Navigator.pushReplacementNamed(context, AppRoutes.home);
          } else if (state is Unauthenticated) {
            Navigator.pushReplacementNamed(context, AppRoutes.onbording);
          }
        }
      },
      child: Scaffold(
        body: Stack(
          fit: StackFit.expand,
          children: [
            Image.asset(
              ImageResource.Image_Splash_Background,
              fit: BoxFit.cover,
            ),
          ],
        ),
      ),
    );
  }
}
