import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:task11/businessLogic/homebloc/home_bloc.dart';

import '../../helper/constant/colors_resource.dart';
import '../../helper/constant/dimensions_resource.dart';
import 'movie_card.dart';

class MovieSectionGrid extends StatelessWidget {
  final String title;
  final String category;

  const MovieSectionGrid({
    super.key,
    required this.category,
    required this.title,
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
            vertical: DimensionsResources.D_12.sp,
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
        BlocBuilder<HomeBloc, HomeState>(
          bloc: bloc,
          builder: (context, state) {
            if (state is HomeLoaded) {
              final movies = state.last6MonthMovies;
              return Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: DimensionsResources.D_16.sp,
                ),
                child: GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: movies.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: DimensionsResources.INT_3,
                    mainAxisExtent: DimensionsResources.D_160.sp,
                    crossAxisSpacing: DimensionsResources.D_16.sp,
                    mainAxisSpacing: DimensionsResources.D_16.sp,
                  ),
                  itemBuilder: (context, index) {
                    return MovieCard(
                      movie: movies[index],
                      width: DimensionsResources.D_120.w,
                      height: DimensionsResources.D_120.h,
                    );
                  },
                ),
              );
            } else if (state is HomeLoading) {
              return Padding(
                padding: EdgeInsets.all(DimensionsResources.D_16.sp),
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
