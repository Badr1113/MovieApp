import 'package:dio/dio.dart';
import 'package:movie/core/custom_exceptions/app_exceptions.dart';
import 'package:movie/core/resources/constants_manager.dart';
import 'package:movie/features/main_layout/data/data_source/remote_data_source/movie_remote_data_source.dart';
import 'package:movie/features/main_layout/data/models/movie_details_response/movie_details_response.dart';
import 'package:movie/features/main_layout/data/models/movie_suggestions_response/movie_suggestions_response.dart';
import 'package:movie/features/main_layout/data/models/movies_response/movies_response.dart';

class MovieApiRemoteDataSource implements MovieRemoteDataSource {
  late Dio dio;

  MovieApiRemoteDataSource() {
    dio = Dio(BaseOptions(baseUrl: RemoteConstants.baseUrl));
  }

  @override
  Future<MoviesResponse> movieList({
    required int limit,
    required int page,
  }) async {
    try {
      Response response = await dio.get(
        RemoteConstants.moviesLestEndPoint,
        queryParameters: {"page": "$page", "limit": "$limit"},
      );
      var data = response.data;
      return MoviesResponse.fromJson(data);
    } catch (exception) {
      String? message;
      if (exception is DioException) {
        message = exception.response?.data["status_message"];
      }
      message = exception.toString();
      throw AppExceptions(message: message ?? "Failed To Get Movies");
    }
  }

  @override
  Future<MovieDetailsResponse> movieDetails(String movieID) async {
    try {
      Response response = await dio.get(RemoteConstants.movieDetailsEndPoint);
      var data = response.data;
      return MovieDetailsResponse.fromJson(data);
    } catch (exception) {
      String? message;
      if (exception is DioException) {
        message = exception.response?.data["status_message"];
      }
      message = exception.toString();
      throw AppExceptions(message: message ?? "Failed To Get Movie Details");
    }
  }

  @override
  Future<MovieSuggestionsResponse> movieSuggestions(String movieID) async {
    try {
      Response response = await dio.get(
        RemoteConstants.movieSuggestionsEndPoint,
      );
      var data = response.data;
      return MovieSuggestionsResponse.fromJson(data);
    } catch (exception) {
      String? message;
      if (exception is DioException) {
        message = exception.response?.data["status_message"];
      }
      message = exception.toString();
      throw AppExceptions(
        message: message ?? "Failed to get Movie Suggestions",
      );
    }
  }
}
