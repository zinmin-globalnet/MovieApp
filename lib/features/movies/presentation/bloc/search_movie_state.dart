import 'package:equatable/equatable.dart';
import 'package:movie_app/features/movies/domain/entities/movie.dart';

abstract class SearchMovieState extends Equatable {
  const SearchMovieState();

  @override
  List<Object?> get props => [];
}

class SearchMovieInitial extends SearchMovieState {
  const SearchMovieInitial();
}

class SearchMovieLoading extends SearchMovieState {
  const SearchMovieLoading();
}

class SearchMovieLoaded extends SearchMovieState {
  final List<Movie> results;

  const SearchMovieLoaded(this.results);

  @override
  List<Object?> get props => [results];
}

class SearchMovieEmpty extends SearchMovieState {
  const SearchMovieEmpty();
}

class SearchMovieError extends SearchMovieState {
  final String message;

  const SearchMovieError(this.message);

  @override
  List<Object?> get props => [message];
}

