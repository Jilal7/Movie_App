import 'package:dio/dio.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:task11/helper/constant/dimensions_resource.dart';
import 'package:task11/helper/constant/strings_resource.dart';
import 'package:task11/presentation/router/get_route.dart';
import 'package:task11/repository/data_manager.dart';
import 'businessLogic/homebloc/home_bloc.dart';
import 'dataProvider/network/network_api_client.dart';
import 'dataProvider/network/network_interceptor.dart';
import 'firebase_options.dart';
import 'helper/util/svg_utils.dart';
import 'helper/util/themes.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await SvgUtils.preCacheSVGs();
  SystemTheme.apply(SystemTheme.light);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: Size(DimensionsResources.D_375, DimensionsResources.D_812),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (_, child) {
        return MaterialApp.router(
          routerConfig: AppRouter.router,
          debugShowCheckedModeBanner: false,
          theme: ThemeData(fontFamily: StringResources.STR_FONTS),
        );
      },
    );
  }
}
