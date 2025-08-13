import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:task11/helper/constant/colors_resource.dart';
import 'package:task11/helper/constant/dimensions_resource.dart';
import 'package:task11/helper/constant/images_resource.dart';
import 'package:task11/helper/constant/strings_resource.dart';
import 'package:task11/helper/extention/context_extention.dart';
import 'package:task11/presentation/router/route_constants.dart';
import '../../../businessLogic/bloc/authbloc/auth_bloc.dart';
import '../../widgets/custom_button.dart';

class OtpVerificationScreen extends StatefulWidget {
  const OtpVerificationScreen({super.key});

  @override
  State<OtpVerificationScreen> createState() => _OtpVerificationScreenState();
}

class _OtpVerificationScreenState extends State<OtpVerificationScreen> {
  final TextEditingController otpDigit1Controller = TextEditingController();
  final TextEditingController otpDigit2Controller = TextEditingController();
  final TextEditingController otpDigit3Controller = TextEditingController();
  final TextEditingController otpDigit4Controller = TextEditingController();

  final FocusNode otpDigit1FocusNode = FocusNode();
  final FocusNode otpDigit2FocusNode = FocusNode();
  final FocusNode otpDigit3FocusNode = FocusNode();
  final FocusNode otpDigit4FocusNode = FocusNode();

  @override
  void dispose() {
    otpDigit1Controller.dispose();
    otpDigit2Controller.dispose();
    otpDigit3Controller.dispose();
    otpDigit4Controller.dispose();
    otpDigit1FocusNode.dispose();
    otpDigit2FocusNode.dispose();
    otpDigit3FocusNode.dispose();
    otpDigit4FocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorsResource.PRIMARY_COLOR,
      body: BlocConsumer<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state is AuthLoading) {
          } else if (state is OtpVerifySuccess) {
            context.push(NEW_PASSWORD_SCREEN_ROUTE);
          } else if (state is AuthError) {
            context.showErrorSnackBar(state.error);
          }
        },
        builder: (context, state) {
          return Stack(
            children: [
              Padding(
                padding: EdgeInsets.only(
                  top: DimensionsResources.D_56.sp,
                  left: DimensionsResources.D_16.sp,
                  right: DimensionsResources.D_16.sp,
                ),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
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
                            fontSize:
                                DimensionsResources
                                    .FONT_SIZE_2X_EXTRA_MEDIUM
                                    .sp,
                            color: ColorsResource.WHITE_COLOR,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      SizedBox(height: DimensionsResources.D_40.h),
                      SizedBox(
                        width: DimensionsResources.D_343.w,
                        height: DimensionsResources.D_60.h,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              StringResources.STR_OTP_VERIFICATION_DESCRIBTION,
                              style: TextStyle(
                                fontSize:
                                    DimensionsResources.FONT_SIZE_MEDIUM.sp,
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
                          otpBox(
                            otpDigit1Controller,
                            otpDigit1FocusNode,
                            otpDigit2FocusNode,
                          ),
                          otpBox(
                            otpDigit2Controller,
                            otpDigit2FocusNode,
                            otpDigit3FocusNode,
                          ),
                          otpBox(
                            otpDigit3Controller,
                            otpDigit3FocusNode,
                            otpDigit4FocusNode,
                          ),
                          otpBox(otpDigit4Controller, otpDigit4FocusNode, null),
                        ],
                      ),
                      SizedBox(height: DimensionsResources.D_20.h),
                      CustomButton(
                        onClick: () {
                          String otp =
                              otpDigit1Controller.text +
                              otpDigit2Controller.text +
                              otpDigit3Controller.text +
                              otpDigit4Controller.text;
                          if (otp.length == DimensionsResources.INT_4) {
                            context.read<AuthBloc>().add(OtpVerifyRequest(otp));
                          } else {
                            context.showErrorSnackBar(
                              StringResources.STR_ENTER_ALL_DIGIT,
                            );
                          }
                        },
                        text: StringResources.STR_VERIFY,
                      ),
                      SizedBox(height: DimensionsResources.D_297.h),
                      Center(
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
                                        context.push(LOGIN_SCREEN_ROUTE);
                                      },
                                style: TextStyle(
                                  fontSize:
                                      DimensionsResources.FONT_SIZE_SMALL.sp,
                                  color: ColorsResource.SECONDARY_COLOR,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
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
          autofocus: currentNode == otpDigit1FocusNode,
          keyboardType: TextInputType.number,
          textAlign: TextAlign.center,
          maxLength: DimensionsResources.INT_1,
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
              FocusScope.of(context).requestFocus(nextNode);
            } else if (value.isEmpty) {
              FocusScope.of(context).previousFocus();
            }
          },
        ),
      ),
    );
  }
}
