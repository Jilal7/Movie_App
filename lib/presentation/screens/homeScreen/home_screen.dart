import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:task11/helper/constant/colors_resource.dart';
import 'package:task11/helper/constant/strings_resource.dart';
import 'package:task11/presentation/widgets/bottom_navigation_bar.dart';

import '../../../businessLogic/bloc/homebloc/home_bloc.dart';
import '../../../dataProvider/model/movie_model.dart';
import '../../../helper/constant/constants_resource.dart';
import '../../../helper/constant/dimensions_resource.dart';
import '../../widgets/movie_carousel.dart';
import '../../widgets/movie_section_grid.dart';
import '../../widgets/movie_section_horizontal.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorsResource.PRIMARY_COLOR,
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: () async {
            context.read<HomeBloc>().add(LoadAllMoviesEvent());
          },
          child: SingleChildScrollView(
            physics: AlwaysScrollableScrollPhysics(),
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    ColorsResource.TRANSPARENT_COLOR,
                    ColorsResource.LIGHT_RED_COLOR,
                    ColorsResource.LIGHT_BLACK_COLOR,
                  ],
                  begin: Alignment.topRight,
                  end: Alignment.bottomCenter,
                  stops: [
                    DimensionsResources.D_0_4,
                    DimensionsResources.D_0_5,
                    DimensionsResources.D_0_58,
                  ],
                ),
              ),
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: DimensionsResources.D_16.sp,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    MovieCarousel(),
                    SizedBox(height: DimensionsResources.D_10.sp),
                    MovieSectionHorizontal(
                      title: StringResources.STR_PAPULAR_TODAY,
                      category: ConstantResources.PAPULAR_LIST,
                    ),
                    MovieSectionHorizontal(
                      title: StringResources.STR_LAST_MONT,
                      category: ConstantResources.LAST_MONTH_LIST,
                    ),
                    BlocBuilder<HomeBloc, HomeState>(
                      builder: (context, state) {
                        if (state is HomeLoading) {
                          return MovieSectionGrid<MovieModel>(
                            title: StringResources.STR_LAST_SIX_MONTH,
                            movies: [],
                            isLoading: true,
                          );
                        } else if (state is HomeLoaded) {
                          return MovieSectionGrid<MovieModel>(
                            title: StringResources.STR_LAST_SIX_MONTH,
                            movies: state.last6MonthMovies,
                          );
                        }
                        return SizedBox.shrink();
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
