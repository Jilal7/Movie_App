import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:task11/businessLogic/homebloc/home_bloc.dart';
import 'package:task11/helper/constant/colors_resource.dart';
import 'package:task11/helper/constant/dimention_resources.dart';
import 'package:task11/helper/constant/images_resource.dart';
import 'package:task11/helper/theme/fonts_family.dart';

class MovieCarousel extends StatefulWidget {
  const MovieCarousel({super.key});

  @override
  State<MovieCarousel> createState() => _MovieCarouselState();
}

class _MovieCarouselState extends State<MovieCarousel> {
  int activeIndex = DimensionsResources.INT_0;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeBloc, HomeState>(
      builder: (context, state) {
        if (state is HomeLoaded) {
          final movies = state.last6MonthMovies;
          return CarouselSlider.builder(
            itemCount: movies.length,
            itemBuilder: (context, index, realIndex) {
              final movie = movies[index];
              return Stack(
                children: [
                  // Background image
                  SizedBox(
                    width: DimensionsResources.D_375.w,
                    height: DimensionsResources.D_472.h,
                    child: Image.asset(
                      movie.backdropPath.isNotEmpty
                          ? movie.backdropPath
                          : ImageResource.Image_Spider,
                      fit: BoxFit.cover,
                    ),
                  ),
                  Container(
                    width: DimensionsResources.D_375.w,
                    height: DimensionsResources.D_472.h,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                            ColorsResource.Transparent_Color,
                            ColorsResource.blackTransparent,
                        ],
                        stops: [0.1, 0.7],
                      ),
                    ),
                  ),

                  // Top row icons
                  Positioned(
                    left: DimensionsResources.D_16.sp,
                    right: DimensionsResources.D_16.sp,
                    top: DimensionsResources.D_56.sp,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Image.asset(
                          ImageResource.Image_Logo,
                          width: DimensionsResources.D_41.sp,
                          height: DimensionsResources.D_39.sp,
                        ),
                        Image.asset(
                          ImageResource.Image_User_Profile,
                          width: DimensionsResources.D_40.sp,
                          height: DimensionsResources.D_40.sp,
                        ),
                      ],
                    ),
                  ),

                  // Title and overview
                  Positioned(
                    top: DimensionsResources.D_209.sp,
                    left: DimensionsResources.D_0.sp,
                    right: DimensionsResources.D_0.sp,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          movie.title,
                          style: TextStyle(
                            fontFamily: AppFontFamily.FontFamily_Poppins,
                            color: ColorsResource.White_Color,
                            fontSize: DimensionsResources.FONT_SIZE_2X_EXTRA_MEDIUM,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        SizedBox(height: DimensionsResources.D_40.h),
                        Padding(
                          padding:  EdgeInsets.all(DimensionsResources.D_16.sp),
                          child: Container(
                            width: DimensionsResources.D_360.w,
                            height: DimensionsResources.D_60.h,

                            alignment: Alignment.center,
                            child: Text(
                              movie.overview,
                              maxLines: DimensionsResources.INT_3,
                              overflow: TextOverflow.ellipsis,
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontFamily: AppFontFamily.FontFamily_Poppins,
                                color: ColorsResource.White_Color,
                                fontSize:
                                DimensionsResources.FONT_SIZE_1X_EXTRA_SMALL,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Dots at bottom center
                  Positioned(
                    bottom: DimensionsResources.D_12.sp,
                    left: DimensionsResources.D_0.sp,
                    right:DimensionsResources.D_0.sp,
                    child: Center(
                      child: AnimatedSmoothIndicator(
                        activeIndex: activeIndex,
                        count: movies.length,
                        effect: WormEffect(
                          activeDotColor: Colors.white,
                          dotColor: Colors.grey.shade500,
                          dotHeight: DimensionsResources.D_10,
                          dotWidth: DimensionsResources.D_10,
                        ),
                      ),
                    ),
                  ),
                ],
              );
            },
            options: CarouselOptions(
              height: DimensionsResources.D_472.h,
              autoPlay: true,
              autoPlayInterval: const Duration(seconds: DimensionsResources.INT_3),
              viewportFraction: DimensionsResources.D_1,
              onPageChanged: (index, reason) {
                setState(() => activeIndex = index);
              },
            ),
          );
        } else if (state is HomeLoading) {
          return  SizedBox(
            height: DimensionsResources.D_472.h,
            child: Center(child: CircularProgressIndicator()),
          );
        } else {
          return const SizedBox.shrink();
        }
      },
    );
  }
}
