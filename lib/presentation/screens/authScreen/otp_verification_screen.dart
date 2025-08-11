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
import '../../widgets/custom_button.dart';

class OtpVerificationScreen extends StatefulWidget {
  const OtpVerificationScreen({super.key});

  @override
  State<OtpVerificationScreen> createState() => _OtpVerificationScreenState();
}

class _OtpVerificationScreenState extends State<OtpVerificationScreen> {
  final TextEditingController otp1 = TextEditingController();

  final TextEditingController otp2 = TextEditingController();

  final TextEditingController otp3 = TextEditingController();

  final TextEditingController otp4 = TextEditingController();

  final FocusNode firstNode = FocusNode();

  final FocusNode secondNode = FocusNode();

  final FocusNode thirdNode = FocusNode();

  final FocusNode fourthNode = FocusNode();

  @override
  void dispose() {
    otp1.dispose();
    otp2.dispose();
    otp3.dispose();
    otp4.dispose();
    firstNode.dispose();
    secondNode.dispose();
    thirdNode.dispose();
    fourthNode.dispose();
    super.dispose();
  }

  @override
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
                    StringResources.STR_TITLE_OTP_VERIFICATION,
                    style: TextStyle(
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
                        StringResources.STR_OTP_VERIFICATION_DESCRIBTION,
                        style: TextStyle(
                          fontSize: DimensionsResources.FONT_SIZE_MEDIUM,
                          color: ColorsResource.WHITE_COLOR,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: DimensionsResources.D_40.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    otpBox(otp1, firstNode, secondNode),
                    otpBox(otp2, secondNode, thirdNode),
                    otpBox(otp3, thirdNode, fourthNode),
                    otpBox(otp4, fourthNode, null),
                  ],
                ),
                SizedBox(height: DimensionsResources.D_20.h),
                CustomButton(
                  maximumBtnWith: DimensionsResources.D_343.w,
                  minimumBtnWidth: DimensionsResources.D_343.w,
                  maxBtnHeight: DimensionsResources.D_50.h,
                  minBtnHeight: DimensionsResources.D_50.h,
                  onClick: () {
                    context.go(Routes.newPassword);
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

  Widget otpBox(
    TextEditingController controller,
    FocusNode currentNode,
    FocusNode? nextNode,
  ) {
    return Container(
      width: DimensionsResources.D_68.w,
      height: DimensionsResources.D_58.h,
      decoration: BoxDecoration(
        color: ColorsResource.DARK_GREY,
        borderRadius: BorderRadius.circular(DimensionsResources.D_8.r),
      ),
      child: Center(
        child: TextField(
          controller: controller,
          focusNode: currentNode,
          autofocus: currentNode == firstNode,
          keyboardType: TextInputType.number,
          textAlign: TextAlign.center,
          maxLength: 1,
          style: TextStyle(
            fontSize: DimensionsResources.FONT_SIZE_LARGE,
            color: ColorsResource.WHITE_COLOR,
            fontWeight: FontWeight.w700,
          ),
          decoration: const InputDecoration(
            counterText: '',
            border: InputBorder.none,
          ),
          onChanged: (value) {
            if (value.isNotEmpty && nextNode != null) {
              FocusScope.of(context).requestFocus(nextNode); // next box me jao
            } else if (value.isEmpty) {
              FocusScope.of(context).previousFocus(); // backspace pe pichle box
            }
          },
        ),
      ),
    );
  }
}
