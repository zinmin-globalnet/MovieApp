import 'package:json_annotation/json_annotation.dart';
import 'package:movie_app/features/movies/data/model/movie_dto.dart';
part 'movie_response_dto.g.dart';

@JsonSerializable()
class MovieResponseDto {
  final int page;
  final List<MovieDto> results;
  @JsonKey(name: 'total_results')
  final int totalResults;
  @JsonKey(name: 'total_pages') 
  final int totalPage;

  MovieResponseDto({
    required this.page,
    required this.results,
    required this.totalResults,
    required this.totalPage
    }); 

  factory MovieResponseDto.fromJson(Map<String,dynamic> json) => 
  _$MovieResponseDtoFromJson(json);  
  Map<String, dynamic> toJson() => _$MovieResponseDtoToJson(this);

  

}