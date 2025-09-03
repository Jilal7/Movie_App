import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:readmore/readmore.dart';
import 'package:task11/businessLogic/bloc/detailbloc/detailbloc_bloc.dart';
import 'package:task11/businessLogic/bloc/detailbloc/detailbloc_event.dart';
import 'package:task11/dataProvider/model/related_movie_model.dart';
import 'package:task11/helper/constant/colors_resource.dart';
import 'package:task11/helper/constant/dimensions_resource.dart';
import 'package:task11/helper/constant/strings_resource.dart';
import 'package:task11/helper/extention/int_extention.dart';
import 'package:task11/helper/extention/string_extention.dart';
import 'package:task11/helper/util/app_utils.dart';
import 'package:task11/presentation/router/route_constants.dart';
import 'package:task11/presentation/widgets/custom_button.dart';
import '../../../businessLogic/bloc/detailbloc/detailbloc_state.dart';
import '../../../businessLogic/bloc/favouritebloc/favorite_bloc.dart';
import '../../../businessLogic/bloc/favouritebloc/favorite_event.dart';
import '../../../businessLogic/bloc/favouritebloc/favorite_state.dart';
import '../../../helper/constant/constants_resource.dart';
import '../../../helper/constant/images_resource.dart';
import '../../widgets/movie_section_grid.dart';

class DetailScreen extends StatefulWidget {
  final int? movieId;

  const DetailScreen({super.key, this.movieId});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  @override
  void initState() {
    super.initState();
    if (widget.movieId != null) {
      context.read<DetailBloc>().add(ShowLoader(widget.movieId!));
      context.read<FavoriteBloc>().add(LoadFavorites());
    }
  }

  @override
  Widget build(BuildContext context) {
    final bloc = BlocProvider.of<DetailBloc>(context);
    return Scaffold(
      backgroundColor: ColorsResource.PRIMARY_COLOR,
      body: BlocBuilder<DetailBloc, DetailState>(
        bloc: bloc,
        builder: (context, state) {
          if (state is DetailTempLoading || state is DetailLoading) {
            return Center(
              child: CircularProgressIndicator(
                color: ColorsResource.SECONDARY_COLOR,
              ),
            );
          } else if (state is DetailLoaded) {
            final movies = state.movie;
            final castList = state.cast;
            final genres = state.movie.genres;
            return SingleChildScrollView(
              scrollDirection: Axis.vertical,
              child: Column(
                children: [
                  Stack(
                    children: [
                      SizedBox(
                        width: DimensionsResources.D_375.w,
                        height: DimensionsResources.D_472.h,
                        child: Image.network(
                          "${ConstantResources.IMAGE_URL}${movies.posterPath}",
                          fit: BoxFit.cover,
                        ),
                      ),
                      Positioned(
                        left: DimensionsResources.D_16.sp,
                        right: DimensionsResources.D_16.sp,
                        top: DimensionsResources.D_56.sp,
                        child: Row(
                          children: [
                            GestureDetector(
                              onTap: () {
                                context.push(HOME_SCREEN_ROUTE);
                              },
                              child: Container(
                                width: DimensionsResources.D_36.w,
                                height: DimensionsResources.D_36.w,
                                decoration: BoxDecoration(
                                  color: ColorsResource.WHITE_COLOR,
                                  borderRadius: BorderRadius.circular(
                                    DimensionsResources.D_18.r,
                                  ),
                                ),
                                child: Center(
                                  child: SvgPicture.asset(
                                    ImageResource.ICON_BACK,
                                    width: DimensionsResources.D_24.w,
                                    height: DimensionsResources.D_24.h,
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(width: DimensionsResources.D_227.w),
                            BlocBuilder<FavoriteBloc, FavoriteState>(
                              builder: (context, favState) {
                                final detailState =
                                    context.watch<DetailBloc>().state;

                                if (detailState is! DetailLoaded) {
                                  return const SizedBox.shrink();
                                }
                                final movie = detailState.movie;
                                final isFav =
                                    favState is FavoriteLoaded &&
                                    favState.favorites.any(
                                      (m) => m.id == movie.id,
                                    );

                                return GestureDetector(
                                  onTap: () {
                                    context.read<FavoriteBloc>().add(
                                      ToggleFavorite(movie),
                                    );
                                  },
                                  child: SvgPicture.asset(
                                    ImageResource.ICON_SELECTED_FAVOURITE,
                                    width: DimensionsResources.D_24.w,
                                    height: DimensionsResources.D_24.h,
                                    colorFilter: ColorFilter.mode(
                                      isFav
                                          ? ColorsResource.SECONDARY_COLOR
                                          : ColorsResource.WHITE_COLOR,
                                      BlendMode.srcIn,
                                    ),
                                  ),
                                );
                              },
                            ),

                            SizedBox(width: DimensionsResources.D_8.w),
                            Image.asset(
                              ImageResource.IMAGE_USER_PROFILE,
                              width: DimensionsResources.D_40.sp,
                              height: DimensionsResources.D_40.sp,
                            ),
                          ],
                        ),
                      ),

                      Positioned.fill(
                        child: Align(
                          alignment: Alignment.center,
                          child: Column(
                            mainAxisSize: MainAxisSize.min,

                            children: [
                              SvgPicture.asset(
                                ImageResource.ICON_PLAY,
                                width: DimensionsResources.D_80.w,
                                height: DimensionsResources.D_80.h,
                              ),
                              SizedBox(height: DimensionsResources.D_10.h),
                              Text(
                                StringResources.STR_PLAY_TRAILER,
                                style: TextStyle(
                                  color: ColorsResource.WHITE_COLOR,
                                  fontSize:
                                      DimensionsResources.FONT_SIZE_SMALL.sp,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  Divider(
                    color: ColorsResource.DETAIL_DIVIDER_COLOR,
                    thickness: DimensionsResources.D_1,
                    height: DimensionsResources.D_0,
                  ),

                  Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: DimensionsResources.D_16.sp,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: DimensionsResources.D_15.sp),
                        Text(
                          movies.title,
                          style: TextStyle(
                            color: ColorsResource.WHITE_COLOR,
                            fontWeight: FontWeight.w600,
                            fontSize:
                                DimensionsResources.FONT_SIZE_2X_EXTRA_MEDIUM,
                          ),
                        ),
                        SizedBox(height: DimensionsResources.D_8.sp),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              '${movies.releaseDate.toYearOnly()}\t|\t${genres[DimensionsResources.INT_0].name}\t|\t${movies.runtime.toRuntimeString()}',
                              style: TextStyle(
                                color: ColorsResource.DARK_GREY,
                                fontWeight: FontWeight.w400,
                                fontSize:
                                    DimensionsResources
                                        .FONT_SIZE_1X_EXTRA_SMALL,
                              ),
                            ),
                            SvgPicture.asset(
                              ImageResource.ICON_WATCH,
                              width: DimensionsResources.D_16.w,
                              height: DimensionsResources.D_16.h,
                              colorFilter: ColorFilter.mode(
                                ColorsResource.DARK_GREY,
                                BlendMode.srcIn,
                              ),
                            ),

                            SizedBox(
                              width: DimensionsResources.D_100,
                              height: DimensionsResources.D_16.h,
                              child: RatingBar.builder(
                                initialRating: (movies.voteAverage /
                                        DimensionsResources.D_2)
                                    .clamp(
                                      DimensionsResources.D_0,
                                      DimensionsResources.D_5,
                                    ),
                                minRating: DimensionsResources.D_1,
                                direction: Axis.horizontal,
                                allowHalfRating: true,
                                itemCount: DimensionsResources.INT_5,
                                itemSize: DimensionsResources.D_16,
                                unratedColor: ColorsResource.GREY,
                                itemPadding: EdgeInsets.symmetric(
                                  horizontal: DimensionsResources.D_1.w,
                                ),
                                itemBuilder:
                                    (context, _) => SvgPicture.asset(
                                      ImageResource.ICON_STAR,
                                      width: DimensionsResources.D_16.w,
                                      height: DimensionsResources.D_16.h,
                                      colorFilter: ColorFilter.mode(
                                        ColorsResource.AMBER_COLOR,
                                        BlendMode.srcIn,
                                      ),
                                    ),
                                onRatingUpdate: (rating) {
                                  AppUtils.printMessage(rating.toString());
                                },
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: DimensionsResources.D_20.h),
                        Text(
                          StringResources.STR_SINOPSIS,
                          style: TextStyle(
                            color: ColorsResource.WHITE_COLOR,
                            fontWeight: FontWeight.w600,
                            fontSize: DimensionsResources.FONT_SIZE_SMALL,
                          ),
                        ),
                        SizedBox(height: DimensionsResources.D_8.h),
                        ReadMoreText(
                          movies.overview,
                          trimCollapsedText: StringResources.STR_READ_MORE,
                          trimExpandedText: StringResources.STR_READ_LESS,
                          style: TextStyle(
                            color: ColorsResource.DARK_GREY,
                            fontWeight: FontWeight.w400,
                            fontSize:
                                DimensionsResources.FONT_SIZE_1X_EXTRA_SMALL,
                          ),
                          moreStyle: TextStyle(
                            color: ColorsResource.SECONDARY_COLOR,
                          ),
                          lessStyle: TextStyle(
                            color: ColorsResource.SECONDARY_COLOR,
                          ),
                        ),

                        SizedBox(height: DimensionsResources.D_20.h),
                        Text(
                          StringResources.STR_CAST,
                          style: TextStyle(
                            color: ColorsResource.WHITE_COLOR,
                            fontWeight: FontWeight.w600,
                            fontSize: DimensionsResources.FONT_SIZE_SMALL,
                          ),
                        ),
                        SizedBox(height: DimensionsResources.D_8.h),
                        SizedBox(
                          height: DimensionsResources.D_150.h,
                          child: ListView.separated(
                            scrollDirection: Axis.horizontal,
                            itemCount: castList.length,
                            separatorBuilder:
                                (context, index) =>
                                    SizedBox(width: DimensionsResources.D_12.w),
                            itemBuilder: (context, index) {
                              final actor = castList[index];
                              return Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    actor.knownForDepartment,
                                    style: TextStyle(
                                      color: ColorsResource.WHITE_COLOR,
                                      fontWeight: FontWeight.w400,
                                      fontSize:
                                          DimensionsResources
                                              .FONT_SIZE_1X_EXTRA_SMALL,
                                    ),
                                    textAlign: TextAlign.center,
                                  ),
                                  SizedBox(height: DimensionsResources.D_6.h),

                                  ClipRRect(
                                    child:
                                        actor.profilePath == null
                                            ? Image.asset(
                                              ImageResource.IMAGE_NOT_AVAILABLE,
                                              width: DimensionsResources.D_72.w,
                                              height:
                                                  DimensionsResources.D_72.h,
                                              fit: BoxFit.cover,
                                            )
                                            : Image.network(
                                              "${ConstantResources.IMAGE_URL}${actor.profilePath}",
                                              width: DimensionsResources.D_72.w,
                                              height:
                                                  DimensionsResources.D_72.h,
                                              fit: BoxFit.cover,
                                            ),
                                  ),
                                  SizedBox(height: DimensionsResources.D_6.h),
                                  SizedBox(
                                    width: DimensionsResources.D_72.w,
                                    child: Text(
                                      actor.name,
                                      style: TextStyle(
                                        color: ColorsResource.WHITE_COLOR,
                                        fontWeight: FontWeight.w400,
                                        fontSize:
                                            DimensionsResources
                                                .FONT_SIZE_1X_EXTRA_SMALL,
                                      ),
                                      textAlign: TextAlign.center,
                                      maxLines: DimensionsResources.INT_2,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                ],
                              );
                            },
                          ),
                        ),
                        SizedBox(height: DimensionsResources.D_20.h),
                        CustomButton(
                          onClick: () {},
                          text: StringResources.STR_WATCH_NOW,
                          isIcon: ImageResource.ICON_PLAY,
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: DimensionsResources.D_20.h),
                  MovieSectionGrid<RelatedMovieModel>(
                    title: StringResources.STR_RELATED_MOVIE,
                    movies: state.relatedMovies,
                    fontWeight: FontWeight.w600,
                    fontSize: DimensionsResources.FONT_SIZE_SMALL,
                  ),
                ],
              ),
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
