import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:task11/helper/constant/images_resource.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(
            ImageResource.Image_Splash_Background,
            fit: BoxFit.cover,
          )
        ],
      ),
    );
  }
}
