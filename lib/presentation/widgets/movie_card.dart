import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:task11/helper/constant/colors_resource.dart';
import 'package:task11/helper/constant/images_resource.dart';
import 'package:task11/presentation/router/route_constants.dart';

import '../../businessLogic/bloc/detailbloc/detailbloc_bloc.dart';
import '../../businessLogic/bloc/detailbloc/detailbloc_event.dart';
import '../../helper/constant/constants_resource.dart';
import '../../helper/constant/dimensions_resource.dart';

class MovieCard<T> extends StatelessWidget {
  final T movie;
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
    final id = (movie as dynamic).id;
    final title = (movie as dynamic).title;
    final posterPath = (movie as dynamic).posterPath;

    return SizedBox(
      width: width,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              color: ColorsResource.WHITE_COLOR,
              fontSize: DimensionsResources.FONT_SIZE_1X_EXTRA_SMALL,
              fontWeight: FontWeight.w500,
            ),
            maxLines: DimensionsResources.INT_1,
            overflow: TextOverflow.ellipsis,
          ),
          SizedBox(height: DimensionsResources.D_8.h),
          GestureDetector(
            onTap: () {
              context.push("$DETAIL_SCREEN_ROUTE?id=$id");
            },
            child: ClipRRect(
              borderRadius: BorderRadius.circular(DimensionsResources.D_8.h),
              child:
                  posterPath == null || posterPath.isEmpty
                      ? Image.asset(
                        ImageResource.IMAGE_NOT_AVAILABLE,
                        width: width,
                        height: height,
                        fit: BoxFit.cover,
                      )
                      : Image.network(
                        "${ConstantResources.IMAGE_URL}$posterPath",
                        width: width,
                        height: height,
                        fit: BoxFit.cover,
                      ),
            ),
          ),
        ],
      ),
    );
  }
}
