import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:movie_app/core/network/api_client.dart';
import 'package:movie_app/features/movies/data/repository/movie_repository_impl.dart';
import 'package:movie_app/features/movies/domain/repository/movie_repository.dart';
import 'package:movie_app/features/movies/domain/usecases/get_now_playing_movie.dart';
import 'package:movie_app/features/movies/domain/usecases/get_popular_movie.dart';
import 'package:movie_app/features/movies/domain/usecases/search_movie.dart';
import 'package:movie_app/features/movies/presentation/bloc/movie_list_bloc.dart';
import 'package:movie_app/features/movies/presentation/bloc/search_movie_bloc.dart';

final sl = GetIt.instance;

Future<void> initializeDependencies() async {

  //Dio
  sl.registerSingleton<Dio>(Dio());
  
  sl.registerSingleton<ApiClient>(ApiClient(sl()));

  sl.registerSingleton<MovieRepository>(MovieRepositoryImpl(sl()));

  sl.registerSingleton<GetPopularMoviesUseCase>(GetPopularMoviesUseCase(sl()));

  sl.registerSingleton<GetNowPlayingMovie>(GetNowPlayingMovie(sl()));

  sl.registerSingleton(SearchMovie(sl()));

  sl.registerSingleton(MovieListBloc(getPopularMoviesUseCase: sl(), getNowPlayingMovie: sl()));
  sl.registerFactory<SearchMovieBloc>(() => SearchMovieBloc(sl()));

}