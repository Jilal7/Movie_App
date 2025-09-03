import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:task11/helper/constant/colors_resource.dart';
import 'package:task11/helper/constant/constants_resource.dart';
import 'package:task11/helper/constant/dimensions_resource.dart';
import 'package:task11/helper/constant/strings_resource.dart';
import 'package:task11/presentation/router/route_constants.dart';

import '../../../businessLogic/bloc/favouritebloc/favorite_bloc.dart';
import '../../../businessLogic/bloc/favouritebloc/favorite_event.dart';
import '../../../businessLogic/bloc/favouritebloc/favorite_state.dart';
import '../../../helper/constant/images_resource.dart';

class FavouriteScreen extends StatefulWidget {
  const FavouriteScreen({super.key});

  @override
  State<FavouriteScreen> createState() => _FavouriteScreenState();
}

class _FavouriteScreenState extends State<FavouriteScreen> {
  @override
  void initState() {
    super.initState();
    context.read<FavoriteBloc>().add(LoadFavorites());
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: ColorsResource.PRIMARY_COLOR,
        body: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: DimensionsResources.D_16.sp,
          ),
          child: Column(
            children: [
              Padding(
                padding: EdgeInsets.only(top: DimensionsResources.D_12.sp),
                child: Container(
                  width: DimensionsResources.D_343.w,
                  height: DimensionsResources.D_52.h,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(
                      DimensionsResources.D_12.sp,
                    ),
                    color: ColorsResource.TOP_BAR_COLOR,
                  ),
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: DimensionsResources.D_14.sp,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        GestureDetector(
                          onTap: () => context.push(HOME_SCREEN_ROUTE),
                          child: SvgPicture.asset(
                            ImageResource.ICON_BACK,
                            width: DimensionsResources.D_24.w,
                            height: DimensionsResources.D_24.h,
                            colorFilter: ColorFilter.mode(
                              ColorsResource.WHITE_COLOR,
                              BlendMode.srcIn,
                            ),
                          ),
                        ),
                        Text(
                          StringResources.STR_FAVOURITE,
                          style: TextStyle(
                            color: ColorsResource.WHITE_COLOR,
                            fontSize: DimensionsResources.FONT_SIZE_MEDIUM.sp,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        SvgPicture.asset(
                          ImageResource.ICON_SELECTED_FAVOURITE,
                          width: DimensionsResources.D_24.w,
                          height: DimensionsResources.D_24.h,
                          colorFilter: ColorFilter.mode(
                            ColorsResource.WHITE_COLOR,
                            BlendMode.srcIn,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              SizedBox(height: DimensionsResources.D_30),
              BlocBuilder<FavoriteBloc, FavoriteState>(
                builder: (context, state) {
                  if (state is FavoriteLoading) {
                    return Center(child: CircularProgressIndicator());
                  } else if (state is FavoriteLoaded) {
                    final favorites = state.favorites;
                    if (favorites.isEmpty) {
                      return Center(
                        child: Text(
                          StringResources.STR_NO_FAVOURITE_YET,
                          style: TextStyle(
                            color: ColorsResource.WHITE_COLOR,
                            fontSize: DimensionsResources.FONT_SIZE_SMALL.sp,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      );
                    }
                    return Expanded(
                      child: ListView.separated(
                        padding: EdgeInsets.zero,
                        itemCount: favorites.length,
                        itemBuilder: (context, index) {
                          final movie = favorites[index];
                          return ListTile(
                            onTap: () {
                              context.push(
                                "$DETAIL_SCREEN_ROUTE?id=${movie.id}",
                              );
                            },
                            leading: ClipRRect(
                              child: Stack(
                                alignment: Alignment.center,
                                children: [
                                  Image.network(
                                    '${ConstantResources.IMAGE_URL}${movie.posterPath!}',
                                    width: DimensionsResources.D_60.w,
                                    height: DimensionsResources.D_70.h,
                                    fit: BoxFit.cover,
                                  ),
                                  SvgPicture.asset(
                                    ImageResource.ICON_PLAY,
                                    width: DimensionsResources.D_24.w,
                                    height: DimensionsResources.D_24.h,
                                  ),
                                ],
                              ),
                            ),
                            title: Text(
                              movie.title,
                              style: TextStyle(
                                color: ColorsResource.WHITE_COLOR,
                                fontSize:
                                    DimensionsResources.FONT_SIZE_SMALL.sp,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            subtitle: Text(movie.releaseDate),
                            trailing: PopupMenuButton<String>(
                              color: Colors.white,
                              elevation: DimensionsResources.D_6,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(
                                  DimensionsResources.D_12.r,
                                ),
                              ),

                              onSelected: (value) {
                                if (value ==
                                    ConstantResources.REMOVE_FAVOURITE) {
                                  context.read<FavoriteBloc>().add(
                                    ToggleFavorite(movie),
                                  );
                                }
                              },
                              itemBuilder:
                                  (context) => [
                                    PopupMenuItem(
                                      value: ConstantResources.REMOVE_FAVOURITE,
                                      padding: EdgeInsets.symmetric(
                                        horizontal: DimensionsResources.D_6.sp,
                                        vertical: DimensionsResources.D_6.sp,
                                      ),
                                      child: Row(
                                        children: [
                                          SizedBox(
                                            width: DimensionsResources.D_8,
                                          ),
                                          Text(
                                            StringResources
                                                .STR_REMOVE_FAVOURITE,
                                            style: TextStyle(
                                              color:
                                                  ColorsResource
                                                      .SECONDARY_COLOR,
                                              fontWeight: FontWeight.w500,
                                              fontSize:
                                                  DimensionsResources
                                                      .FONT_SIZE_SMALL
                                                      .sp,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                              child: SvgPicture.asset(
                                ImageResource.ICON_VERT,
                                width: DimensionsResources.D_24.w,
                                height: DimensionsResources.D_24.h,
                                colorFilter: ColorFilter.mode(
                                  ColorsResource.WHITE_COLOR,
                                  BlendMode.srcIn,
                                ),
                              ),
                            ),
                          );
                        },
                        separatorBuilder:
                            (context, index) => Divider(
                              color: ColorsResource.DIVIDER_COLOR,
                              thickness: DimensionsResources.D_1,
                            ),
                      ),
                    );
                  } else if (state is FavoriteError) {
                    return Center(child: Text(state.message));
                  }
                  return const SizedBox.shrink();
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
