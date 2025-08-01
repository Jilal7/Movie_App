import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:task11/helper/constant/colors_resource.dart';
import 'package:task11/helper/constant/dimensions_resource.dart';
import 'package:task11/helper/constant/icons_resource.dart';
import 'package:task11/helper/constant/images_resource.dart';
import 'package:task11/helper/constant/strings_resource.dart';
import 'package:task11/presentation/widgets/my_app_textfield.dart';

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
            padding: EdgeInsets.only(top: DimensionsResources.D_56,
              left: DimensionsResources.D_12.sp,
              right:DimensionsResources.D_12.sp,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: DimensionsResources.D_79,
                  height: DimensionsResources.D_74,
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
                SizedBox(height: DimensionsResources.D_30.h),
                Container(
                  width: DimensionsResources.D_343,
                  height: DimensionsResources.D_90,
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
                      // Text(
                      //   StringResources.STR_EMIAL_LINKED,
                      //   style: TextStyle(
                      //     fontFamily: AppFontFamily.FontFamily_Poppins,
                      //     fontSize: DimensionsResources.FONT_SIZE_MEDIUM,
                      //     color: ColorsResource.White_Color,
                      //     fontWeight: FontWeight.w600,
                      //   ),
                      // ),
                    ],
                  ),
                ),
                SizedBox(height: DimensionsResources.D_20.h),
                Center(
                  child: Container(
                    width: DimensionsResources.D_120.w,
                    height: DimensionsResources.D_120.h,
                    child: Image.asset(
                      ImageResource.Image_Change,
                      fit: BoxFit.cover,
                    ),

                  ),
                ),
                SizedBox(height: DimensionsResources.D_15.h),
                AppButton(
                  maximumBtnWith: DimensionsResources.D_343,
                  minimumBtnWidth: DimensionsResources.D_343,
                  maxBtnHeight: DimensionsResources.D_50,
                  minBtnHeight: DimensionsResources.D_50,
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
