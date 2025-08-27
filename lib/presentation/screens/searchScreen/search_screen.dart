import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:task11/businessLogic/bloc/searchbloc/search_bloc.dart';
import 'package:task11/businessLogic/bloc/searchbloc/search_state.dart';
import 'package:task11/helper/constant/colors_resource.dart';
import 'package:task11/helper/constant/dimensions_resource.dart';
import 'package:task11/helper/constant/strings_resource.dart';
import 'package:task11/presentation/router/route_constants.dart';

import '../../../businessLogic/bloc/homebloc/home_bloc.dart';
import '../../../businessLogic/bloc/searchbloc/search_event.dart';
import '../../../helper/constant/images_resource.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreen();
}

class _SearchScreen extends State<SearchScreen> {
  final TextEditingController _controller = TextEditingController();

  @override
  void initState() {
    super.initState();
    context.read<HomeBloc>().add(LoadAllMoviesEvent());
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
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
                    color: ColorsResource.SEARCH_BAR_COLOR,
                  ),
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: DimensionsResources.D_14.sp,
                    ),
                    child: Row(
                      children: [
                        SvgPicture.asset(
                          ImageResource.ICON_UNSELECTED_SEARCH,
                          width: DimensionsResources.D_24.w,
                          height: DimensionsResources.D_24.h,
                          colorFilter: ColorFilter.mode(
                            ColorsResource.WHITE_COLOR,
                            BlendMode.srcIn,
                          ),
                        ),

                        Expanded(
                          child: BlocBuilder<SearchBloc, SearchState>(
                            builder: (context, state) {
                              return TextField(
                                controller: _controller,
                                style: TextStyle(
                                  color: ColorsResource.WHITE_COLOR,
                                  fontSize:
                                      DimensionsResources.FONT_SIZE_SMALL.sp,
                                  fontWeight: FontWeight.w500,
                                ),
                                cursorColor: ColorsResource.WHITE_COLOR,
                                decoration: InputDecoration(
                                  hintText: StringResources.STR_HINT_SEARCH,
                                  hintStyle: TextStyle(
                                    color: ColorsResource.WHITE_COLOR,
                                    fontSize:
                                        DimensionsResources
                                            .FONT_SIZE_1X_EXTRA_SMALL
                                            .sp,
                                    fontWeight: FontWeight.w400,
                                  ),
                                  border: InputBorder.none,
                                  isDense: true,
                                  contentPadding: EdgeInsets.symmetric(
                                    vertical: DimensionsResources.D_12.h,
                                    horizontal: DimensionsResources.D_8.w,
                                  ),
                                  suffixIcon:
                                      _controller.text.isNotEmpty
                                          ? GestureDetector(
                                            onTap: () {
                                              _controller.clear();
                                              context.read<SearchBloc>().add(
                                                ClearSearch(),
                                              );
                                            },
                                            child: SizedBox(
                                              width: DimensionsResources.D_24.w,
                                              height:
                                                  DimensionsResources.D_24.h,
                                              child: SvgPicture.asset(
                                                ImageResource.ICON_CROSS,
                                                width:
                                                    DimensionsResources.D_14.w,
                                                height:
                                                    DimensionsResources.D_14.h,
                                                colorFilter: ColorFilter.mode(
                                                  ColorsResource.WHITE_COLOR,
                                                  BlendMode.srcIn,
                                                ),
                                              ),
                                            ),
                                          )
                                          : null,
                                  suffixIconConstraints: BoxConstraints(
                                    minWidth: DimensionsResources.D_24.w,
                                    minHeight: DimensionsResources.D_24.h,
                                    maxWidth: DimensionsResources.D_24.w,
                                    maxHeight: DimensionsResources.D_24.h,
                                  ),
                                ),
                                onChanged: (value) async {
                                  final response =
                                      await context
                                          .read<HomeBloc>()
                                          .dataManager
                                          .getMovies();
                                  context.read<SearchBloc>().add(
                                    SearchMovies(value, response.popular),
                                  );
                                },
                              );
                            },
                          ),
                        ),
                        SizedBox(width: DimensionsResources.D_12.w),
                        SvgPicture.asset(
                          ImageResource.ICON_RECORDER,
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

              SizedBox(height: DimensionsResources.D_10),
              BlocBuilder<HomeBloc, HomeState>(
                builder: (context, state) {
                  if (state is HomeLoading) {
                    return Center(child: CircularProgressIndicator());
                  } else if (state is HomeLoaded) {
                    return BlocBuilder<SearchBloc, SearchState>(
                      builder: (context, searchState) {
                        final movies =
                            (searchState is SearchLoaded &&
                                    _controller.text.isNotEmpty)
                                ? searchState.filteredMovies
                                : state.popularMovies;
                        return Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                _controller.text.isEmpty
                                    ? StringResources.STR_TOP_SEARCHES
                                    : StringResources.STR_RESULT,
                                style: TextStyle(
                                  color: ColorsResource.WHITE_COLOR,
                                  fontSize:
                                      DimensionsResources.FONT_SIZE_MEDIUM.sp,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              SizedBox(
                                height:
                                    _controller.text.isEmpty
                                        ? DimensionsResources.D_10.h
                                        : DimensionsResources.D_20.h,
                              ),

                              Expanded(
                                child: ListView.separated(
                                  itemCount: movies.length,
                                  itemBuilder: (context, index) {
                                    final movie = movies[index];
                                    return ListTile(
                                      contentPadding: EdgeInsets.zero,
                                      onTap:
                                          () =>
                                              context.push(Genres_SCREEN_ROUTE),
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
                                              DimensionsResources
                                                  .FONT_SIZE_SMALL
                                                  .sp,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                      subtitle: Text(
                                        movie.releaseDate,
                                        style: TextStyle(
                                          color: ColorsResource.DARK_GREY,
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
                                            width: DimensionsResources.D_40.w,
                                            height: DimensionsResources.D_40.h,
                                            decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(
                                                    DimensionsResources.D_8.r,
                                                  ),
                                              border: Border.all(
                                                color:
                                                    ColorsResource
                                                        .SECONDARY_COLOR,
                                                width:
                                                    DimensionsResources.D_2.w,
                                              ),
                                            ),
                                          ),
                                          SvgPicture.asset(
                                            ImageResource.ICON_PLAY,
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
                      },
                    );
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
