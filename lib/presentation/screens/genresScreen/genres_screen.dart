import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:task11/businessLogic/bloc/genresbloc/genres_bloc.dart';
import 'package:task11/businessLogic/bloc/genresbloc/genres_event.dart';
import 'package:task11/businessLogic/bloc/genresbloc/genres_state.dart';
import 'package:task11/helper/constant/dimensions_resource.dart';
import 'package:task11/presentation/widgets/custom_button.dart';

import '../../../businessLogic/bloc/homebloc/home_bloc.dart';
import '../../../helper/constant/colors_resource.dart';
import '../../../helper/constant/images_resource.dart';
import '../../../helper/constant/strings_resource.dart';
import '../../router/route_constants.dart';

class GenresScreen extends StatelessWidget {
  const GenresScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: ColorsResource.PRIMARY_COLOR,
        body: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: DimensionsResources.D_16.sp,
          ),
          child: BlocBuilder<GenreBloc, GenreState>(
            builder: (context, state) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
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
                            SizedBox(width: DimensionsResources.D_106.w),
                            Text(
                              StringResources.STR_GENRES_TITLE,
                              style: TextStyle(
                                color: ColorsResource.WHITE_COLOR,
                                fontSize:
                                    DimensionsResources.FONT_SIZE_MEDIUM.sp,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: DimensionsResources.D_10.h),
                  Expanded(
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            StringResources.STR_SORT_BY,
                            style: TextStyle(
                              color: ColorsResource.WHITE_COLOR,
                              fontSize: DimensionsResources.FONT_SIZE_MEDIUM.sp,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          SizedBox(height: DimensionsResources.D_16.h),
                          Column(
                            children:
                                [
                                  StringResources.STR_MOST_RELEVANT,
                                  StringResources.STR_MOST_POPULAR,
                                  StringResources.STR_MOST_RECENT,
                                ].map((sort) {
                                  final isSelected = state.selectedSort
                                      .contains(sort);

                                  return Padding(
                                    padding: EdgeInsets.only(
                                      bottom: DimensionsResources.D_16.sp,
                                    ),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      children: [
                                        Transform.scale(
                                          scale: DimensionsResources.D_1_4,
                                          child: Checkbox(
                                            value: isSelected,
                                            onChanged:
                                                (value) => context
                                                    .read<GenreBloc>()
                                                    .add(ChangeSortEvent(sort)),
                                            materialTapTargetSize:
                                                MaterialTapTargetSize
                                                    .shrinkWrap,
                                            visualDensity:
                                                VisualDensity.compact,
                                            activeColor:
                                                ColorsResource.SECONDARY_COLOR,
                                            checkColor:
                                                ColorsResource.PRIMARY_COLOR,
                                            fillColor:
                                                WidgetStateProperty.resolveWith(
                                                  (states) {
                                                    if (states.contains(
                                                      WidgetState.selected,
                                                    )) {
                                                      return ColorsResource
                                                          .SECONDARY_COLOR;
                                                    }
                                                    return ColorsResource
                                                        .DARK_GREY;
                                                  },
                                                ),
                                            shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(
                                                    DimensionsResources.D_10.r,
                                                  ),
                                              side: BorderSide.none,
                                            ),
                                            side: BorderSide(
                                              color: Colors.transparent,
                                            ),
                                          ),
                                        ),
                                        SizedBox(
                                          width: DimensionsResources.D_12.sp,
                                        ),

                                        Text(
                                          sort,
                                          style: const TextStyle(
                                            color: ColorsResource.WHITE_COLOR,
                                            fontSize:
                                                DimensionsResources
                                                    .FONT_SIZE_MEDIUM,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                      ],
                                    ),
                                  );
                                }).toList(),
                          ),
                          const Divider(
                            color: ColorsResource.DARK_GREY,
                            thickness: DimensionsResources.D_2,
                          ),
                          SizedBox(height: DimensionsResources.D_20.h),
                          Text(
                            StringResources.STR_GENRES,
                            style: TextStyle(
                              color: ColorsResource.WHITE_COLOR,
                              fontSize: DimensionsResources.FONT_SIZE_MEDIUM,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          SizedBox(height: DimensionsResources.D_16.h),
                          Column(
                            children: [
                              GridView.count(
                                padding: EdgeInsets.zero,

                                crossAxisCount: DimensionsResources.INT_2,
                                childAspectRatio: DimensionsResources.D_4,
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                children:
                                    state.genres.keys.map((genre) {
                                      return GestureDetector(
                                        onTap: () {
                                          context.read<GenreBloc>().add(
                                            ToggleGenreEvent(genre),
                                          );
                                        },
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.start,
                                          children: [
                                            Transform.scale(
                                              scale: DimensionsResources.D_1_4,
                                              child: Checkbox(
                                                value:
                                                    state.genres[genre] ??
                                                    false,
                                                onChanged: (_) {
                                                  context.read<GenreBloc>().add(
                                                    ToggleGenreEvent(genre),
                                                  );
                                                },
                                                materialTapTargetSize:
                                                    MaterialTapTargetSize
                                                        .shrinkWrap,
                                                visualDensity:
                                                    VisualDensity.compact,
                                                checkColor:
                                                    ColorsResource
                                                        .PRIMARY_COLOR,
                                                shape: RoundedRectangleBorder(
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                        DimensionsResources
                                                            .D_10
                                                            .r,
                                                      ),
                                                  side: BorderSide.none,
                                                ),
                                                side: BorderSide(
                                                  color: Colors.transparent,
                                                ),
                                                fillColor:
                                                    WidgetStateProperty.resolveWith(
                                                      (states) {
                                                        if (states.contains(
                                                          WidgetState.selected,
                                                        )) {
                                                          return ColorsResource
                                                              .SECONDARY_COLOR;
                                                        }
                                                        return ColorsResource
                                                            .DARK_GREY;
                                                      },
                                                    ),
                                              ),
                                            ),
                                            SizedBox(
                                              width: DimensionsResources.D_12.w,
                                            ),
                                            Text(
                                              genre,
                                              style: const TextStyle(
                                                color:
                                                    ColorsResource.WHITE_COLOR,
                                                fontSize:
                                                    DimensionsResources
                                                        .FONT_SIZE_MEDIUM,
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                          ],
                                        ),
                                      );
                                    }).toList(),
                              ),
                              SizedBox(height: DimensionsResources.D_20.h),
                              CustomButton(
                                onClick: () {},
                                text: StringResources.SRR_APPLY_SETTING,
                                textColor: ColorsResource.PRIMARY_COLOR,
                              ),
                              SizedBox(height: DimensionsResources.D_20.h),
                              BlocBuilder<HomeBloc, HomeState>(
                                builder: (context, state) {
                                  if (state is HomeLoading) {
                                    return Center(
                                      child: CircularProgressIndicator(),
                                    );
                                  } else if (state is HomeLoaded) {
                                    final movies = state.popularMovies;
                                    return Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        ListView.separated(
                                          shrinkWrap: true,
                                          physics:
                                              NeverScrollableScrollPhysics(),
                                          itemCount: movies.length,
                                          itemBuilder: (context, index) {
                                            final movie = movies[index];
                                            return ListTile(
                                              onTap: () {
                                                context.push(
                                                  DETAIL_SCREEN_ROUTE,
                                                );
                                              },
                                              contentPadding: EdgeInsets.zero,
                                              leading: ClipRRect(
                                                child: Image.asset(
                                                  movie.posterPath,
                                                  width:
                                                      DimensionsResources
                                                          .D_60
                                                          .w,
                                                  height:
                                                      DimensionsResources
                                                          .D_70
                                                          .h,
                                                  fit: BoxFit.cover,
                                                ),
                                              ),
                                              title: Text(
                                                movie.title,
                                                style: TextStyle(
                                                  color:
                                                      ColorsResource
                                                          .WHITE_COLOR,
                                                  fontSize:
                                                      DimensionsResources
                                                          .FONT_SIZE_SMALL
                                                          .sp,
                                                  fontWeight: FontWeight.w600,
                                                ),
                                              ),
                                              subtitle: Text(
                                                movie.releaseDate,
                                                style: TextStyle(
                                                  color:
                                                      ColorsResource.DARK_GREY,
                                                  fontSize:
                                                      DimensionsResources
                                                          .FONT_SIZE_1X_EXTRA_SMALL
                                                          .sp,
                                                  fontWeight: FontWeight.w500,
                                                ),
                                              ),
                                              trailing: Stack(
                                                alignment: Alignment.center,
                                                children: [
                                                  Container(
                                                    width:
                                                        DimensionsResources
                                                            .D_40
                                                            .w,
                                                    height:
                                                        DimensionsResources
                                                            .D_40
                                                            .h,
                                                    decoration: BoxDecoration(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                            DimensionsResources
                                                                .D_8
                                                                .r,
                                                          ),
                                                      border: Border.all(
                                                        color:
                                                            ColorsResource
                                                                .SECONDARY_COLOR,
                                                        width:
                                                            DimensionsResources
                                                                .D_2
                                                                .w,
                                                      ),
                                                    ),
                                                  ),
                                                  SvgPicture.asset(
                                                    ImageResource.ICON_PLAY,
                                                    width:
                                                        DimensionsResources
                                                            .D_24
                                                            .w,
                                                    height:
                                                        DimensionsResources
                                                            .D_24
                                                            .h,
                                                    colorFilter:
                                                        ColorFilter.mode(
                                                          ColorsResource
                                                              .WHITE_COLOR,
                                                          BlendMode.srcIn,
                                                        ),
                                                  ),
                                                ],
                                              ),
                                            );
                                          },
                                          separatorBuilder:
                                              (context, index) => Divider(
                                                color: ColorsResource.DARK_GREY,
                                                thickness:
                                                    DimensionsResources.D_1,
                                              ),
                                        ),
                                      ],
                                    );
                                  }
                                  return const SizedBox.shrink();
                                },
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
