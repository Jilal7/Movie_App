import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:task11/helper/constant/colors_resource.dart';
import 'package:task11/helper/constant/dimensions_resource.dart';
import 'package:task11/helper/constant/images_resource.dart';
import 'package:task11/helper/constant/strings_resource.dart';
import 'package:task11/helper/theme/fonts_family.dart';
import 'package:task11/presentation/screens/login_screen.dart';
import 'package:task11/presentation/screens/signup_screen.dart';
import 'package:task11/presentation/widgets/my_app_button.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorsResource.Primary_Color,
        body: Stack(
          fit: StackFit.expand,
          children: <Widget>[
            Image.asset(
              ImageResource.Image_Onbording_Background,
              fit: BoxFit.cover,
            ),
            Positioned(
              top: DimensionsResources.D_230.sp,
              left: DimensionsResources.D_80.sp,
              right:DimensionsResources.D_80.sp,
              child: Container(
                width: DimensionsResources.D_209.w,
                height: DimensionsResources.D_143.h,
                child: Image.asset(
                  ImageResource.Image_Logo,
                  fit: BoxFit.cover,
      
                ),
              ),
            ),
            Positioned(
              top: DimensionsResources.D_421.sp,
              left: DimensionsResources.D_86.sp,
              right:DimensionsResources.D_86.sp,
              child: Container(
                width: DimensionsResources.D_203.w,
                height: DimensionsResources.D_60.h,
                child: Text(
                  StringResources.STR_WATCH_MOVIES,
                  style: TextStyle(
                    fontSize: DimensionsResources.FONT_SIZE_MEDIUM.r,
                    color: ColorsResource.White_Color,
                    fontFamily: AppFontFamily.FontFamily_Poppins,
                    fontWeight: FontWeight.w600,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
            Positioned(
              top: DimensionsResources.D_580.sp,
              left: DimensionsResources.D_16.sp,
              right: DimensionsResources.D_16.sp,
              child: AppButton(
                maximumBtnWith: DimensionsResources.D_343,
                minimumBtnWidth: DimensionsResources.D_343,
                maxBtnHeight: DimensionsResources.D_50,
                minBtnHeight: DimensionsResources.D_50,
                onClick: () {
                  Navigator.push(context,
                      MaterialPageRoute(builder: (_)=>LoginScreen()));
                },
                color: ColorsResource.Secondary_Color,
                text: StringResources.STR_LOG_IN,
                textColor: ColorsResource.Primary_Color,

              ),
            ),
            Positioned(
              top: DimensionsResources.D_645.sp,
              left: DimensionsResources.D_16.sp,
              right: DimensionsResources.D_16.sp,
              child: AppButton(
                maximumBtnWith: DimensionsResources.D_343,
                minimumBtnWidth: DimensionsResources.D_343,
                maxBtnHeight: DimensionsResources.D_50,
                minBtnHeight: DimensionsResources.D_50,
                onClick: () {
                  Navigator.push(context,
                      MaterialPageRoute(builder: (_)=>SignupScreen()));
                },
                text: StringResources.STR_SIGN_UP,
                textColor: ColorsResource.White_Color,
              ),
            ),
            Positioned(
                bottom: DimensionsResources.D_15.sp,
                left: DimensionsResources.D_0,
                right: DimensionsResources.D_0,
                child: Center(
                  child: Text(
                    StringResources.STR_CONTINUE_AS_GUEST,
                    style: TextStyle(
                      fontFamily: AppFontFamily.FontFamily_Poppins,
                      fontSize: DimensionsResources.FONT_SIZE_SMALL,
                      color: ColorsResource.White_Color,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                )
            )
          ],
        ),
      
      );
  }
}
