import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:movie_app/core/network/api_client.dart';
import 'package:movie_app/core/network/constants/constants.dart';
import 'package:movie_app/core/resources/data_state.dart';
import 'package:movie_app/features/movies/data/mappers/movie_mapper.dart';
import 'package:movie_app/features/movies/domain/entities/movie.dart';
import 'package:movie_app/features/movies/domain/repository/movie_repository.dart';

class MovieRepositoryImpl implements MovieRepository {
  final ApiClient _apiClient;

  MovieRepositoryImpl(this._apiClient);

  @override
  Future<DataState<List<Movie>>> getNowPlayingMoviese() async {
    try {
      final response =
          await _apiClient.getNowPlayingMovies(themovieAPIKey, 1);
      final movies = response.results.map((m) => m.toEntity()).toList();
      return DataSuccess(movies);
    } on DioException catch (e) {
      debugPrint('getNowPlayingMoviese error: ${e.message}');
      return DataFailed(e);
    }
  }

  @override
  Future<DataState<List<Movie>>> getPopularMovies() async {
    try {
      final response = await _apiClient.getPopularMovies(themovieAPIKey, 1);
      final movies = response.results.map((m) => m.toEntity()).toList();
      return DataSuccess(movies);
    } on DioException catch (e) {
      debugPrint('getPopularMovies error: ${e.message}');
      return DataFailed(e);
    }
  }

  @override
  Future<DataState<List<Movie>>> searchMovies(String query) async {
    try {
      final response =
          await _apiClient.searchMovies(themovieAPIKey, query, 1);
      final movies = response.results.map((m) => m.toEntity()).toList();
      return DataSuccess(movies);
    } on DioException catch (e) {
      debugPrint('searchMovies error: ${e.message}');
      return DataFailed(e);
    }
  }

}