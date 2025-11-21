import 'package:dio/dio.dart';
import 'package:movie_app/core/network/constants/constants.dart';
import 'package:movie_app/features/movies/data/model/movie_response_dto.dart';
import 'package:retrofit/error_logger.dart';
import 'package:retrofit/http.dart';
part 'api_client.g.dart';

@RestApi(baseUrl: themoviedbBaseURL)
abstract class ApiClient{
 factory ApiClient(Dio dio) = _ApiClient;

 @GET("/movie/popular")
 Future<MovieResponseDto> getPopularMovies(
  @Query("api_key") String apiKey,
  @Query("page") int page
 );

 @GET("/movie/now_playing")
 Future<MovieResponseDto> getNowPlayingMovies(
  @Query("api_key") String apiKey,
  @Query("page") int page
 );
 
 @GET("/search/movie")
 Future<MovieResponseDto> searchMovies(
  @Query("api_key") String apiKey,
  @Query("query") String query,
  @Query("page") int page,
 );

}