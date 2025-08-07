import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:task11/businessLogic/homebloc/home_bloc.dart';
import 'package:task11/helper/constant/colors_resource.dart';
import 'package:task11/helper/constant/constant_resources.dart';
import 'package:task11/helper/constant/dimention_resources.dart';
import 'package:task11/helper/constant/strings_resource.dart';
import 'package:task11/presentation/widgets/bottom_navigation_bar.dart';

import '../widgets/movie_carousel.dart';
import '../widgets/movie_section_grid.dart';
import '../widgets/movie_section_horizontal.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      backgroundColor: ColorsResource.Primary_Color,
    bottomNavigationBar:AppBottomBar(),
    body: SafeArea(
    child: RefreshIndicator(
    onRefresh: () async {
    context.read<HomeBloc>().add(LoadAllMoviesEvent());
    },
    child: SingleChildScrollView(
    physics:  AlwaysScrollableScrollPhysics(),
    child: Container(
    decoration: const BoxDecoration(
    gradient: LinearGradient(
    colors: [
     ColorsResource.blackTransparent,
      ColorsResource.redTransparent,
      ColorsResource.Primary_Color,
    ],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    stops: [0.5, 0.6, 0.75],
    ),
    ),
      child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
      MovieCarousel(),
       SizedBox(height: DimensionsResources.D_12.sp),
        MovieSectionHorizontal(
          title:StringsResources.STR_PAPULAR_tODAY,
          category: ConstantResource.PAPULAR_LIST,
        ),
        MovieSectionHorizontal(
          title: StringsResources.STR_LAST_MONT,
          category: ConstantResource.LAST_MONTH_LIST,
        ),
        MovieSectionGrid(
          title: StringsResources.STR_LAST_SIX_MONTH,
          category: ConstantResource.LAST_SIX_MONTH_LIST,
        ),

      ],
      ),
    ),
    ),
    ),
    ),
    );
  }
}
