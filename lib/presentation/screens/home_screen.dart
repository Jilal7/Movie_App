import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task11/businessLogic/homebloc/home_bloc.dart';

import '../repository/movie_repository.dart';
import '../widgets/movie_carousel.dart';
import '../widgets/movie_section_grid.dart';
import '../widgets/movie_section_horizontal.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
        providers: [
        BlocProvider(
        create: (_) => HomeBloc(movieRepository: MovieRepository())..add(LoadMoviesEvent('popular')),
    ),
    BlocProvider(
    create: (_) => HomeBloc(movieRepository: MovieRepository())..add(LoadMoviesEvent('last_month')),
    ),
    BlocProvider(
    create: (_) => HomeBloc(movieRepository: MovieRepository())..add(LoadMoviesEvent('last_6_month')),
    ),
    ],
    child: Scaffold(
    backgroundColor: Colors.black,
    body: SafeArea(
    child: RefreshIndicator(
    onRefresh: () async {
    context.read<HomeBloc>().add(LoadMoviesEvent('popular'));
    context.read<HomeBloc>().add(LoadMoviesEvent('last_month'));
    context.read<HomeBloc>().add(LoadMoviesEvent('last_6_month'));
    },
    child: SingleChildScrollView(
    physics: const AlwaysScrollableScrollPhysics(),
    child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
    MovieCarousel(),
    const SizedBox(height: 20),
    MovieSectionHorizontal(title: "Popular Movies", category: 'popular'),
    MovieSectionHorizontal(title: "Last Month", category: 'last_month'),
    MovieSectionGrid(title: "Last 6 Month", category: 'last_6_month'),
    const SizedBox(height: 80),
    ],
    ),
    ),
    ),
    ),
    ));
  }
}
