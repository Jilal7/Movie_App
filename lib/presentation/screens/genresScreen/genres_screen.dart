import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:task11/helper/constant/dimensions_resource.dart';

import '../../../helper/constant/colors_resource.dart';
import '../../../helper/constant/images_resource.dart';
import '../../../helper/constant/strings_resource.dart';
import '../../router/route_constants.dart';

class GenresScreen extends StatelessWidget {
  const GenresScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: ColorsResource.PRIMARY_COLOR,
        body: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: DimensionsResources.D_16.sp,
          ),
          child: Column(
            children: [
              Padding(
                padding: EdgeInsets.only(top: DimensionsResources.D_12.sp),
                child: Container(
                  width: DimensionsResources.D_343.w,
                  height: DimensionsResources.D_52.h,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(
                      DimensionsResources.D_12.sp,
                    ),
                    color: ColorsResource.DARK_GREY,
                  ),
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: DimensionsResources.D_14.sp,
                    ),
                    child: Row(
                      children: [
                        GestureDetector(
                          onTap: () => context.push(HOME_SCREEN_ROUTE),
                          child: SvgPicture.asset(
                            ImageResource.ICON_BACK,
                            width: DimensionsResources.D_24.w,
                            height: DimensionsResources.D_24.h,
                            colorFilter: ColorFilter.mode(
                              ColorsResource.WHITE_COLOR,
                              BlendMode.srcIn,
                            ),
                          ),
                        ),
                        SizedBox(width: DimensionsResources.D_106.w),
                        Text(
                          StringResources.STR_GENRES,
                          style: TextStyle(
                            color: ColorsResource.WHITE_COLOR,
                            fontSize: DimensionsResources.FONT_SIZE_MEDIUM.sp,
                            fontWeight: FontWeight.w600,
                          ),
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
    );
  }
}
