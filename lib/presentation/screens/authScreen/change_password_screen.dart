import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:task11/helper/constant/colors_resource.dart';
import 'package:task11/helper/constant/dimensions_resource.dart';
import 'package:task11/helper/constant/images_resource.dart';
import 'package:task11/helper/constant/strings_resource.dart';
import 'package:task11/presentation/router/route_constants.dart';
import '../../widgets/custom_button.dart';

class ChangePasswordScreen extends StatelessWidget {
  const ChangePasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorsResource.PRIMARY_COLOR,
      body: Stack(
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
                    StringResources.STR_TITLE_PASSWORD_CHANGED,
                    style: TextStyle(
                      fontSize: DimensionsResources.FONT_SIZE_2X_EXTRA_MEDIUM,
                      color: ColorsResource.WHITE_COLOR,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                SizedBox(height: DimensionsResources.D_20.h),
                SizedBox(
                  width: DimensionsResources.D_343.w,
                  height: DimensionsResources.D_90.h,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        StringResources.STR_PASSWORD_DESCRIPTION,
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
                Center(
                  child: SizedBox(
                    width: DimensionsResources.D_120.w,
                    height: DimensionsResources.D_120.h,
                    child: Padding(
                      padding: EdgeInsets.all(DimensionsResources.D_10.sp),
                      child: Image.asset(
                        ImageResource.IMAGE_CHANGE,
                        height: DimensionsResources.D_100.h,
                        width: DimensionsResources.D_95.w,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: DimensionsResources.D_40.h),
                CustomButton(
                  onClick: () {
                    context.go(LOGIN_SCREEN_ROUTE);
                  },
                  text: StringResources.STR_BACK_LOGIN,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
