import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:task11/helper/constant/colors_resource.dart';
import 'package:task11/helper/constant/dimensions_resource.dart';
import 'package:task11/helper/constant/images_resource.dart';
import 'package:task11/helper/constant/strings_resource.dart';
import 'package:task11/presentation/router/routes.dart';
import 'package:task11/presentation/widgets/custom_button.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorsResource.PRIMARY_COLOR,
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(
            ImageResource.IMAGE_ONBOARDING_BACKGROUND,
            fit: BoxFit.cover,
          ),

          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: DimensionsResources.D_16.w,
            ),
            child: Column(
              children: [
                SizedBox(height: DimensionsResources.D_238.h),

                SizedBox(
                  width: DimensionsResources.D_209.w,
                  height: DimensionsResources.D_143.h,
                  child: Image.asset(
                    ImageResource.IMAGE_LOGO,
                    fit: BoxFit.cover,
                  ),
                ),

                SizedBox(height: DimensionsResources.D_40.h),

                SizedBox(
                  width: DimensionsResources.D_203.w,
                  child: Text(
                    StringResources.STR_WATCH_MOVIES,
                    style: TextStyle(
                      fontSize: DimensionsResources.FONT_SIZE_MEDIUM.r,
                      color: ColorsResource.WHITE_COLOR,
                      fontWeight: FontWeight.w600,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),

                Spacer(),

                CustomButton(
                  onClick: () {
                    context.go(Routes.login);
                  },
                  color: ColorsResource.SECONDARY_COLOR,
                  text: StringResources.STR_LOG_IN,
                  textColor: ColorsResource.PRIMARY_COLOR,
                ),

                SizedBox(height: DimensionsResources.D_16.h),

                CustomButton(
                  onClick: () {
                    context.go(Routes.signup);
                  },
                  text: StringResources.STR_SIGN_UP,
                  textColor: ColorsResource.WHITE_COLOR,
                ),

                SizedBox(height: DimensionsResources.D_16.h),
                Text(
                  StringResources.STR_CONTINUE_AS_GUEST,
                  style: TextStyle(
                    fontSize: DimensionsResources.FONT_SIZE_SMALL,
                    color: ColorsResource.WHITE_COLOR,
                    fontWeight: FontWeight.w500,
                  ),
                ),

                SizedBox(height: DimensionsResources.D_50.h),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
