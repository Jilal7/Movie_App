import 'package:flutter/material.dart';
import 'package:task11/helper/constant/strings_resource.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: Center(child: Text(StringResources.STR_HOME_SCREEN)));
  }
}
