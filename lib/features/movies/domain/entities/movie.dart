import 'package:equatable/equatable.dart';

class Movie extends Equatable {
  final int id;
  final String title;
  final String? posterPath;
  final String? releaseDate;
  final double rating;
  final String? overview;

  Movie(
    {
    required this.id,
    required this.title,
    this.posterPath,
    this.releaseDate,
    required this.rating,
    this.overview
    });

  @override
  List<Object?> get props => [id,title,posterPath,releaseDate,rating,overview];
}
