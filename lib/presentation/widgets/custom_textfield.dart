import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:task11/helper/constant/colors_resource.dart';
import 'package:task11/helper/constant/dimensions_resource.dart';
import 'package:task11/helper/constant/images_resource.dart';

class CustomTextField extends StatelessWidget {
  final TextEditingController controller;
  final String? Function(String?)? validator;
  final String hintText;
  final String? prefixIconPath;
  final bool isPassword;
  final bool obscureText;
  final VoidCallback? toggleVisibility;
  final Widget? suffixIcon;
  final bool showBorder;
  final BoxConstraints? suffixIconConstraints;
  final ValueChanged<String>? onChanged;
  final TextStyle? style;

  const CustomTextField({
    super.key,
    required this.controller,
    required this.hintText,
    this.validator,
    this.prefixIconPath,
    this.isPassword = false,
    this.obscureText = false,
    this.toggleVisibility,
    this.suffixIcon,
    this.showBorder = true,
    this.suffixIconConstraints,
    this.onChanged,
    this.style,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      obscureText: isPassword ? obscureText : false,
      validator: validator,
      onChanged: onChanged,
      style:
          style ??
          TextStyle(
            fontSize: DimensionsResources.FONT_SIZE_MEDIUM.r,
            color: ColorsResource.WHITE_COLOR,
            fontWeight: FontWeight.w600,
          ),
      decoration: InputDecoration(
        contentPadding: EdgeInsets.symmetric(
          vertical: DimensionsResources.D_12.sp,
        ),
        hintText: hintText,
        hintStyle: TextStyle(
          fontSize: DimensionsResources.FONT_SIZE_1X_EXTRA_SMALL.r,
          color: ColorsResource.WHITE_COLOR,
          fontWeight: FontWeight.w400,
        ),
        prefixIcon:
            prefixIconPath != null
                ? Padding(
                  padding: EdgeInsets.all(DimensionsResources.D_12.w),
                  child: SvgPicture.asset(
                    prefixIconPath!,
                    width: DimensionsResources.D_24.w,
                    height: DimensionsResources.D_24.h,
                    color: ColorsResource.WHITE_COLOR,
                    fit: BoxFit.contain,
                  ),
                )
                : null,
        suffixIcon:
            suffixIcon ??
            (isPassword
                ? IconButton(
                  icon: SvgPicture.asset(
                    obscureText
                        ? ImageResource.ICON_EYE
                        : ImageResource.ICON_EYE,
                    width: DimensionsResources.D_24.w,
                    height: DimensionsResources.D_24.h,
                    color: ColorsResource.WHITE_COLOR,
                  ),
                  onPressed: toggleVisibility,
                )
                : null),
        suffixIconConstraints: suffixIconConstraints,
        border: showBorder ? null : InputBorder.none,
        enabledBorder:
            showBorder
                ? OutlineInputBorder(
                  borderRadius: BorderRadius.circular(
                    DimensionsResources.D_12.r,
                  ),
                  borderSide: BorderSide(
                    color: ColorsResource.DARK_GREY,
                    width: DimensionsResources.D_2,
                  ),
                )
                : InputBorder.none,
        focusedBorder:
            showBorder
                ? OutlineInputBorder(
                  borderRadius: BorderRadius.circular(
                    DimensionsResources.D_12.r,
                  ),
                  borderSide: BorderSide(
                    color: ColorsResource.SECONDARY_COLOR,
                    width: DimensionsResources.D_2,
                  ),
                )
                : InputBorder.none,

        errorBorder:
            showBorder
                ? OutlineInputBorder(
                  borderRadius: BorderRadius.circular(
                    DimensionsResources.D_12.r,
                  ),
                  borderSide: BorderSide(
                    color: ColorsResource.DARK_GREY,
                    width: DimensionsResources.D_2,
                  ),
                )
                : InputBorder.none,
        focusedErrorBorder:
            showBorder
                ? OutlineInputBorder(
                  borderRadius: BorderRadius.circular(
                    DimensionsResources.D_12.r,
                  ),
                  borderSide: BorderSide(
                    color: ColorsResource.DARK_GREY,
                    width: DimensionsResources.D_2,
                  ),
                )
                : InputBorder.none,

        errorStyle: TextStyle(
          color: ColorsResource.RED_COLOR,
          fontSize: DimensionsResources.FONT_SIZE_1X_EXTRA_SMALL,
        ),
      ),
    );
  }
}
