import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../businessLogic/homebloc/home_bloc.dart';
import '../../helper/constant/colors_resource.dart';
import '../../helper/constant/dimention_resources.dart';
import '../../helper/theme/fonts_family.dart';
import 'movie_card.dart';

class MovieSectionHorizontal extends StatelessWidget {
  final String title;
  final String category;

  const MovieSectionHorizontal({super.key,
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
          padding:  EdgeInsets.symmetric(horizontal: DimensionsResources.D_16.sp, vertical: DimensionsResources.D_12.sp),
          child: Text(
            title,
            style: TextStyle(fontFamily: AppFontFamily.FontFamily_Poppins,color: ColorsResource.White_Color, fontSize: DimensionsResources.FONT_SIZE_1X_EXTRA_SMALL,fontWeight: FontWeight.w400),
          ),
        ),
        BlocBuilder<HomeBloc, HomeState>(
          bloc: bloc,
          builder: (context, state) {
            if (state is HomeLoaded) {
              final movies = state.movies;
              return SizedBox(
                height: 210,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: movies.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 12),
                  itemBuilder: (context, index) => MovieCard(movie: movies[index]),
                ),
              );
            } else if (state is HomeLoading) {
              return const SizedBox(
                height: 200,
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
