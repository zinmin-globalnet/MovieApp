import 'package:movie_app/core/network/constants/constants.dart';
import 'package:movie_app/features/movies/data/model/movie_dto.dart';
import 'package:movie_app/features/movies/domain/entities/movie.dart';

extension MovieDtoMapper on MovieDto {
  Movie toEntity() {
    return Movie(
      id : id,
      title: title,
      posterPath: _fullPosterPath(posterPath),
      releaseDate: releaseDate,
      rating: voteAverage,
      overview: overview
      );
  }

  String? _fullPosterPath(String? path) {
    if (path == null || path.isEmpty) return null;
    return '$themoviedbImageBaseURL$path';
  }
}