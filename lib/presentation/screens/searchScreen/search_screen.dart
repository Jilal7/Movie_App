import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:task11/helper/constant/colors_resource.dart';
import 'package:task11/helper/constant/dimensions_resource.dart';
import 'package:task11/helper/constant/strings_resource.dart';
import 'package:task11/presentation/router/route_constants.dart';

import '../../../businessLogic/bloc/homebloc/home_bloc.dart';
import '../../../helper/constant/images_resource.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreen();
}

class _SearchScreen extends State<SearchScreen> {
  @override
  void initState() {
    super.initState();
    context.read<HomeBloc>().add(LoadAllMoviesEvent());
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: ColorsResource.PRIMARY_COLOR,
        body: Column(
          children: [
            Container(
              width: DimensionsResources.D_343.w,
              height: DimensionsResources.D_52.h,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(
                  DimensionsResources.D_12.sp,
                ),
                color: ColorsResource.GREY,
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
                        ImageResource.ICON_LOCK,
                        width: DimensionsResources.D_24.w,
                        height: DimensionsResources.D_24.h,
                        colorFilter: ColorFilter.mode(
                          ColorsResource.WHITE_COLOR,
                          BlendMode.srcIn,
                        ),
                      ),
                    ),

                    // 🔽 Replace Text with TextField
                    Expanded(
                      child: TextField(
                        style: TextStyle(
                          color: ColorsResource.WHITE_COLOR,
                          fontSize: DimensionsResources.FONT_SIZE_MEDIUM.sp,
                        ),
                        cursorColor: ColorsResource.WHITE_COLOR,
                        decoration: InputDecoration(
                          hintText: StringResources.STR_HINT_SEARCH,
                          hintStyle: TextStyle(
                            color: ColorsResource.WHITE_COLOR,
                            fontSize:
                                DimensionsResources.FONT_SIZE_1X_EXTRA_SMALL.sp,
                          ),
                          border: InputBorder.none,
                          isDense: true,
                          contentPadding: EdgeInsets.symmetric(
                            vertical: DimensionsResources.D_12.h,
                            horizontal: DimensionsResources.D_8.w,
                          ),
                        ),
                        onChanged: (value) {
                          print("Searching: $value");
                        },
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

            SizedBox(height: DimensionsResources.D_30),
            BlocBuilder<HomeBloc, HomeState>(
              builder: (context, state) {
                if (state is HomeLoading) {
                  return Center(child: CircularProgressIndicator());
                } else if (state is HomeLoaded) {
                  final movies = state.popularMovies;

                  return Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          StringResources.STR_TOP_SEARCHES,
                          style: TextStyle(
                            color: ColorsResource.WHITE_COLOR,
                            fontSize: DimensionsResources.FONT_SIZE_MEDIUM.sp,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Expanded(
                          child: ListView.separated(
                            itemCount: movies.length,
                            itemBuilder: (context, index) {
                              final movie = movies[index];
                              return ListTile(
                                onTap: () {
                                  context.push(HOME_SCREEN_ROUTE);
                                },
                                leading: ClipRRect(
                                  child: Image.asset(
                                    movie.posterPath,
                                    width: DimensionsResources.D_60.w,
                                    height: DimensionsResources.D_70.h,
                                    fit: BoxFit.cover,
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
                                subtitle: Text('2021'),
                                trailing: Stack(
                                  alignment: Alignment.center,
                                  children: [
                                    Container(
                                      width: DimensionsResources.D_40,
                                      height: DimensionsResources.D_40,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(
                                          DimensionsResources.D_8.r,
                                        ),
                                        border: Border.all(
                                          color: ColorsResource.SECONDARY_COLOR,
                                        ),
                                      ),
                                    ),
                                    SvgPicture.asset(
                                      ImageResource.ICON_LOCK,
                                      width: DimensionsResources.D_24.w,
                                      height: DimensionsResources.D_24.h,
                                      colorFilter: ColorFilter.mode(
                                        ColorsResource.WHITE_COLOR,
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
                                  thickness: DimensionsResources.D_1,
                                ),
                          ),
                        ),
                      ],
                    ),
                  );
                }

                return const SizedBox.shrink();
              },
            ),
          ],
        ),
      ),
    );
  }
}
