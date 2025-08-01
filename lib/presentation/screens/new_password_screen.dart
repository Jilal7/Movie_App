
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
  }

  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorsResource.Primary_Color,
      body: Stack(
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
                    StringResources.STR_TITLE_NEW_PASSWORD,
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
                  height: DimensionsResources.D_90,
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
                      // Text(
                      //   StringResources.STR_EMIAL_LINKED,
                      //   style: TextStyle(
                      //     fontFamily: AppFontFamily.FontFamily_Poppins,
                      //     fontSize: DimensionsResources.FONT_SIZE_MEDIUM,
                      //     color: ColorsResource.White_Color,
                      //     fontWeight: FontWeight.w600,
                      //   ),
                      // ),
                    ],
                  ),
                ),
                SizedBox(height: DimensionsResources.D_20.h),
                AppTextField(
                  controller: passwordController,
                  hintText: "12345",
                  prefixIconPath: IconResource.Icon_Lock,
                  isPassword: true,
                  obscureText: _obscurePassword,
                  toggleVisibility: () {
                    setState(() {
                      _obscurePassword = !_obscurePassword;
                    });
                  },
                ),
                SizedBox(height: DimensionsResources.D_15.h),
                AppTextField(
                  controller: passwordController,
                  hintText: "12345",
                  prefixIconPath: IconResource.Icon_Lock,
                  isPassword: true,
                  obscureText: _obscurePassword,
                  toggleVisibility: () {
                    setState(() {
                      _obscurePassword = !_obscurePassword;
                    });
                  },
                ),
                SizedBox(height: DimensionsResources.D_15.h),
                AppButton(
                  maximumBtnWith: DimensionsResources.D_343,
                  minimumBtnWidth: DimensionsResources.D_343,
                  maxBtnHeight: DimensionsResources.D_50,
                  minBtnHeight: DimensionsResources.D_50,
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
        ],
      ),
    );
  }
}
