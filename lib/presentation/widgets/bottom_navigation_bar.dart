import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:task11/helper/constant/colors_resource.dart';
import 'package:task11/helper/constant/images_resource.dart';
import 'package:task11/helper/util/app_utils.dart';

import '../../businessLogic/bloc/bottom_nav_bloc/bottom_nav_cubit.dart';
import '../../helper/constant/dimensions_resource.dart';

class AppBottomBar extends StatefulWidget {
  const AppBottomBar({super.key});

  @override
  State<AppBottomBar> createState() => _AppBottomBar();
}

class _AppBottomBar extends State<AppBottomBar> {
  final List<String> _unselectedIcons = [
    ImageResource.ICON_UNSELECTED_HOME,
    ImageResource.ICON_UNSELECTED_FAVOURITE,
    ImageResource.ICON_UNSELECTED_SEARCH,
    ImageResource.ICON_UNSELECTED_GENRES,
  ];

  final List<String> _selectedIcons = [
    ImageResource.ICON_SELECTED_HOME,
    ImageResource.ICON_SELECTED_FAVOURITE,
    ImageResource.ICON_SELECTED_SEARCH,
    ImageResource.ICON_SELECTED_GENRES,
  ];

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<BottomNavCubit, int>(
      builder: (context, selectedIndex) {
        return Stack(
          clipBehavior: Clip.none,
          children: [
            Container(
              width: DimensionsResources.D_343.w,
              height: DimensionsResources.D_52.h,
              margin: EdgeInsets.all(DimensionsResources.D_16.sp),
              decoration: BoxDecoration(
                color: ColorsResource.SECONDARY_COLOR,
                borderRadius: BorderRadius.circular(DimensionsResources.D_12.r),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(DimensionsResources.D_12.r),
                child: BlocBuilder<BottomNavCubit, int>(
                  builder: (context, selectedIndex) {
                    return BottomNavigationBar(
                      backgroundColor: ColorsResource.SECONDARY_COLOR,
                      type: BottomNavigationBarType.fixed,
                      currentIndex: selectedIndex,
                      onTap: (index) {
                        context.read<BottomNavCubit>().updateIndex(index);
                        AppUtils.printMessage('$index');
                      },
                      elevation: DimensionsResources.D_0,
                      selectedFontSize: DimensionsResources.D_0,
                      unselectedFontSize: DimensionsResources.D_0,
                      showSelectedLabels: false,
                      showUnselectedLabels: false,
                      items: List.generate(DimensionsResources.INT_4, (index) {
                        bool isSelected = selectedIndex == index;
                        return BottomNavigationBarItem(
                          label: '',
                          icon: SvgPicture.asset(
                            isSelected
                                ? _selectedIcons[index]
                                : _unselectedIcons[index],
                            width: DimensionsResources.D_24.w,
                            height: DimensionsResources.D_24.h,
                            color: ColorsResource.PRIMARY_COLOR,
                          ),
                        );
                      }),
                    );
                  },
                ),
              ),
            ),
            Positioned(
              left:
                  (selectedIndex *
                      (DimensionsResources.D_343.w /
                          DimensionsResources.INT_4)) +
                  ((DimensionsResources.D_420.w / DimensionsResources.INT_4) /
                      DimensionsResources.INT_2) -
                  (DimensionsResources.D_2.w / DimensionsResources.INT_2),
              bottom: DimensionsResources.D_6.h,
              child: Container(
                width: DimensionsResources.D_14.w,
                height: DimensionsResources.D_14.h,
                decoration: BoxDecoration(
                  color: ColorsResource.PRIMARY_COLOR,
                  shape: BoxShape.circle,
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
