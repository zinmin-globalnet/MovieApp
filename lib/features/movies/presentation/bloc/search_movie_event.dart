import 'package:equatable/equatable.dart';

abstract class SearchMovieEvent extends Equatable {
  const SearchMovieEvent();

  @override
  List<Object?> get props => [];
}

class SearchMovieQuery extends SearchMovieEvent {
  final String query;

  const SearchMovieQuery(this.query);

  @override
  List<Object?> get props => [query];
}

