import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:movie_app/features/movies/domain/entities/movie.dart';
import 'package:movie_app/features/movies/presentation/bloc/search_movie_bloc.dart';
import 'package:movie_app/features/movies/presentation/pages/home_page.dart';
import 'package:movie_app/features/movies/presentation/pages/movie_detail_page.dart';
import 'package:movie_app/features/movies/presentation/pages/search_page.dart';
import 'package:movie_app/injection_container.dart';

class AppRouter {
  static final  router = GoRouter(
  routes:[
    GoRoute(path: '/',
    builder: (context,state) => HomePage()),
    GoRoute(
      path: '/search',
      builder: (context, state) => BlocProvider(
        create: (_) => sl<SearchMovieBloc>(),
        child: const SearchPage(),
      ),
    ),
    GoRoute(
      path: '/movie-detail',
      builder: (context, state) {
        final movie = state.extra as Movie?;
        if (movie == null) {
          return const Scaffold(
            body: Center(child: Text('Movie not found')),
          );
        }
        return MovieDetailPage(movie: movie);
      },
    ),
  ]
  );
}
