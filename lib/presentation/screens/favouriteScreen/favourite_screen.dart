import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:task11/helper/constant/colors_resource.dart';
import 'package:task11/helper/constant/dimensions_resource.dart';

import '../../../businessLogic/bloc/favouritebloc/favorite_bloc.dart';
import '../../../businessLogic/bloc/favouritebloc/favorite_event.dart';
import '../../../businessLogic/bloc/favouritebloc/favorite_state.dart';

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
    return Scaffold(
      backgroundColor: ColorsResource.PRIMARY_COLOR,
      appBar: AppBar(title: Text("My Favourites")),
      body: BlocBuilder<FavoriteBloc, FavoriteState>(
        builder: (context, state) {
          if (state is FavoriteLoading) {
            return Center(child: CircularProgressIndicator());
          } else if (state is FavoriteLoaded) {
            final favorites = state.favorites;
            if (favorites.isEmpty) {
              return Center(child: Text("No favorites yet"));
            }
            return ListView.builder(
              itemCount: favorites.length,
              itemBuilder: (context, index) {
                final movie = favorites[index];
                return Container(
                  width: DimensionsResources.D_375.w,
                  height: DimensionsResources.D_375.h,
                  child: ListTile(
                    leading: Container(
                      width: DimensionsResources.D_130,
                      height: DimensionsResources.D_130,
                      child: Image.asset(movie.posterUrl, fit: BoxFit.cover),
                    ),
                    title: Text(movie.title),
                    subtitle: Text(movie.releaseDate),
                  ),
                );
              },
            );
          } else if (state is FavoriteError) {
            return Center(child: Text(state.message));
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }
}
