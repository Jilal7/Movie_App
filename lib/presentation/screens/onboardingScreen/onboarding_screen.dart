import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:task11/helper/constant/colors_resource.dart';
import 'package:task11/helper/constant/dimensions_resource.dart';
import 'package:task11/helper/constant/images_resource.dart';
import 'package:task11/helper/constant/strings_resource.dart';
import 'package:task11/helper/theme/fonts_family.dart';
import 'package:task11/presentation/router/get_route.dart';
import 'package:task11/presentation/router/routes.dart';
import 'package:task11/presentation/screens/authScreen/login_screen.dart';
import 'package:task11/presentation/screens/authScreen/signup_screen.dart';
import 'package:task11/presentation/widgets/custom_button.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorsResource.PRIMARY_COLOR,
      body: Stack(
        fit: StackFit.expand,
        children: <Widget>[
          Image.asset(
            ImageResource.IMAGE_ONBOARDING_BACKGROUND,
            fit: BoxFit.cover,
          ),
          Positioned(
            top: DimensionsResources.D_238.sp,
            left: DimensionsResources.D_80.sp,
            right: DimensionsResources.D_80.sp,
            child: Container(
              width: DimensionsResources.D_209.w,
              height: DimensionsResources.D_143.h,
              child: Image.asset(ImageResource.IMAGE_LOGO, fit: BoxFit.cover),
            ),
          ),
          SizedBox(height: DimensionsResources.D_40.h),
          Positioned(
            top: DimensionsResources.D_421.sp,
            left: DimensionsResources.D_86.sp,
            right: DimensionsResources.D_86.sp,
            child: Container(
              width: DimensionsResources.D_203.w,
              height: DimensionsResources.D_60.h,
              child: Text(
                StringResources.STR_WATCH_MOVIES,
                style: TextStyle(
                  fontSize: DimensionsResources.FONT_SIZE_MEDIUM.r,
                  color: ColorsResource.WHITE_COLOR,
                  fontFamily: AppFontFamily.FontFamily_Poppins,
                  fontWeight: FontWeight.w600,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ),
          SizedBox(height: DimensionsResources.D_128),
          Positioned(
            top: DimensionsResources.D_580.sp,
            left: DimensionsResources.D_16.sp,
            right: DimensionsResources.D_16.sp,
            child: CustomButton(
              maximumBtnWith: DimensionsResources.D_343,
              minimumBtnWidth: DimensionsResources.D_343,
              maxBtnHeight: DimensionsResources.D_50,
              minBtnHeight: DimensionsResources.D_50,
              onClick: () {
                context.go(AppRoutes.login);
              },
              color: ColorsResource.SECONDARY_COLOR,
              text: StringResources.STR_LOG_IN,
              textColor: ColorsResource.PRIMARY_COLOR,
            ),
          ),
          SizedBox(height: DimensionsResources.D_16.h),
          Positioned(
            top: DimensionsResources.D_645.sp,
            left: DimensionsResources.D_16.sp,
            right: DimensionsResources.D_16.sp,
            child: CustomButton(
              maximumBtnWith: DimensionsResources.D_343,
              minimumBtnWidth: DimensionsResources.D_343,
              maxBtnHeight: DimensionsResources.D_50,
              minBtnHeight: DimensionsResources.D_50,
              onClick: () {
                context.go(AppRoutes.signup);
              },
              text: StringResources.STR_SIGN_UP,
              textColor: ColorsResource.WHITE_COLOR,
            ),
          ),
          SizedBox(height: DimensionsResources.D_16.h),
          Positioned(
            bottom: DimensionsResources.D_40.sp,
            left: DimensionsResources.D_0,
            right: DimensionsResources.D_0,
            child: Center(
              child: Text(
                StringResources.STR_CONTINUE_AS_GUEST,
                style: TextStyle(
                  fontFamily: AppFontFamily.FontFamily_Poppins,
                  fontSize: DimensionsResources.FONT_SIZE_SMALL,
                  color: ColorsResource.WHITE_COLOR,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
