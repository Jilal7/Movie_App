import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../helper/constant/colors_resource.dart';
import '../../helper/constant/dimensions_resource.dart';
import '../../helper/constant/icons_resource.dart';
import '../../helper/constant/images_resource.dart';
import '../../helper/constant/strings_resource.dart';
import '../../helper/theme/fonts_family.dart';
import '../widgets/my_app_button.dart';
import '../widgets/my_app_textfield.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  @override
  bool _obscurePassword = true;
  TextEditingController emailController=TextEditingController();
  TextEditingController passwordController=TextEditingController();
  TextEditingController nameController=TextEditingController();

  @override
  void dispose(){
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
  }

  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:ColorsResource.Primary_Color,
      body: Stack(
        children: <Widget>[
          Padding(padding: EdgeInsets.only(
            top: DimensionsResources.D_56,
          ),
            child:SingleChildScrollView(
              scrollDirection: Axis.vertical,
              child: Padding(
                padding: EdgeInsets.all(DimensionsResources.D_12.sp),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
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
                        StringResources.STR_SIGN_UP,
                        style: TextStyle(
                          fontFamily: AppFontFamily.FontFamily_Poppins,
                          fontSize: DimensionsResources.FONT_SIZE_2X_EXTRA_MEDIUM,
                          color: ColorsResource.White_Color,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    SizedBox(height: DimensionsResources.D_8.sp),
                    Container(
                      width: DimensionsResources.D_343,
                      height: DimensionsResources.D_60,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(StringResources.STR_SIGNUP_START,
                            style: TextStyle(
                              fontFamily: AppFontFamily.FontFamily_Poppins,
                              fontSize: DimensionsResources.FONT_SIZE_MEDIUM,
                              color: ColorsResource.White_Color,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Text(StringResources.STR_STARTED,
                            style: TextStyle(
                              fontFamily: AppFontFamily.FontFamily_Poppins,
                              fontSize: DimensionsResources.FONT_SIZE_MEDIUM,
                              color: ColorsResource.White_Color,
                              fontWeight: FontWeight.w600,
                            ),
                          )
                        ],
                      ),
                    ),
                    SizedBox(height: DimensionsResources.D_8.h,),
                    AppTextField(
                      hintText: "ali",
                      controller: nameController,
                      prefixIconPath: IconResource.Icon_Username,
                    ),
                    SizedBox(height: DimensionsResources.D_8.h,),
                    AppTextField(
                      hintText: "ali@gmail.com",
                      controller: emailController,
                      prefixIconPath: IconResource.Icon_Email,
                    ),
                    SizedBox(height: DimensionsResources.D_8.sp),
                    AppTextField(
                      controller: passwordController,
                      hintText: "1234",
                      prefixIconPath: IconResource.Icon_Lock,
                      isPassword: true,
                      obscureText: _obscurePassword,
                      toggleVisibility: () {
                        setState(() {
                          _obscurePassword = !_obscurePassword;
                        });
                      },
                    ),
                    SizedBox(height: DimensionsResources.D_8.h),
                    AppButton(
                      maximumBtnWith: DimensionsResources.D_343,
                      minimumBtnWidth: DimensionsResources.D_343,
                      maxBtnHeight: DimensionsResources.D_50,
                      minBtnHeight: DimensionsResources.D_50,
                      onClick: () {},
                      color: ColorsResource.Secondary_Color,
                      text: StringResources.STR_SIGN_UP,
                      textColor: ColorsResource.Primary_Color,
                    ),
                    SizedBox(height: DimensionsResources.D_8.h),
                    Row(
                      children: [
                        Expanded(
                          child: Divider(color: Colors.grey),
                        ),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 18.w),
                          child: Text(
                            StringResources.STR_OR,
                            style: TextStyle(
                              fontFamily: AppFontFamily.FontFamily_Poppins,
                              fontSize: DimensionsResources.FONT_SIZE_SMALL,
                              color: ColorsResource.Secondary_Color,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ),
                        Expanded(
                          child: Divider(color: Colors.grey),
                        ),
                      ],
                    ),
                    SizedBox(height: DimensionsResources.D_8.h),
                    AppButton(
                      maximumBtnWith: DimensionsResources.D_343,
                      minimumBtnWidth: DimensionsResources.D_343,
                      maxBtnHeight: DimensionsResources.D_40,
                      minBtnHeight: DimensionsResources.D_40,
                      onClick: () {},
                      color: ColorsResource.White_Color,
                      text: StringResources.STR_GOOGLE,
                      textColor: ColorsResource.Primary_Color,
                      borderColor:ColorsResource.Dark_Grey ,
                      fontSize: DimensionsResources.FONT_SIZE_SMALL,
                      fontWeight: FontWeight.w400,
                      isIcon: IconResource.Icon_Google,
                    ),
                    SizedBox(height: DimensionsResources.D_8.h),
                    AppButton(
                      maximumBtnWith: DimensionsResources.D_343,
                      minimumBtnWidth: DimensionsResources.D_343,
                      maxBtnHeight: DimensionsResources.D_40,
                      minBtnHeight: DimensionsResources.D_40,
                      onClick: () {},
                      color: ColorsResource.White_Color,
                      text: StringResources.STR_FACEBO0K,
                      textColor: ColorsResource.Primary_Color,
                      borderColor:ColorsResource.Dark_Grey ,
                      fontSize: DimensionsResources.FONT_SIZE_SMALL,
                      fontWeight: FontWeight.w400,
                      isIcon: IconResource.Icon_Facebook,
                    ),
                    SizedBox(height: DimensionsResources.D_8.h),
                    AppButton(
                      maximumBtnWith: DimensionsResources.D_343,
                      minimumBtnWidth: DimensionsResources.D_343,
                      maxBtnHeight: DimensionsResources.D_40,
                      minBtnHeight: DimensionsResources.D_40,
                      onClick: () {},
                      color: ColorsResource.White_Color,
                      text: StringResources.STR_APPLE,
                      textColor: ColorsResource.Primary_Color,
                      borderColor:ColorsResource.Dark_Grey ,
                      fontSize: DimensionsResources.FONT_SIZE_SMALL,
                      fontWeight: FontWeight.w400,
                      isIcon: IconResource.Icon_Apple,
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
                    )
                  ],
                ),
              ),
            ) ,


          )
        ],
      ),
    );
  }
}
