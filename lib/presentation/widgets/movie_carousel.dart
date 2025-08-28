import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:task11/helper/constant/colors_resource.dart';
import 'package:task11/helper/constant/images_resource.dart';

import '../../businessLogic/bloc/homebloc/home_bloc.dart';
import '../../helper/constant/dimensions_resource.dart';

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
              return Column(
                children: [
                  Stack(
                    children: [
                      SizedBox(
                        width: DimensionsResources.D_375.w,
                        height: DimensionsResources.D_472.h,
                        child: Image.asset(
                          movie.backdropPath.isNotEmpty
                              ? movie.backdropPath
                              : ImageResource.IMAGE_SPIDER,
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
                              ColorsResource.TRANSPARENT_COLOR,
                              ColorsResource.LIGHT_BLACK_COLOR,
                            ],
                            stops: [
                              DimensionsResources.D_0_1,
                              DimensionsResources.D_0_7,
                            ],
                          ),
                        ),
                      ),

                      Positioned(
                        left: DimensionsResources.D_16.sp,
                        right: DimensionsResources.D_16.sp,
                        top: DimensionsResources.D_56.sp,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Image.asset(
                              ImageResource.IMAGE_LOGO,
                              width: DimensionsResources.D_41.sp,
                              height: DimensionsResources.D_39.sp,
                            ),
                            Image.asset(
                              ImageResource.IMAGE_USER_PROFILE,
                              width: DimensionsResources.D_40.sp,
                              height: DimensionsResources.D_40.sp,
                            ),
                          ],
                        ),
                      ),

                      Positioned(
                        top: 211.h,
                        left: 0,
                        right: 0,
                        child: SizedBox(
                          height: DimensionsResources.D_306,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                movie.title,
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: ColorsResource.WHITE_COLOR,
                                  fontSize:
                                      DimensionsResources
                                          .FONT_SIZE_2X_EXTRA_MEDIUM,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              SizedBox(height: DimensionsResources.D_40.h),

                              Padding(
                                padding: EdgeInsets.symmetric(
                                  horizontal: DimensionsResources.D_16.sp,
                                ),
                                child: Text(
                                  movie.overview,
                                  maxLines: DimensionsResources.INT_3,
                                  overflow: TextOverflow.ellipsis,
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    color: ColorsResource.WHITE_COLOR,
                                    fontSize:
                                        DimensionsResources
                                            .FONT_SIZE_1X_EXTRA_SMALL,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                              ),
                              SizedBox(height: DimensionsResources.D_32.h),

                              AnimatedSmoothIndicator(
                                activeIndex: activeIndex,
                                count: movies.length,
                                effect: WormEffect(
                                  activeDotColor: ColorsResource.WHITE_COLOR,
                                  dotColor: ColorsResource.DARK_GREY,
                                  dotHeight: DimensionsResources.D_10,
                                  dotWidth: DimensionsResources.D_10,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              );
            },
            options: CarouselOptions(
              height: DimensionsResources.D_472.h,
              autoPlay: false,
              autoPlayInterval: const Duration(
                seconds: DimensionsResources.INT_3,
              ),
              viewportFraction: DimensionsResources.D_1,
              onPageChanged: (index, reason) {
                setState(() => activeIndex = index);
              },
            ),
          );
        } else if (state is HomeLoading) {
          return SizedBox(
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
