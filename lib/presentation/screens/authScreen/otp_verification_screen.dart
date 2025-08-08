import 'package:flutter/cupertino.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:task11/helper/constant/colors_resource.dart';
import 'package:task11/helper/constant/dimensions_resource.dart';
import 'package:task11/helper/constant/images_resource.dart';
import 'package:task11/helper/constant/strings_resource.dart';
import 'package:task11/presentation/router/routes.dart';
import 'package:task11/presentation/screens/authScreen/new_password_screen.dart';

import '../../../helper/theme/fonts_family.dart';
import '../../widgets/custom_button.dart';

class OtpVerificationScreen extends StatelessWidget {
  const OtpVerificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorsResource.PRIMARY_COLOR,
      body: Stack(
        children: [
          Padding(
            padding: EdgeInsets.only(
              top: DimensionsResources.D_56.sp,
              left: DimensionsResources.D_15.sp,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: DimensionsResources.D_79.w,
                  height: DimensionsResources.D_74.h,
                  child: Image.asset(
                    ImageResource.IMAGE_LOGO,
                    fit: BoxFit.cover,
                  ),
                ),
                Center(
                  child: Text(
                    StringResources.STR_TITLE_OTP_VERIFICATION,
                    style: TextStyle(
                      fontFamily: AppFontFamily.FontFamily_Poppins,
                      fontSize: DimensionsResources.FONT_SIZE_2X_EXTRA_MEDIUM,
                      color: ColorsResource.WHITE_COLOR,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                SizedBox(height: DimensionsResources.D_30.h),
                Container(
                  width: DimensionsResources.D_343.w,
                  height: DimensionsResources.D_60.h,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        StringResources.STR_OTP_VERIFICATION_DESCRIBTION,
                        style: TextStyle(
                          fontFamily: AppFontFamily.FontFamily_Poppins,
                          fontSize: DimensionsResources.FONT_SIZE_MEDIUM,
                          color: ColorsResource.WHITE_COLOR,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: DimensionsResources.D_20.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _otpContainer("${DimensionsResources.INT_1}"),
                    _otpContainer("${DimensionsResources.INT_2}"),
                    _otpContainer("${DimensionsResources.INT_3}"),
                    _otpContainer("${DimensionsResources.INT_6}"),
                  ],
                ),
                SizedBox(height: DimensionsResources.D_15.h),
                CustomButton(
                  maximumBtnWith: DimensionsResources.D_343.w,
                  minimumBtnWidth: DimensionsResources.D_343.w,
                  maxBtnHeight: DimensionsResources.D_50.h,
                  minBtnHeight: DimensionsResources.D_50.h,
                  onClick: () {
                    context.go(AppRoutes.newPassword);
                  },
                  color: ColorsResource.SECONDARY_COLOR,
                  text: StringResources.STR_VERIFY,
                  textColor: ColorsResource.PRIMARY_COLOR,
                ),
              ],
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: EdgeInsets.only(bottom: DimensionsResources.D_20.sp),
              child: RichText(
                text: TextSpan(
                  text: StringResources.STR_NOT_RECIEVED_CODE,

                  style: TextStyle(
                    fontFamily: AppFontFamily.FontFamily_Poppins,
                    fontSize: DimensionsResources.FONT_SIZE_SMALL,
                    color: ColorsResource.WHITE_COLOR,
                    fontWeight: FontWeight.w500,
                  ),
                  children: [
                    TextSpan(
                      text: StringResources.STR_LOG_IN,
                      recognizer:
                          TapGestureRecognizer()
                            ..onTap = () {
                              context.go(AppRoutes.login);
                            },
                      style: TextStyle(
                        fontFamily: AppFontFamily.FontFamily_Poppins,
                        fontSize: DimensionsResources.FONT_SIZE_SMALL,
                        color: ColorsResource.SECONDARY_COLOR,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _otpContainer(String title) {
    return Container(
      width: DimensionsResources.D_68.w,
      height: DimensionsResources.D_58.h,
      decoration: BoxDecoration(
        color: ColorsResource.DARK_GREY,
        borderRadius: BorderRadius.circular(DimensionsResources.D_8.r),
      ),
      child: Center(
        child: Text(
          title,
          style: TextStyle(
            fontFamily: AppFontFamily.FontFamily_Poppins,
            fontSize: DimensionsResources.FONT_SIZE_LARGE,
            color: ColorsResource.WHITE_COLOR,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }
}
