import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie_app/core/resources/data_state.dart';
import 'package:movie_app/features/movies/domain/usecases/search_movie.dart';
import 'package:movie_app/features/movies/presentation/bloc/search_movie_event.dart';
import 'package:movie_app/features/movies/presentation/bloc/search_movie_state.dart';

class SearchMovieBloc extends Bloc<SearchMovieEvent, SearchMovieState> {
  final SearchMovie _searchMovie;

  SearchMovieBloc(this._searchMovie) : super(const SearchMovieInitial()) {
    on<SearchMovieQuery>(_onSearch);
  }

  Future<void> _onSearch(
    SearchMovieQuery event,
    Emitter<SearchMovieState> emit,
  ) async {
    final query = event.query.trim();
    if (query.isEmpty) {
      emit(const SearchMovieInitial());
      return;
    }

    emit(const SearchMovieLoading());

    try {
      final result = await _searchMovie(params: query);
      if (result is DataFailed) {
        emit(SearchMovieError(result.error?.message ?? 'Unable to search movies'));
        return;
      }

      final data = result.data ?? [];
      if (data.isEmpty) {
        emit(const SearchMovieEmpty());
      } else {
        emit(SearchMovieLoaded(data));
      }
    } catch (e) {
      emit(SearchMovieError(e.toString()));
    }
  }
}

