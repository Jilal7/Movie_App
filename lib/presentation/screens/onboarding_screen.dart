import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:task11/helper/constant/colors_resource.dart';
import 'package:task11/helper/constant/dimensions_resource.dart';
import 'package:task11/helper/constant/images_resource.dart';
import 'package:task11/helper/constant/strings_resource.dart';
import 'package:task11/helper/theme/fonts_family.dart';
import 'package:task11/presentation/widgets/my_app_button.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
        Image.asset(
          ImageResource.Image_Onbording_Background,
          fit: BoxFit.cover,
        ),
          Center(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: DimensionsResources.D_209.w,
                  height: DimensionsResources.D_143.h,
                  child: Image.asset(
                    ImageResource.Image_Logo,
                    fit: BoxFit.cover,
                  ),
                ),
                SizedBox(height: DimensionsResources.D_25.h),
                Container(
                    width: DimensionsResources.D_203.w,
                    height: DimensionsResources.D_60.h,
                    child:Text(StringResources.STR_WATCH_MOVIES,
                      style: TextStyle(
                        fontSize: DimensionsResources.FONT_SIZE_2X_EXTRA_MEDIUM.r,
                        color: ColorsResource.White_Color,
                        fontFamily: AppFontFamily.FontFamily_Poppins,
                        fontWeight: FontWeight.w600,
                      ),
                      textAlign: TextAlign.center,

                    )
                ),
                SizedBox(height: DimensionsResources.D_25.h),
                AppButton(
                    minimumBtnWidth: DimensionsResources.D_343,
                    minBtnHeight: DimensionsResources.D_50,
                    onClick: (){

                    },
                  color: ColorsResource.Secondary_Color,
                  text: StringResources.STR_LOG_IN,
                ),
                SizedBox(height: DimensionsResources.D_25.h),
                AppButton(
                  minimumBtnWidth: DimensionsResources.D_343,
                  minBtnHeight: DimensionsResources.D_50,
                  onClick: (){

                  },
                  text: StringResources.STR_SIGN_UP,
                )
              ],
            )
          ),



        ],
      ),
    );
  }
}
