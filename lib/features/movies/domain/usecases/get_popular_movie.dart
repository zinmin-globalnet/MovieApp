import 'package:movie_app/core/resources/data_state.dart';
import 'package:movie_app/core/usecases/usecase.dart';
import 'package:movie_app/features/movies/domain/entities/movie.dart';
import 'package:movie_app/features/movies/domain/repository/movie_repository.dart';

class GetPopularMoviesUseCase implements UseCase<DataState<List<Movie>>,void> {

 final MovieRepository _movieRepository;

  GetPopularMoviesUseCase(this._movieRepository);

  @override
  Future<DataState<List<Movie>>> call({void params}) {
    return _movieRepository.getPopularMovies();
  }
  
}