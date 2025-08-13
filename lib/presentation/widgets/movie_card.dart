import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:task11/dataProvider/model/movie_model.dart';
import 'package:task11/helper/constant/colors_resource.dart';

import '../../helper/constant/dimensions_resource.dart';

class MovieCard extends StatelessWidget {
  final MovieModel movie;
  final double width;
  final double height;

  const MovieCard({
    Key? key,
    required this.movie,
    this.width = DimensionsResources.D_130,
    this.height = DimensionsResources.D_130,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            movie.title,
            style: TextStyle(
              color: ColorsResource.WHITE_COLOR,
              fontSize: DimensionsResources.FONT_SIZE_SMALL.sp,
              fontWeight: FontWeight.w500,
            ),
            maxLines: DimensionsResources.INT_1,
            overflow: TextOverflow.ellipsis,
          ),
          SizedBox(height: DimensionsResources.D_6.sp),
          ClipRRect(
            borderRadius: BorderRadius.circular(DimensionsResources.D_8.sp),
            child: Image.asset(
              movie.posterPath,
              width: width,
              height: height,
              fit: BoxFit.cover,
            ),
          ),
        ],
      ),
    );
  }
}
