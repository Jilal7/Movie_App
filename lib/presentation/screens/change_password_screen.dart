import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:task11/helper/constant/colors_resource.dart';
import 'package:task11/helper/constant/dimensions_resource.dart';
import 'package:task11/helper/constant/icons_resource.dart';
import 'package:task11/helper/constant/images_resource.dart';
import 'package:task11/helper/constant/strings_resource.dart';


import '../../helper/theme/fonts_family.dart';
import '../widgets/my_app_button.dart';

class ChangePasswordScreen extends StatelessWidget {
  const ChangePasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorsResource.Primary_Color,
      body: Stack(
        children: [
          Padding(
      padding: EdgeInsets.only(
      top: DimensionsResources.D_56.sp,
          left:DimensionsResources.D_15.sp
      ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: DimensionsResources.D_79.w,
                  height: DimensionsResources.D_74.h,
                  child: Image.asset(
                    ImageResource.Image_Logo,
                    fit: BoxFit.cover,
                  ),
                ),
                Center(
                  child: Text(
                    StringResources.STR_TITLE_PASSWORD_CHANGED,
                    style: TextStyle(
                      fontFamily: AppFontFamily.FontFamily_Poppins,
                      fontSize: DimensionsResources.FONT_SIZE_2X_EXTRA_MEDIUM,
                      color: ColorsResource.White_Color,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                SizedBox(height: DimensionsResources.D_20.h),
                Container(
                  width: DimensionsResources.D_343.w,
                  height: DimensionsResources.D_90.h,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        StringResources.STR_PASSWORD_DESCRIPTION,
                        style: TextStyle(
                          fontFamily: AppFontFamily.FontFamily_Poppins,
                          fontSize: DimensionsResources.FONT_SIZE_MEDIUM,
                          color: ColorsResource.White_Color,
                          fontWeight: FontWeight.w600,
                        ),
                      ),

                    ],
                  ),
                ),
                Center(
                  child: Container(
                    width: DimensionsResources.D_120.w,
                    height: DimensionsResources.D_120.h,
                    child: Padding(
                      padding:  EdgeInsets.all(DimensionsResources.D_10.sp),
                      child: Image.asset(
                        ImageResource.Image_Change,
                        height: DimensionsResources.D_100.h,
                        width: DimensionsResources.D_95.w,
                      ),
                    ),

                  ),
                ),
                SizedBox(height: DimensionsResources.D_40.h),
                AppButton(
                  maximumBtnWith: DimensionsResources.D_343.w,
                  minimumBtnWidth: DimensionsResources.D_343.w,
                  maxBtnHeight: DimensionsResources.D_50.h,
                  minBtnHeight: DimensionsResources.D_50.h,
                  onClick: () {},
                  color: ColorsResource.Secondary_Color,
                  text: StringResources.STR_BACK_LOGIN,
                  textColor: ColorsResource.Primary_Color,
                ),
              ],
            ),
          ),
        ],
      ),
    );;
  }
}
