import 'package:flutter/cupertino.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:task11/helper/constant/colors_resource.dart';
import 'package:task11/helper/constant/dimensions_resource.dart';
import 'package:task11/helper/constant/icons_resource.dart';
import 'package:task11/helper/constant/images_resource.dart';
import 'package:task11/helper/constant/strings_resource.dart';
import 'package:task11/presentation/router/routes.dart';
import 'package:task11/presentation/screens/otp_verification_screen.dart';
import 'package:task11/presentation/widgets/my_app_textfield.dart';

import '../../helper/theme/fonts_family.dart';
import '../widgets/my_app_button.dart';

class ForgetPasswordScreen extends StatefulWidget {
  const ForgetPasswordScreen({super.key});

  @override
  State<ForgetPasswordScreen> createState() => _ForgetPasswordScreenState();
}

class _ForgetPasswordScreenState extends State<ForgetPasswordScreen> {
  @override
  TextEditingController emailController=TextEditingController();

  @override
  void dispose(){
    emailController.dispose();
    super.dispose();
  }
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
                    StringResources.STR_TITLE_FORGET_PASSWORD,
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
                          color: ColorsResource.White_Color,
                          fontWeight: FontWeight.w600,
                        ),
                      ),

                    ],
                  ),
                ),
                SizedBox(height: DimensionsResources.D_20.h),
                AppTextField(
                  controller: emailController,
                  hintText: "ali@gmail.com",
                  prefixIconPath: IconResource.Icon_Email,
                ),
                SizedBox(height: DimensionsResources.D_15.h),
                AppButton(
                  maximumBtnWith: DimensionsResources.D_343.w,
                  minimumBtnWidth: DimensionsResources.D_343.w,
                  maxBtnHeight: DimensionsResources.D_50.h,
                  minBtnHeight: DimensionsResources.D_50.h,
                  onClick: () {
                    Navigator.push(context,
                        MaterialPageRoute(builder: (_)=>OtpVerificationScreen()));
                  },
                  color: ColorsResource.Secondary_Color,
                  text: StringResources.STR_SEND_CODE,
                  textColor: ColorsResource.Primary_Color,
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
                    color: ColorsResource.White_Color,
                    fontWeight: FontWeight.w500,
                  ),
                  children: [
                    TextSpan(
                      text: StringResources.STR_LOG_IN,
                      recognizer: TapGestureRecognizer()
                        ..onTap = () {
                          Navigator.pushNamed(context, AppRoutes.login);
                        },
                      style: TextStyle(
                        fontFamily: AppFontFamily.FontFamily_Poppins,
                        fontSize: DimensionsResources.FONT_SIZE_SMALL,
                        color: ColorsResource.Secondary_Color,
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
