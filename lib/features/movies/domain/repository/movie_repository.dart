import 'package:movie_app/core/resources/data_state.dart';
import 'package:movie_app/features/movies/domain/entities/movie.dart';

abstract class MovieRepository {

  Future<DataState<List<Movie>>> getPopularMovies();

  Future<DataState<List<Movie>>> getNowPlayingMoviese();

  Future<DataState<List<Movie>>> searchMovies(String query);

  
}