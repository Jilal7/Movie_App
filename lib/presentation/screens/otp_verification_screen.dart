import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:task11/helper/constant/colors_resource.dart';
import 'package:task11/helper/constant/dimensions_resource.dart';
import 'package:task11/helper/constant/icons_resource.dart';
import 'package:task11/helper/constant/images_resource.dart';
import 'package:task11/helper/constant/strings_resource.dart';
import 'package:task11/presentation/screens/new_password_screen.dart';
import 'package:task11/presentation/widgets/my_app_textfield.dart';

import '../../helper/theme/fonts_family.dart';
import '../widgets/my_app_button.dart';
class OtpVerificationScreen extends StatelessWidget {
  const OtpVerificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorsResource.Primary_Color,
    body:Stack(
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
                  StringResources.STR_TITLE_OTP_VERIFICATION,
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
                height: DimensionsResources.D_60,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      StringResources.  STR_ENTER_VERIFICATION_CODE,
                      style: TextStyle(
                        fontFamily: AppFontFamily.FontFamily_Poppins,
                        fontSize: DimensionsResources.FONT_SIZE_MEDIUM,
                        color: ColorsResource.White_Color,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      StringResources.STR_SENT_YOUR_EMAIL,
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
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _otpContainer("${DimensionsResources.INT_1}"),
                  _otpContainer("${DimensionsResources.INT_2}"),
                  _otpContainer("${DimensionsResources.INT_3}"),
                  _otpContainer("${DimensionsResources.INT_6}")

                ],
              ),
              SizedBox(height: DimensionsResources.D_15.h),
              AppButton(
                maximumBtnWith: DimensionsResources.D_343,
                minimumBtnWidth: DimensionsResources.D_343,
                maxBtnHeight: DimensionsResources.D_50,
                minBtnHeight: DimensionsResources.D_50,
                onClick: () {
                  Navigator.push(context,
                      MaterialPageRoute(builder: (_)=>NewPasswordScreen()));
                },
                color: ColorsResource.Secondary_Color,
                text: StringResources.STR_VERIFY,
                textColor: ColorsResource.Primary_Color,
              ),
            ],
          ),
        ),
        Align(
          alignment: Alignment.bottomCenter,
          child: Padding(
            padding: EdgeInsets.only(bottom: DimensionsResources.D_20),
            child: RichText(
              text: TextSpan(
                text: StringResources.STR_NOT_RECIEVED_CODE,
                style: TextStyle(
                  fontFamily: AppFontFamily.FontFamily_Poppins,
                  fontSize: DimensionsResources.FONT_SIZE_SMALL,
                  color: ColorsResource.White_Color,
                  fontWeight: FontWeight.w500,
                ),
                children: [
                  TextSpan(
                    text: StringResources.STR_LOG_IN,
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
  Widget _otpContainer(String title){
    return Container(
      width: DimensionsResources.D_68.w,
      height: DimensionsResources.D_58,
      decoration: BoxDecoration(
        color: ColorsResource.Dark_Grey,
        borderRadius: BorderRadius.circular(DimensionsResources.D_8.r),
      ),
      child: Center(
        child: Text(title,
            style:TextStyle(
              fontFamily: AppFontFamily.FontFamily_Poppins,
              fontSize: DimensionsResources.FONT_SIZE_LARGE,
              color: ColorsResource.White_Color,
              fontWeight: FontWeight.w700,
            )

        ),

      ),
    );
  }
}
