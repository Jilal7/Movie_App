import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:task11/helper/constant/colors_resource.dart';
import 'package:task11/helper/constant/dimensions_resource.dart';
import 'package:task11/helper/constant/icons_resource.dart';

import '../../helper/theme/fonts_family.dart';

class AppTextField extends StatelessWidget {
  final TextEditingController controller;
  final String hintText;
  final String? prefixIconPath;
  final bool isPassword;
  final bool obscureText;
  final VoidCallback? toggleVisibility;

  const AppTextField({
    super.key,
    required this.controller,
    required this.hintText,
    this.prefixIconPath,
    this.isPassword = false,
    this.obscureText = false,
    this.toggleVisibility,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: DimensionsResources.D_50.h,
      width: DimensionsResources.D_343.w,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(DimensionsResources.D_12.r),
        border: Border.all(
          color: ColorsResource.Dark_Grey,
          width: DimensionsResources.D_2,
        ),
      ),
      child: TextField(
        controller:controller,
        obscureText: isPassword ? obscureText : false,
        style: TextStyle(
          fontSize: DimensionsResources.FONT_SIZE_MEDIUM.r,
          color: ColorsResource.White_Color,
          fontFamily: AppFontFamily.FontFamily_Poppins,
          fontWeight: FontWeight.w600,

        ),
        decoration: InputDecoration(
          contentPadding: EdgeInsets.symmetric(vertical: DimensionsResources.D_12.sp),
          border: InputBorder.none,
          hintText: hintText,
          hintStyle: TextStyle(
            fontSize: DimensionsResources.FONT_SIZE_MEDIUM.r,
            color: ColorsResource.White_Color,
            fontFamily: AppFontFamily.FontFamily_Poppins,
            fontWeight: FontWeight.w600,
          ),
          prefixIcon: prefixIconPath != null
              ? Padding(
            padding: EdgeInsets.all(DimensionsResources.D_12.w),
            child: Image.asset(
              prefixIconPath!,
              width: DimensionsResources.D_24.w,
              height: DimensionsResources.D_24.h,
              color: ColorsResource.White_Color,
              fit: BoxFit.contain,
            ),
          )
              : null,
          suffixIcon: isPassword
              ? IconButton(
            icon: Image.asset(
              obscureText
                  ? IconResource.Icon_Eye
                  : IconResource.Icon_Eye,
              width: DimensionsResources.D_24.w,
              height: DimensionsResources.D_24.h,
              color: ColorsResource.White_Color,
            ),
            onPressed: toggleVisibility,
          )
              : null,
        ),
      ),
    );
  }
}

