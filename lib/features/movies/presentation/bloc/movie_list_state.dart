import 'package:equatable/equatable.dart';
import 'package:movie_app/features/movies/domain/entities/movie.dart';

abstract class MovieListState extends Equatable {

  @override
  List<Object?> get props => [];
}

class MovieListInitial extends MovieListState {}

class MovieListLoading extends MovieListState {}

class MovieListLoaded extends MovieListState {
   final List<Movie> popular;
   final List<Movie> nowPlaying;

  MovieListLoaded({required this.popular, required this.nowPlaying});

  @override
  List<Object?> get props => [popular,nowPlaying];
}

class MovieListError extends MovieListState {
  final String errorMessage;

  MovieListError( this.errorMessage);

  @override
  List<Object?> get props => [errorMessage];
}

class MovieListEmpty extends MovieListState {}