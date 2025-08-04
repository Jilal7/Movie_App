
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:task11/helper/constant/colors_resource.dart';
import 'package:task11/helper/constant/dimensions_resource.dart';
import 'package:task11/helper/constant/icons_resource.dart';
import 'package:task11/helper/constant/images_resource.dart';
import 'package:task11/helper/constant/strings_resource.dart';
import 'package:task11/presentation/screens/change_password_screen.dart';
import 'package:task11/presentation/widgets/my_app_textfield.dart';

import '../../helper/theme/fonts_family.dart';
import '../../helper/util/validator_utils.dart';
import '../widgets/my_app_button.dart';
class NewPasswordScreen extends StatefulWidget {
  const NewPasswordScreen({super.key});

  @override
  State<NewPasswordScreen> createState() => _NewPasswordScreenState();
}

class _NewPasswordScreenState extends State<NewPasswordScreen> {
  bool _obscurePassword = true;
  @override
  TextEditingController passwordController=TextEditingController();

  @override
  void dispose(){
    passwordController.dispose();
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
            child: SingleChildScrollView(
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
                      StringResources.STR_TITLE_NEW_PASSWORD,
                      style: TextStyle(
                        fontFamily: AppFontFamily.FontFamily_Poppins,
                        fontSize: DimensionsResources.FONT_SIZE_2X_EXTRA_MEDIUM,
                        color: ColorsResource.White_Color,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  SizedBox(height: DimensionsResources.D_20.h),
                  Container(
                    width: DimensionsResources.D_343.w,
                    height: DimensionsResources.D_90.h,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          StringResources.STR_NEW_PASSWORD_DESCRIPTION,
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
                  SizedBox(height: DimensionsResources.D_15.h),
                  AppTextField(
                    controller: passwordController,
                    hintText: StringResources.STR_PASSWORD,
                    prefixIconPath: IconResource.Icon_Lock,
                    isPassword: true,
                    obscureText: _obscurePassword,
                    validator: Validator.validatePassword,
                    toggleVisibility: () {
                      setState(() {
                        _obscurePassword = !_obscurePassword;
                      });
                    },
                  ),
                  SizedBox(height: DimensionsResources.D_15.h),
                  AppTextField(
                    controller: passwordController,
                    hintText: StringResources.STR_CONFIRM_PASSWORD,
                    prefixIconPath: IconResource.Icon_Lock,
                    isPassword: true,
                    obscureText: _obscurePassword,
                    validator: Validator.validatePassword,
                    toggleVisibility: () {
                      setState(() {
                        _obscurePassword = !_obscurePassword;
                      });
                    },
                  ),
                  SizedBox(height: DimensionsResources.D_20.h),
                  AppButton(
                    maximumBtnWith: DimensionsResources.D_343.w,
                    minimumBtnWidth: DimensionsResources.D_343.w,
                    maxBtnHeight: DimensionsResources.D_50.h,
                    minBtnHeight: DimensionsResources.D_50.h,
                    onClick: () {
                      Navigator.push(context,
                          MaterialPageRoute(builder: (_)=>ChangePasswordScreen()));
                    },
                    color: ColorsResource.Secondary_Color,
                    text: StringResources.STR_RESET_PASSWORD,
                    textColor: ColorsResource.Primary_Color,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
