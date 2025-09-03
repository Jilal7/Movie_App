import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task11/businessLogic/bloc/searchbloc/search_bloc.dart';

import '../../../businessLogic/bloc/bottom_nav_bloc/bottom_nav_cubit.dart';
import '../../../businessLogic/bloc/favouritebloc/favorite_bloc.dart';
import '../../../businessLogic/bloc/genresbloc/genres_bloc.dart';
import '../../../dataProvider/network/network_api_client.dart';
import '../../../dataProvider/network/network_interceptor.dart';
import '../../../helper/constant/colors_resource.dart';
import '../../../repository/data_manager.dart';
import '../../../repository/favourite_repository.dart';
import '../../widgets/bottom_navigation_bar.dart';
import '../favouriteScreen/favourite_screen.dart';
import '../genresScreen/genres_screen.dart';
import '../homeScreen/home_screen.dart';
import '../searchScreen/search_screen.dart';

class BottomNavScreen extends StatelessWidget {
  BottomNavScreen({super.key});

  final dio = Dio()..interceptors.add(NetworkInterceptor());

  late final dataManager = DataManager(networkApiClient: NetworkApiClient(dio));

  @override
  Widget build(BuildContext context) {
    final List<Widget> screens = [
      const HomeScreen(),
      BlocProvider(
        create: (_) => FavoriteBloc(repository: FavoriteRepository()),
        child: const FavouriteScreen(),
      ),
      BlocProvider(
        create: (_) => SearchBloc(dataManager: dataManager),
        child: const SearchScreen(),
      ),
      BlocProvider(create: (_) => GenreBloc(), child: const GenresScreen()),
    ];

    return BlocBuilder<BottomNavCubit, int>(
      builder: (context, selectedIndex) {
        return Scaffold(
          backgroundColor: ColorsResource.PRIMARY_COLOR,
          body: screens[selectedIndex],
          bottomNavigationBar: const AppBottomBar(),
        );
      },
    );
  }
}
