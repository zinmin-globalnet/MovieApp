// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:movie_app/core/resources/data_state.dart';
import 'package:movie_app/features/movies/domain/usecases/get_now_playing_movie.dart';
import 'package:movie_app/features/movies/domain/usecases/get_popular_movie.dart';
import 'package:movie_app/features/movies/presentation/bloc/movie_list_event.dart';
import 'package:movie_app/features/movies/presentation/bloc/movie_list_state.dart';

class MovieListBloc extends Bloc<MovieListEvent,MovieListState> {
  final GetPopularMoviesUseCase getPopularMoviesUseCase;
  final GetNowPlayingMovie getNowPlayingMovie;

  MovieListBloc({
    required this.getPopularMoviesUseCase,
    required this.getNowPlayingMovie
  }): super(MovieListInitial()) {
    on<FetchMovieList>(_onFetch);
  }


  Future<void> _onFetch(FetchMovieList event,Emitter<MovieListState> emit) async {
    emit(MovieListLoading());

    try{
      final popularResult = await getPopularMoviesUseCase();
      final nowPlayingResult = await getNowPlayingMovie();

      if (popularResult is DataFailed || nowPlayingResult is DataFailed) {
        final errorMessage = popularResult.error?.message ??
            nowPlayingResult.error?.message ??
            'Unable to fetch movies';
        emit(MovieListError(errorMessage));
        return;
      }

      final popular = popularResult.data ?? [];
      final nowPlaying = nowPlayingResult.data ?? [];

      if(popular.isEmpty && nowPlaying.isEmpty) {
        emit(MovieListEmpty());
      } else {
        emit(MovieListLoaded(popular: popular, nowPlaying: nowPlaying));
      }

    }catch(e) {
      emit(MovieListError(e.toString()));
    }

  }


}
