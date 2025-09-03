import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:task11/helper/constant/colors_resource.dart';
import 'package:task11/helper/constant/constants_resource.dart';
import 'package:task11/helper/constant/images_resource.dart';

import '../../businessLogic/bloc/homebloc/home_bloc.dart';
import '../../helper/constant/dimensions_resource.dart';
import '../router/route_constants.dart';

class MovieCarousel extends StatefulWidget {
  const MovieCarousel({super.key});

  @override
  State<MovieCarousel> createState() => _MovieCarouselState();
}

class _MovieCarouselState extends State<MovieCarousel> {
  int activeIndex = DimensionsResources.INT_0;
  int visibleDots = DimensionsResources.INT_5;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeBloc, HomeState>(
      builder: (context, state) {
        if (state is HomeLoaded) {
          final movies = state.todayTrending;
          final totalMovies = movies.length;
          return CarouselSlider.builder(
            itemCount: movies.length,
            itemBuilder: (context, index, realIndex) {
              final movie = movies[index];
              int startDotIndex = (activeIndex ~/ visibleDots) * visibleDots;
              int endDotIndex = (startDotIndex + visibleDots).clamp(
                DimensionsResources.INT_0,
                totalMovies,
              );

              final visibleRange = List.generate(
                endDotIndex - startDotIndex,
                (i) => startDotIndex + i,
              );

              return Stack(
                children: [
                  GestureDetector(
                    child: SizedBox(
                      width: DimensionsResources.D_375.w,
                      height: DimensionsResources.D_472.h,
                      child: Image.network(
                        "${ConstantResources.IMAGE_URL}${movie.posterPath}",
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),

                  GestureDetector(
                    onTap: () {
                      context.push("$DETAIL_SCREEN_ROUTE?id=${movie.id}");
                    },
                    child: Container(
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
                    top: DimensionsResources.D_276.h,
                    left: DimensionsResources.D_0,
                    right: DimensionsResources.D_0,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          movie.title,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: ColorsResource.WHITE_COLOR,
                            fontSize:
                                DimensionsResources.FONT_SIZE_2X_EXTRA_MEDIUM,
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
                                  DimensionsResources.FONT_SIZE_1X_EXTRA_SMALL,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  Positioned(
                    top: DimensionsResources.D_462.h,
                    left: DimensionsResources.D_0,
                    right: DimensionsResources.D_0,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children:
                          visibleRange.map((dotIndex) {
                            bool isActive = dotIndex == activeIndex;
                            return Container(
                              margin: EdgeInsets.symmetric(
                                horizontal: DimensionsResources.D_4.w,
                              ),
                              width:
                                  isActive
                                      ? DimensionsResources.D_10.w
                                      : DimensionsResources.D_10.w,
                              height:
                                  isActive
                                      ? DimensionsResources.D_10.h
                                      : DimensionsResources.D_10.h,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: isActive ? Colors.white : Colors.grey,
                              ),
                            );
                          }).toList(),
                    ),
                  ),
                ],
              );
            },
            options: CarouselOptions(
              height: DimensionsResources.D_472.h,
              autoPlay: false,
              viewportFraction: DimensionsResources.D_1,
              onPageChanged: (index, reason) {
                setState(() => activeIndex = index);
              },
            ),
          );
        } else if (state is HomeLoading) {
          return SizedBox(
            height: DimensionsResources.D_472.h,
            child: const Center(child: CircularProgressIndicator()),
          );
        } else {
          return const SizedBox.shrink();
        }
      },
    );
  }
}
