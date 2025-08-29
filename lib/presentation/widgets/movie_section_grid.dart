import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../helper/constant/colors_resource.dart';
import '../../helper/constant/dimensions_resource.dart';
import '../widgets/movie_card.dart';

class MovieSectionGrid<T> extends StatelessWidget {
  final String title;
  final List<T> movies;
  final bool isLoading;
  final double? fontSize;
  final FontWeight? fontWeight;

  const MovieSectionGrid({
    super.key,
    required this.title,
    required this.movies,
    this.isLoading = false,
    this.fontSize,
    this.fontWeight,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: DimensionsResources.D_16.sp),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              color: ColorsResource.WHITE_COLOR,
              fontSize:
                  fontSize ?? DimensionsResources.FONT_SIZE_2X_EXTRA_MEDIUM,
              fontWeight: fontWeight ?? FontWeight.w500,
            ),
          ),
          SizedBox(height: DimensionsResources.D_10.h),
          isLoading
              ? Center(child: CircularProgressIndicator())
              : GridView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemCount: movies.length,
                padding: EdgeInsets.zero,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: DimensionsResources.INT_3,
                  mainAxisExtent: DimensionsResources.D_150,
                  crossAxisSpacing: DimensionsResources.D_21.sp,
                ),
                itemBuilder: (context, index) {
                  return MovieCard<T>(
                    movie: movies[index],
                    width: DimensionsResources.D_100,
                    height: DimensionsResources.D_100,
                  );
                },
              ),
        ],
      ),
    );
  }
}
