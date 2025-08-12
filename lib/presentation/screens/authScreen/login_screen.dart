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
import 'package:task11/helper/util/validator_utils.dart';
import 'package:task11/presentation/router/route_constants.dart';
import 'package:task11/presentation/widgets/custom_textfield.dart';

import '../../../businessLogic/bloc/authbloc/auth_bloc.dart';
import '../../widgets/custom_button.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  void _onLoginUpPressed() async {
    if (_formKey.currentState!.validate()) {
      context.read<AuthBloc>().add(
        SignInRequest(_emailController.text, _passwordController.text),
      );
    }
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorsResource.PRIMARY_COLOR,
      body: BlocConsumer<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state is Authenticated) {
            context.showSuccessSnackBar(StringResources.STR_LOGIN_SUCCESS);
            context.push(HOME_SCREEN_ROUTE);
          } else if (state is AuthError) {
            context.showErrorSnackBar(state.error);
          }
        },
        builder: (context, state) {
          bool isPasswordVisible = false;
          if (state is PasswordVisibilityChanged) {
            isPasswordVisible = !state.isPasswordVisible;
          }
          return Stack(
            children: <Widget>[
              Padding(
                padding: EdgeInsets.only(
                  top: DimensionsResources.D_56.sp,
                  left: DimensionsResources.D_16.sp,
                  right: DimensionsResources.D_16.sp,
                ),
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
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
                          StringResources.STR_LOGIN,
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
                      SizedBox(height: DimensionsResources.D_20.sp),
                      SizedBox(
                        width: DimensionsResources.D_343.w,
                        height: DimensionsResources.D_60.h,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              StringResources.STR_LOGIN_DESCRIBTION,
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
                      SizedBox(height: DimensionsResources.D_36.h),
                      Form(
                        key: _formKey,
                        child: Column(
                          children: [
                            CustomTextField(
                              hintText: StringResources.STR_NAME,
                              controller: _emailController,
                              prefixIconPath: ImageResource.ICON_EMAIL,
                              validator: Validator.validateEmail,
                            ),
                            SizedBox(height: DimensionsResources.D_16.h),
                            CustomTextField(
                              hintText: StringResources.STR_PASSWORD,
                              controller: _passwordController,
                              prefixIconPath: ImageResource.ICON_LOCK,

                              isPassword: true,
                              validator: Validator.validatePassword,
                              obscureText: !isPasswordVisible,
                              toggleVisibility: () {
                                context.read<AuthBloc>().add(
                                  TogglePasswordVisibilityEvent(
                                    !(!isPasswordVisible),
                                  ),
                                );
                              },
                            ),
                          ],
                        ),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Row(
                            children: [
                              BlocBuilder<AuthBloc, AuthState>(
                                builder: (context, state) {
                                  bool isChecked = false;
                                  if (state is RememberMeChanged) {
                                    isChecked = state.isChecked;
                                  }
                                  return Checkbox(
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(
                                        DimensionsResources.D_6.r,
                                      ),
                                    ),
                                    value: isChecked,
                                    onChanged: (bool? newValue) {
                                      context.read<AuthBloc>().add(
                                        RememberMeEvent(newValue ?? false),
                                      );
                                    },
                                    side: BorderSide(
                                      color: ColorsResource.WHITE_COLOR,
                                    ),
                                    checkColor: ColorsResource.SECONDARY_COLOR,
                                    activeColor: ColorsResource.WHITE_COLOR,
                                    materialTapTargetSize:
                                        MaterialTapTargetSize.shrinkWrap,
                                    visualDensity: VisualDensity.compact,
                                  );
                                },
                              ),
                              SizedBox(width: DimensionsResources.D_6.w),
                              Text(
                                StringResources.STR_REMEMBER_ME,
                                style: TextStyle(
                                  fontSize:
                                      DimensionsResources
                                          .FONT_SIZE_1X_EXTRA_SMALL
                                          .sp,
                                  color: ColorsResource.WHITE_COLOR,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                            ],
                          ),
                          TextButton(
                            onPressed: () {
                              context.push(FORGET_PASSWORD_SCREEN_ROUTE);
                            },
                            style: TextButton.styleFrom(
                              padding: EdgeInsets.zero,
                              minimumSize: Size(
                                DimensionsResources.D_0,
                                DimensionsResources.D_0,
                              ),
                            ),
                            child: Text(
                              StringResources.STR_FORGET_PASSWORD,
                              style: TextStyle(
                                fontSize:
                                    DimensionsResources
                                        .FONT_SIZE_1X_EXTRA_SMALL
                                        .sp,
                                color: ColorsResource.SECONDARY_COLOR,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ],
                      ),

                      SizedBox(height: DimensionsResources.D_16.h),
                      CustomButton(
                        onClick: () {
                          _onLoginUpPressed();
                        },
                        text:
                            (state is AuthLoading)
                                ? StringResources.STR_WAITING
                                : StringResources.STR_LOG_IN,
                        isLoading: (state is AuthLoading),
                      ),
                      SizedBox(height: DimensionsResources.D_16.h),
                      Row(
                        children: [
                          Expanded(child: Divider(color: ColorsResource.GREY)),
                          Padding(
                            padding: EdgeInsets.symmetric(
                              horizontal: DimensionsResources.D_16.sp,
                            ),
                            child: Text(
                              StringResources.STR_OR,
                              style: TextStyle(
                                fontSize:
                                    DimensionsResources.FONT_SIZE_SMALL.sp,
                                color: ColorsResource.WHITE_COLOR,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ),
                          Expanded(child: Divider(color: ColorsResource.GREY)),
                        ],
                      ),
                      SizedBox(height: DimensionsResources.D_16.h),
                      CustomButton(
                        minimumBtnWidth: DimensionsResources.D_343.w,
                        minBtnHeight: DimensionsResources.D_40.h,
                        onClick: () {
                          BlocProvider.of<AuthBloc>(
                            context,
                          ).add(GoogleSignInRequested());
                        },
                        color: ColorsResource.WHITE_COLOR,
                        text: StringResources.STR_GOOGLE,
                        borderColor: ColorsResource.DARK_GREY,
                        fontSize: DimensionsResources.FONT_SIZE_SMALL.sp,
                        fontWeight: FontWeight.w400,
                        isIcon: ImageResource.ICON_GOOGLE,
                      ),
                      SizedBox(height: DimensionsResources.D_16.h),
                      CustomButton(
                        minimumBtnWidth: DimensionsResources.D_343.w,
                        minBtnHeight: DimensionsResources.D_40.h,
                        onClick: () {},
                        color: ColorsResource.WHITE_COLOR,
                        text: StringResources.STR_FACEBO0K,
                        borderColor: ColorsResource.DARK_GREY,
                        fontSize: DimensionsResources.FONT_SIZE_SMALL.sp,
                        fontWeight: FontWeight.w400,
                        isIcon: ImageResource.ICON_FACEBOOK,
                      ),
                      SizedBox(height: DimensionsResources.D_16.h),
                      CustomButton(
                        minimumBtnWidth: DimensionsResources.D_343.w,
                        minBtnHeight: DimensionsResources.D_40.h,
                        onClick: () {},
                        color: ColorsResource.WHITE_COLOR,
                        text: StringResources.STR_APPLE,
                        borderColor: ColorsResource.DARK_GREY,
                        fontSize: DimensionsResources.FONT_SIZE_SMALL.sp,
                        fontWeight: FontWeight.w400,
                        isIcon: ImageResource.ICON_APPLE,
                      ),
                      SizedBox(height: DimensionsResources.D_16.sp),
                      Center(
                        child: RichText(
                          text: TextSpan(
                            text: StringResources.STR_DONT_HAVE_ACCOUNT,
                            style: TextStyle(
                              fontSize: DimensionsResources.FONT_SIZE_SMALL.sp,
                              color: ColorsResource.WHITE_COLOR,
                              fontWeight: FontWeight.w500,
                            ),
                            children: [
                              TextSpan(
                                text: StringResources.STR_SIGN_UP,
                                style: TextStyle(
                                  fontSize:
                                      DimensionsResources.FONT_SIZE_SMALL.sp,
                                  color: ColorsResource.SECONDARY_COLOR,
                                  fontWeight: FontWeight.w500,
                                ),
                                recognizer:
                                    TapGestureRecognizer()
                                      ..onTap = () {
                                        context.push(SIGNUP_SCREEN_ROUTE);
                                      },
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
