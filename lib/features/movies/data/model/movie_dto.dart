import 'package:json_annotation/json_annotation.dart';
part 'movie_dto.g.dart';

@JsonSerializable()
class MovieDto {
  final int id;
  @JsonKey(name: 'title')
  final String title;
  @JsonKey(name: 'poster_path')
  final String? posterPath;
  @JsonKey(name: 'release_date')
  final String? releaseDate;
  @JsonKey(name: 'vote_average')
  final double voteAverage;
  @JsonKey(name: 'overview')
  final String? overview;

  MovieDto({
    required this.id,
    required this.title,
    this.posterPath,
    this.releaseDate,
    required this.voteAverage,
    this.overview,
  });

  factory MovieDto.fromJson(Map<String, dynamic> json) => _$MovieDtoFromJson(json);
  Map<String, dynamic> toJson() => _$MovieDtoToJson(this);
}