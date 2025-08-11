import 'package:flutter/cupertino.dart';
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
import 'package:task11/presentation/router/routes.dart';
import 'package:task11/presentation/screens/authScreen/otp_verification_screen.dart';
import 'package:task11/presentation/widgets/custom_textfield.dart';
import '../../../businessLogic/bloc/authbloc/auth_bloc.dart';
import '../../../helper/util/validator_utils.dart';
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

  void _onSendCodePressed() async {
    if (_formKey.currentState!.validate()) {
      context.read<AuthBloc>().add(
        ForgotPasswordRequested(emailController.text.trim()),
      );
    }
  }

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorsResource.PRIMARY_COLOR,
      body: BlocListener<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state is AuthLoading) {
            // Show loading indicator
          } else if (state is ForgotPasswordSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text("Password reset email sent!")),
            );
          } else if (state is AuthError) {
            context.showErrorSnackBar(state.error);
          }
        },
        child: Stack(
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
                      StringResources.STR_TITLE_FORGET_PASSWORD,
                      style: TextStyle(
                        fontSize: DimensionsResources.FONT_SIZE_2X_EXTRA_MEDIUM,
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
                          StringResources.STR_FORGET_PASSWORD_DESCRIPTION,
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
                  Form(
                    key: _formKey,
                    child: CustomTextField(
                      controller: emailController,
                      hintText: StringResources.STR_HINT_TEXT_Email,
                      prefixIconPath: ImageResource.ICON_EMAIL,
                      validator: Validator.validateEmail,
                    ),
                  ),
                  SizedBox(height: DimensionsResources.D_20.h),
                  CustomButton(
                    onClick: () {
                      _onSendCodePressed();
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
      ),
    );
  }
}
