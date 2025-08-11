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
import 'package:task11/presentation/screens/authScreen/otp_verification_screen.dart';
import 'package:task11/presentation/widgets/custom_textfield.dart';

import '../../../helper/constant/app_fonts_resource.dart';
import '../../widgets/custom_button.dart';

class ForgetPasswordScreen extends StatefulWidget {
  const ForgetPasswordScreen({super.key});

  @override
  State<ForgetPasswordScreen> createState() => _ForgetPasswordScreenState();
}

class _ForgetPasswordScreenState extends State<ForgetPasswordScreen> {
  @override
  TextEditingController emailController = TextEditingController();

  @override
  void dispose() {
    emailController.dispose();
    super.dispose();
  }

  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorsResource.PRIMARY_COLOR,
      body: Stack(
        children: [
          Padding(
            padding: EdgeInsets.only(
              top: DimensionsResources.D_56.sp,
              left: DimensionsResources.D_16.sp,
              right: DimensionsResources.D_16.sp,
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
                    StringResources.STR_TITLE_FORGET_PASSWORD,
                    style: TextStyle(
                      fontFamily: AppFontFamily.FontFamily_Poppins,
                      fontSize: DimensionsResources.FONT_SIZE_2X_EXTRA_MEDIUM,
                      color: ColorsResource.WHITE_COLOR,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                SizedBox(height: DimensionsResources.D_40.h),
                Container(
                  width: DimensionsResources.D_343.w,
                  height: DimensionsResources.D_60.h,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        StringResources.STR_FORGET_PASSWORD_DESCRIPTION,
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
                SizedBox(height: DimensionsResources.D_40.h),
                CustomTextField(
                  controller: emailController,
                  hintText: "ali@gmail.com",
                  prefixIconPath: ImageResource.ICON_EMAIL,
                ),
                SizedBox(height: DimensionsResources.D_20.h),
                CustomButton(
                  maximumBtnWith: DimensionsResources.D_343.w,
                  minimumBtnWidth: DimensionsResources.D_343.w,
                  maxBtnHeight: DimensionsResources.D_50.h,
                  minBtnHeight: DimensionsResources.D_50.h,
                  onClick: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => OtpVerificationScreen(),
                      ),
                    );
                  },
                  color: ColorsResource.SECONDARY_COLOR,
                  text: StringResources.STR_SEND_CODE,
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
                  text: StringResources.STR_REMMEBER_PASWORD,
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
                              context.go(Routes.login);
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
}
