import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:task11/businessLogic/bloc/authbloc/auth_bloc.dart';
import 'package:task11/helper/constant/colors_resource.dart';
import 'package:task11/helper/theme/fonts_family.dart';
import 'package:task11/presentation/router/get_route.dart';
import 'package:task11/presentation/router/routes.dart';
import 'package:task11/presentation/screens/splash_screen.dart';
import 'package:task11/repository/auth_repository.dart';

import 'firebase_options.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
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
        designSize: const Size(360, 690),
        minTextAdapt: true,
        splitScreenMode: true,
        builder: (_ , child){
         return MultiBlocProvider(
             providers: [
               BlocProvider<AuthBloc>(
                 create: (_) => AuthBloc(authRepository: AuthRepository()),
               )
             ], 
             child:MaterialApp(
                 theme: ThemeData(
                   fontFamily: AppFontFamily.FontFamily_Poppins,
                 ),
                 debugShowCheckedModeBanner: false,
               initialRoute: AppRoutes.splash,
               onGenerateRoute: RouteGenerator.generateRoute,
             ),

         );

        }

    );

  }
}

