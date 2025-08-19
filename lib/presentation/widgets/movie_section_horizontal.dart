import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../businessLogic/bloc/homebloc/home_bloc.dart';
import '../../dataProvider/model/movie_model.dart';
import '../../helper/constant/colors_resource.dart';
import '../../helper/constant/constants_resource.dart';
import '../../helper/constant/dimensions_resource.dart';
import 'movie_card.dart';

class MovieSectionHorizontal extends StatelessWidget {
  final String title;
  final String category;

  const MovieSectionHorizontal({
    super.key,
    required this.title,
    required this.category,
  });

  @override
  Widget build(BuildContext context) {
    final bloc = BlocProvider.of<HomeBloc>(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(
            horizontal: DimensionsResources.D_16.sp,
            vertical: DimensionsResources.D_8.sp,
          ),
          child: Text(
            title,
            style: TextStyle(
              color: ColorsResource.WHITE_COLOR,
              fontSize: DimensionsResources.FONT_SIZE_2X_EXTRA_MEDIUM,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        SizedBox(height: DimensionsResources.D_10.sp),
        BlocBuilder<HomeBloc, HomeState>(
          bloc: bloc,
          builder: (context, state) {
            if (state is HomeLoaded) {
              List<MovieModel> movies = [];

              if (category == ConstantResources.PAPULAR_LIST) {
                movies = state.popularMovies;
              } else if (category == ConstantResources.LAST_MONTH_LIST) {
                movies = state.lastMonthMovies;
              } else if (category == ConstantResources.LAST_SIX_MONTH_LIST) {
                movies = state.last6MonthMovies;
              }

              return SizedBox(
                height: DimensionsResources.D_203.h,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  padding: EdgeInsets.symmetric(
                    horizontal: DimensionsResources.D_16.sp,
                  ),
                  itemCount: movies.length,
                  separatorBuilder:
                      (_, __) => SizedBox(width: DimensionsResources.D_20.w),
                  itemBuilder:
                      (context, index) => MovieCard(movie: movies[index]),
                ),
              );
            } else if (state is HomeLoading) {
              return SizedBox(
                height: DimensionsResources.D_203.h,
                child: Center(child: CircularProgressIndicator()),
              );
            } else {
              return const SizedBox.shrink();
            }
          },
        ),
      ],
    );
  }
}
