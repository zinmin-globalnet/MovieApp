import 'package:movie_app/core/resources/data_state.dart';
import 'package:movie_app/core/usecases/usecase.dart';
import 'package:movie_app/features/movies/domain/entities/movie.dart';
import 'package:movie_app/features/movies/domain/repository/movie_repository.dart';

class SearchMovie implements UseCase<DataState<List<Movie>>,String> {
  final MovieRepository _movieRepository;

  SearchMovie(this._movieRepository);
  @override
  Future<DataState<List<Movie>>> call({String? params}) {
    final query = params;
    if (query == null || query.isEmpty) {
      throw ArgumentError('Search query must not be empty');
    }
    return _movieRepository.searchMovies(query);
  }
  
}