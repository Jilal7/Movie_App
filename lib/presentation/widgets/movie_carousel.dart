import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:task11/businessLogic/homebloc/home_bloc.dart';
import 'package:task11/helper/constant/dimention_resources.dart';
import 'package:task11/helper/theme/fonts_family.dart';

import '../../helper/constant/colors_resource.dart';

class MovieCarousel extends StatelessWidget {
  const MovieCarousel({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeBloc,HomeState>(
        bloc: BlocProvider.of<HomeBloc>(context),
        builder: (context,state){
         if(state is HomeLoaded){
           final movies=state.movies;
           return SizedBox(
             height: DimensionsResources.D_472.h,
             child: PageView.builder(
                 itemCount: movies.length,
                 itemBuilder: (context,index){
                   final movie=movies[index];
                   return Stack(
                     children: [
                   Image.asset(
                   movie.backdropPath,
                     width: double.infinity,
                     height: DimensionsResources.D_472.h,
                     fit: BoxFit.cover,
                   ),
                   Container(
                   height: 320,
                   decoration: BoxDecoration(
                   gradient: LinearGradient(
                   colors: [Colors.black.withOpacity(0.85), Colors.transparent],
                   begin: Alignment.bottomCenter,
                   end: Alignment.topCenter,
                   ),
                   ),
                   ),
                   Positioned(
                   left: DimensionsResources.D_16.sp,
                   bottom: DimensionsResources.D_40.sp,
                   child: Column(
                   crossAxisAlignment: CrossAxisAlignment.start,
                   children: [
                   Text(movie.title,
                   style:  TextStyle(fontFamily:AppFontFamily.FontFamily_Poppins,color: ColorsResource.White_Color, fontSize: DimensionsResources.FONT_SIZE_2X_EXTRA_MEDIUM, fontWeight: FontWeight.w600)),
                   SizedBox(
                   width: DimensionsResources.D_343.h,
                   child: Text(
                   movie.overview,
                   maxLines: 2,
                   overflow: TextOverflow.clip,
                   style: TextStyle(fontFamily: AppFontFamily.FontFamily_Poppins,color: ColorsResource.White_Color, fontSize: DimensionsResources.FONT_SIZE_1X_EXTRA_SMALL,fontWeight: FontWeight.w400),
                   ),
                   )
                   ],
                   ),
                   )
                   ]
                   );
                 }),
           );
         }
         else if (state is HomeLoading) {
           return const SizedBox(
             height: 320,
             child: Center(child: CircularProgressIndicator()),
           );
         } else {
           return const SizedBox.shrink();
         }



        });
  }
}
