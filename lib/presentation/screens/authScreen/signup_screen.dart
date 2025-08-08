import 'package:flutter/cupertino.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:task11/helper/extention/context_extention.dart';
import 'package:task11/helper/util/dialog_utils.dart';
import 'package:task11/helper/util/validator_utils.dart';
import 'package:task11/presentation/screens/home_screen.dart';

import '../../../businessLogic/bloc/authbloc/auth_bloc.dart';
import '../../../helper/constant/colors_resource.dart';
import '../../../helper/constant/dimensions_resource.dart';

import '../../../helper/constant/images_resource.dart';
import '../../../helper/constant/strings_resource.dart';
import '../../../helper/theme/fonts_family.dart';
import '../../router/routes.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_textfield.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  @override
  bool _obscurePassword = true;
  TextEditingController _emailController = TextEditingController();
  TextEditingController _passwordController = TextEditingController();
  TextEditingController _nameController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  void _onSignUpPressed(BuildContext context) {
    if (_formKey.currentState!.validate()) {
      context.read<AuthBloc>().add(
        SignUpRequest(
          _nameController.text.trim(),
          _emailController.text.trim(),
          _passwordController.text.trim(),
        ),
      );
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorsResource.PRIMARY_COLOR,
      body: BlocListener<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state is AuthLoading) {
            DialogUtils.showLoadingDialog(context);
          } else if (state is Authenticated) {
            Navigator.of(context).pop();
            Navigator.pushReplacementNamed(context, AppRoutes.home);
          } else if (state is AuthError) {
            Navigator.of(context).pop();
            context.showErrorSnackBar(state.error);
          }
        },
        child: Stack(
          children: <Widget>[
            Padding(
              padding: EdgeInsets.only(
                top: DimensionsResources.D_56.sp,
                left: DimensionsResources.D_15.sp,
              ),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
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
                        StringResources.STR_SIGN_UP,
                        style: TextStyle(
                          fontFamily: AppFontFamily.FontFamily_Poppins,
                          fontSize:
                              DimensionsResources.FONT_SIZE_2X_EXTRA_MEDIUM,
                          color: ColorsResource.WHITE_COLOR,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    SizedBox(height: DimensionsResources.D_8.sp),
                    Container(
                      width: DimensionsResources.D_343.w,
                      height: DimensionsResources.D_60.h,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            StringResources.STR_SIGNUP_DESCRIPTION,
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
                    SizedBox(height: DimensionsResources.D_8.h),
                    Form(
                      key: _formKey,
                      child: Column(
                        children: [
                          CustomTextfield(
                            hintText: StringResources.STR_NAME,
                            controller: _nameController,
                            prefixIconPath: ImageResource.ICON_USERNAME,
                            validator: Validator.validateName,
                          ),
                          SizedBox(height: DimensionsResources.D_8.h),
                          CustomTextfield(
                            hintText: StringResources.STR_EMAIL,
                            controller: _emailController,
                            prefixIconPath: ImageResource.ICON_EMAIL,
                            validator: Validator.validateEmail,
                          ),
                          SizedBox(height: DimensionsResources.D_8.sp),
                          CustomTextfield(
                            controller: _passwordController,
                            hintText: StringResources.STR_PASSWORD,
                            prefixIconPath: ImageResource.ICON_EYE,
                            isPassword: true,
                            obscureText: _obscurePassword,
                            validator: Validator.validatePassword,
                            toggleVisibility: () {
                              setState(() {
                                _obscurePassword = !_obscurePassword;
                              });
                            },
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: DimensionsResources.D_8.h),
                    CustomButton(
                      maximumBtnWith: DimensionsResources.D_343.w,
                      minimumBtnWidth: DimensionsResources.D_343.w,
                      maxBtnHeight: DimensionsResources.D_50.h,
                      minBtnHeight: DimensionsResources.D_50.h,
                      onClick: () {
                        if (_formKey.currentState!.validate()) {
                          _onSignUpPressed(context);
                        }
                      },
                      color: ColorsResource.SECONDARY_COLOR,
                      text: StringResources.STR_SIGN_UP,
                      textColor: ColorsResource.PRIMARY_COLOR,
                    ),
                    SizedBox(height: DimensionsResources.D_8.h),
                    Row(
                      children: [
                        Expanded(child: Divider(color: Colors.grey)),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 18.w),
                          child: Text(
                            StringResources.STR_OR,
                            style: TextStyle(
                              fontFamily: AppFontFamily.FontFamily_Poppins,
                              fontSize: DimensionsResources.FONT_SIZE_SMALL,
                              color: ColorsResource.SECONDARY_COLOR,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ),
                        Expanded(child: Divider(color: Colors.grey)),
                      ],
                    ),
                    SizedBox(height: DimensionsResources.D_8.h),
                    CustomButton(
                      maximumBtnWith: DimensionsResources.D_343.w,
                      minimumBtnWidth: DimensionsResources.D_343.w,
                      maxBtnHeight: DimensionsResources.D_40.h,
                      minBtnHeight: DimensionsResources.D_40.h,
                      onClick: () {
                        BlocProvider.of<AuthBloc>(
                          context,
                        ).add(GoogleSignInRequested());
                      },
                      color: ColorsResource.WHITE_COLOR,
                      text: StringResources.STR_GOOGLE,
                      textColor: ColorsResource.PRIMARY_COLOR,
                      borderColor: ColorsResource.DARK_GREY,
                      fontSize: DimensionsResources.FONT_SIZE_SMALL,
                      fontWeight: FontWeight.w400,
                      isIcon: ImageResource.ICON_GOOGLE,
                    ),
                    SizedBox(height: DimensionsResources.D_8.h),
                    CustomButton(
                      maximumBtnWith: DimensionsResources.D_343.w,
                      minimumBtnWidth: DimensionsResources.D_343.w,
                      maxBtnHeight: DimensionsResources.D_40.h,
                      minBtnHeight: DimensionsResources.D_40.h,
                      onClick: () {},
                      color: ColorsResource.WHITE_COLOR,
                      text: StringResources.STR_FACEBO0K,
                      textColor: ColorsResource.PRIMARY_COLOR,
                      borderColor: ColorsResource.DARK_GREY,
                      fontSize: DimensionsResources.FONT_SIZE_SMALL,
                      fontWeight: FontWeight.w400,
                      isIcon: ImageResource.ICON_FACEBOOK,
                    ),
                    SizedBox(height: DimensionsResources.D_8.h),
                    CustomButton(
                      maximumBtnWith: DimensionsResources.D_343.w,
                      minimumBtnWidth: DimensionsResources.D_343.w,
                      maxBtnHeight: DimensionsResources.D_40.h,
                      minBtnHeight: DimensionsResources.D_40.h,
                      onClick: () {},
                      color: ColorsResource.WHITE_COLOR,
                      text: StringResources.STR_APPLE,
                      textColor: ColorsResource.PRIMARY_COLOR,
                      borderColor: ColorsResource.DARK_GREY,
                      fontSize: DimensionsResources.FONT_SIZE_SMALL,
                      fontWeight: FontWeight.w400,
                      isIcon: ImageResource.ICON_APPLE,
                    ),
                    SizedBox(height: DimensionsResources.D_12.sp),
                    Center(
                      child: Padding(
                        padding: EdgeInsets.only(bottom: 16.h),
                        child: RichText(
                          text: TextSpan(
                            text: StringResources.STR_DONT_HAVE_ACCOUNT,
                            style: TextStyle(
                              fontFamily: AppFontFamily.FontFamily_Poppins,
                              fontSize: DimensionsResources.FONT_SIZE_SMALL,
                              color: ColorsResource.WHITE_COLOR,
                              fontWeight: FontWeight.w500,
                            ),
                            children: [
                              TextSpan(
                                text: StringResources.STR_LOG_IN,
                                style: TextStyle(
                                  fontFamily: AppFontFamily.FontFamily_Poppins,
                                  fontSize: DimensionsResources.FONT_SIZE_SMALL,
                                  color: ColorsResource.SECONDARY_COLOR,
                                  fontWeight: FontWeight.w500,
                                ),
                                recognizer:
                                    TapGestureRecognizer()
                                      ..onTap = () {
                                        context.go(AppRoutes.login);
                                      },
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
