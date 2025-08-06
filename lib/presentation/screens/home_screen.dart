import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:task11/businessLogic/homebloc/home_bloc.dart';
import 'package:task11/helper/constant/colors_resource.dart';
import 'package:task11/helper/constant/dimention_resources.dart';
import 'package:task11/presentation/widgets/bottom_navigation_bar.dart';

import '../widgets/movie_carousel.dart';
import '../widgets/movie_section_grid.dart';
import '../widgets/movie_section_horizontal.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
    backgroundColor: ColorsResource.Transparent_Color,
    bottomNavigationBar:AppBottomBar(),
    body: SafeArea(
    child: RefreshIndicator(
    onRefresh: () async {
    context.read<HomeBloc>().add(LoadMoviesEvent('popular'));
    context.read<HomeBloc>().add(LoadMoviesEvent('last_month'));
    context.read<HomeBloc>().add(LoadMoviesEvent('last_6_month'));
    },
    child: SingleChildScrollView(
    physics:  AlwaysScrollableScrollPhysics(),
    child: Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.centerLeft,
          end: Alignment.centerLeft,
          colors: [
            Color.fromRGBO(20, 19, 19, 1),   // Dark left
            Color.fromRGBO(105, 45, 45, 1),  // Red (center-left)
            Color.fromRGBO(20, 19, 19, 1),   // Dark right
          ],
          stops: [
            0.2,  // Full dark at far left
            0.25, // Red starts around 25% of width
            0.6,  // Fully dark again at right
          ],
        ),
      ),
      child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
      MovieCarousel(),
       SizedBox(height: DimensionsResources.D_12.sp),
      MovieSectionHorizontal(title: "Popular Movies", category: 'popular'),
        SizedBox(height: DimensionsResources.D_12.sp),
      MovieSectionHorizontal(title: "Last Month", category: 'last_month'),
        SizedBox(height: DimensionsResources.D_20.h),
      MovieSectionGrid(title: "Last 6 Month", category: 'last_6_month'),

      ],
      ),
    ),
    ),
    ),
    ),
    );
  }
}
