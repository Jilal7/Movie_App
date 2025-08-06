import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:task11/helper/constant/colors_resource.dart';
import 'package:task11/helper/constant/dimention_resources.dart';
import 'package:task11/helper/constant/icons_resource.dart';

class AppBottomBar extends StatefulWidget {
  const AppBottomBar({Key? key}) : super(key: key);

  @override
  State<AppBottomBar> createState() => _AppBottomBar();
}

class _AppBottomBar extends State<AppBottomBar> {
  int _selectedIndex = DimensionsResources.INT_0;

  final List<Widget> _screens = [
    const Center(child: Text("Home")),
    const Center(child: Text("Favorites")),
    const Center(child: Text("Search")),
    const Center(child: Text("Genres")),
  ];

  final List<String> _unselectedIcons = [
    IconResource.Icon_Unselected_Home,
    IconResource.Icon_Unselected_Favourite,
    IconResource.Icon_Unselected_Search,
    IconResource.Icon_Unselected_Genres,
  ];

  final List<String> _selectedIcons = [
    IconResource.Icon_Selected_Home,
    IconResource.Icon_Selected_Favourite,
    IconResource.Icon_Selected_Search,
    IconResource.Icon_Selected_Genres,
  ];

  @override
  Widget build(BuildContext context) {

    return Stack(
      clipBehavior: Clip.none,
      children: [
        // Bottom Bar Background with Navigation
        Container(
          width: DimensionsResources.D_343.w,
          height: DimensionsResources.D_52.h,
          margin: EdgeInsets.all(DimensionsResources.D_16.sp),
          decoration: BoxDecoration(
            color: ColorsResource.Secondary_Color,
            borderRadius: BorderRadius.circular(DimensionsResources.D_12.sp),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(DimensionsResources.D_12.sp),
            child: BottomNavigationBar(
              backgroundColor: ColorsResource.Transparent_Color,
              type: BottomNavigationBarType.fixed,
              currentIndex: _selectedIndex,
              onTap: (index) => setState(() => _selectedIndex = index),
              elevation: DimensionsResources.D_0,
              selectedFontSize: DimensionsResources.D_0,
              unselectedFontSize:DimensionsResources.D_0,
              showSelectedLabels: false,
              showUnselectedLabels: false,
              items: List.generate(4, (index) {
                bool isSelected = _selectedIndex == index;
                return BottomNavigationBarItem(
                  label: '',
                  icon: Image.asset(
                    isSelected
                        ? _selectedIcons[index]
                        : _unselectedIcons[index],
                    width: DimensionsResources.D_24.w,
                    height: DimensionsResources.D_24.h,
                    color: ColorsResource.Primary_Color,
                  ),
                );
              }),
            ),
          ),
        ),
        // Cut Circle Effect
        Positioned(
          left:DimensionsResources.D_50,
          bottom: DimensionsResources.D_5,
          child: Container(
            width: DimensionsResources.D_14.w,
            height: DimensionsResources.D_14.h,
            decoration: BoxDecoration(
              color: ColorsResource.Primary_Color, // background cut color
              shape: BoxShape.circle,
            ),
          ),
        ),
      ],
    );
  }
}
