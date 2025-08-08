import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:task11/helper/constant/colors_resource.dart';
import 'package:task11/helper/theme/fonts_family.dart';

import '../../helper/constant/dimensions_resource.dart';

class CustomButton extends StatelessWidget {
  final String? text;
  final String? isIcon;
  final Widget? leftIcon;
  final Function()? onClick;
  final double? borderRadius;
  final Color? color;
  final Color? textColor;
  final TextStyle? fontStyle;
  final Color? borderColor;
  final double? fontSize;

  final FontWeight? fontWeight;
  final double? minimumBtnWidth;
  final double? maximumBtnWith;
  final double? maxBtnHeight;
  final double? minBtnHeight;
  final String? fontFamily;
  final Function()? onclickCal;
  final Widget? textWidget;

  const CustomButton({
    super.key,
    this.onclickCal,
    this.text,
    required this.onClick,
    this.isIcon,
    this.leftIcon,
    this.borderRadius,
    this.color = Colors.transparent,
    this.borderColor,
    this.fontStyle,
    this.textColor,
    this.minBtnHeight,
    this.maxBtnHeight,
    this.fontWeight,
    this.fontFamily,
    this.minimumBtnWidth,
    this.maximumBtnWith,
    this.fontSize,
    this.textWidget,
  });

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return RawMaterialButton(
      highlightElevation: DimensionsResources.D_5.sp,
      constraints: BoxConstraints(
        minHeight: minBtnHeight ?? size.height,
        maxHeight: maxBtnHeight ?? DimensionsResources.D_40.h,
        maxWidth: maximumBtnWith ?? DimensionsResources.D_40.w,
        minWidth: minimumBtnWidth ?? size.width,
      ),
      onPressed: () => onClick?.call(),
      fillColor: color ?? ColorsResource.SECONDARY_COLOR,
      elevation: DimensionsResources.D_0.w,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(
          borderRadius ?? DimensionsResources.FONT_SIZE_1X_EXTRA_SMALL,
        ),
        side: BorderSide(
          width: DimensionsResources.D_1.w,
          color: borderColor ?? ColorsResource.SECONDARY_COLOR,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(
            width:
                isIcon == null
                    ? DimensionsResources.D_0.sp
                    : DimensionsResources.D_10.sp,
          ),
          isIcon == null
              ? const SizedBox()
              : InkWell(
                onTap: onclickCal,
                child: Padding(
                  padding: EdgeInsets.all(DimensionsResources.D_5.sp),
                  child: SvgPicture.asset(
                    isIcon!,
                    height: DimensionsResources.D_24.h,
                    width: DimensionsResources.D_24.w,
                  ),
                ),
              ),
          if (leftIcon != null) leftIcon!,
          SizedBox(width: DimensionsResources.D_5.w),
          textWidget ??
              Text(
                text.toString(),
                style:
                    fontStyle ??
                    TextStyle(
                      color: textColor ?? ColorsResource.PRIMARY_COLOR,
                      fontSize:
                          fontSize ?? DimensionsResources.FONT_SIZE_MEDIUM.r,
                      fontWeight: fontWeight ?? FontWeight.w600,
                      fontFamily: AppFontFamily.FontFamily_Poppins,
                    ),
              ),
        ],
      ),
    );
  }
}
