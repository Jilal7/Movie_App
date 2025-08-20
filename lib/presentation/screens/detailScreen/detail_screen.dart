import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:task11/businessLogic/bloc/detailbloc/detailbloc_bloc.dart';
import 'package:task11/helper/constant/colors_resource.dart';
import 'package:task11/helper/constant/dimensions_resource.dart';
import 'package:task11/helper/constant/strings_resource.dart';
import '../../../businessLogic/bloc/detailbloc/detailbloc_state.dart';

class DetailScreen extends StatefulWidget {
  const DetailScreen({super.key});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  @override
  Widget build(BuildContext context) {
    final bloc = BlocProvider.of<DetailBloc>(context);
    return Scaffold(
      backgroundColor: ColorsResource.PRIMARY_COLOR,
      body: BlocBuilder<DetailBloc, DetailState>(
        bloc: bloc,
        builder: (context, state) {
          if (state is DetailLoaded) {
            final movies = state.movie;
            return Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Stack(
                  children: [
                    SizedBox(
                      width: DimensionsResources.D_375.w,
                      height: DimensionsResources.D_472.h,
                      child: Image.asset(movies.posterUrl, fit: BoxFit.cover),
                    ),
                  ],
                ),
                SizedBox(height: DimensionsResources.D_15.sp),
                Text(
                  movies.title,
                  style: TextStyle(
                    color: ColorsResource.WHITE_COLOR,
                    fontWeight: FontWeight.w600,
                    fontSize: DimensionsResources.FONT_SIZE_2X_EXTRA_MEDIUM,
                  ),
                ),
                SizedBox(height: DimensionsResources.D_8.sp),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '${movies.releaseDate}\t|\t${movies.genres[0]}|${movies.rating}',
                    ),
                    Container(
                      width: DimensionsResources.D_100,
                      height: DimensionsResources.D_16.h,
                      color: Colors.red,
                      child: RatingBar.builder(
                        initialRating: DimensionsResources.D_3,
                        minRating: DimensionsResources.D_1,
                        direction: Axis.horizontal,
                        allowHalfRating: true,
                        itemCount: DimensionsResources.INT_5,
                        itemSize: DimensionsResources.D_16,
                        itemPadding: EdgeInsets.symmetric(
                          horizontal: DimensionsResources.D_2.w,
                        ),
                        itemBuilder:
                            (context, _) =>
                                Icon(Icons.star, color: Colors.amber),
                        onRatingUpdate: (rating) {
                          print(rating);
                        },
                      ),
                    ),
                  ],
                ),

                SizedBox(height: DimensionsResources.D_20.sp),
                Text(
                  StringResources.STR_SINOPSIS,
                  style: TextStyle(
                    color: ColorsResource.WHITE_COLOR,
                    fontWeight: FontWeight.w600,
                    fontSize: DimensionsResources.FONT_SIZE_SMALL,
                  ),
                ),
                SizedBox(height: DimensionsResources.D_8.sp),
                Text(movies.synopsis),
              ],
            );
          } else if (state is DetailLoading) {
            return Padding(
              padding: EdgeInsets.all(DimensionsResources.D_16.sp),
              child: Center(child: CircularProgressIndicator()),
            );
          } else {
            return const SizedBox.shrink();
          }
        },
      ),
    );
  }
}
