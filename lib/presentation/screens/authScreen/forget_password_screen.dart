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
  final TextEditingController _emailController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  void _onSendCodePressed() async {
    if (_formKey.currentState!.validate()) {
      context.read<AuthBloc>().add(
        ForgotPasswordRequested(_emailController.text.trim()),
      );
    }
  }

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorsResource.PRIMARY_COLOR,
      body: BlocConsumer<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state is AuthLoading) {
          } else if (state is ForgotPasswordSuccess) {
            context.showSuccessSnackBar(StringResources.STR_OTP_SENT);
            context.push(OTP_VERIFICATION_SCREEN_ROUTE);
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
                          StringResources.STR_TITLE_FORGET_PASSWORD,
                          style: TextStyle(
                            fontSize:
                                DimensionsResources.FONT_SIZE_2X_EXTRA_MEDIUM,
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
                          controller: _emailController,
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
                        text:
                            (state is AuthLoading)
                                ? StringResources.STR_WAITING
                                : StringResources.STR_SEND_CODE,
                        isLoading: (state is AuthLoading),
                      ),
                      SizedBox(height: DimensionsResources.D_297.h),
                      Center(
                        child: RichText(
                          text: TextSpan(
                            text: StringResources.STR_REMMEBER_PASWORD,
                            style: TextStyle(
                              fontSize: DimensionsResources.FONT_SIZE_SMALL.sp,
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
                                  fontSize: DimensionsResources.FONT_SIZE_SMALL,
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
}
