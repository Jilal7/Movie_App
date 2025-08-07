import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:task11/presentation/repository/movie_repository.dart';
import 'package:task11/presentation/router/get_route.dart';
import 'package:task11/presentation/router/routes.dart';

import 'businessLogic/homebloc/home_bloc.dart';
import 'helper/constant/colors_resource.dart';
import 'helper/theme/fonts_family.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  var mySystemTheme = SystemUiOverlayStyle.light.copyWith(
    statusBarIconBrightness: Brightness.light,
    statusBarBrightness: Brightness.light,
    statusBarColor: ColorsResource.Primary_Color,
    systemNavigationBarColor:ColorsResource.Primary_Color,
    systemNavigationBarIconBrightness: Brightness.light,
  );

  SystemChrome.setSystemUIOverlayStyle(mySystemTheme);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
    minTextAdapt: true,
    splitScreenMode: true,
    builder:(_,child){
      return MultiBlocProvider(
          providers: [
          BlocProvider(
          create: (_) => HomeBloc(movieRepository: MovieRepository())..add(LoadAllMoviesEvent()),
      ),
      // BlocProvider(
      // create: (_) => HomeBloc(movieRepository: MovieRepository())..add(LoadMoviesEvent('last_month')),
      // ),
      // BlocProvider(
      // create: (_) => HomeBloc(movieRepository: MovieRepository())..add(LoadMoviesEvent('last_6_month')),
      // ),
      ],
      child:MaterialApp(
      theme: ThemeData(
      colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      debugShowCheckedModeBanner: false,
      initialRoute: AppRoutes.home,
      onGenerateRoute: RouteGenerator.generateRoute,
      ) ,
      );
    }



    );


  }
}

