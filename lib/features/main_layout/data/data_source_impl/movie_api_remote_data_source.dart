import 'package:dio/dio.dart';
import 'package:movie/core/custom_exceptions/app_exceptions.dart';
import 'package:movie/core/resources/constants_manager.dart';
import 'package:movie/features/main_layout/data/data_source/remote_data_source/movie_remote_data_source.dart';
import 'package:movie/features/main_layout/data/models/movie_details_response/movie_details_response.dart';
import 'package:movie/features/main_layout/data/models/movie_suggestions_response/movie_suggestions_response.dart';
import 'package:movie/features/main_layout/data/models/movies_response/movies_response.dart';

class MovieApiRemoteDataSource implements MovieRemoteDataSource {
  late final Dio dio;

  MovieApiRemoteDataSource() {
    dio = Dio(
      BaseOptions(
        baseUrl: RemoteConstants.baseUrl,
        connectTimeout: const Duration(seconds: 15),
        receiveTimeout: const Duration(seconds: 15),
      ),
    );
  }

  @override
  Future<MoviesResponse> movieList({
    String? queryTerm,
    String? genre,
    int page = 1,
    int limit = 20,
  }) async {
    try {
      final Map<String, dynamic> queryParameters = {
        "page": page,
        "limit": limit,
        "sort_by": "rating",
      };

      if (queryTerm != null && queryTerm.isNotEmpty) {
        queryParameters["query_term"] = queryTerm;
      }

      if (genre != null && genre.isNotEmpty) {
        queryParameters["genre"] = genre;
      }

      final Response response = await dio.get(
        RemoteConstants.moviesLestEndPoint,
        queryParameters: queryParameters,
      );

      final data = _extractValidJsonMap(
        response.data,
        fallbackMessage: "Failed To Get Movies",
      );

      return MoviesResponse.fromJson(data);
    } catch (exception) {
      throw _handleException(exception, "Failed To Get Movies");
    }
  }

  @override
  Future<MovieDetailsResponse> movieDetails(String movieID) async {
    try {
      final Response response = await dio.get(
        RemoteConstants.movieDetailsEndPoint,
      );
      final data = _extractValidJsonMap(
        response.data,
        fallbackMessage: "Failed To Get Movie Details",
      );
      return MovieDetailsResponse.fromJson(data);
    } catch (exception) {
      throw _handleException(exception, "Failed To Get Movie Details");
    }
  }

  @override
  Future<MovieSuggestionsResponse> movieSuggestions(String movieID) async {
    try {
      final Response response = await dio.get(
        RemoteConstants.movieSuggestionsEndPoint,
      );
      final data = _extractValidJsonMap(
        response.data,
        fallbackMessage: "Failed to get Movie Suggestions",
      );
      return MovieSuggestionsResponse.fromJson(data);
    } catch (exception) {
      throw _handleException(exception, "Failed to get Movie Suggestions");
    }
  }

  Map<String, dynamic> _extractValidJsonMap(
    dynamic rawData, {
    required String fallbackMessage,
  }) {
    if (rawData is! Map<String, dynamic>) {
      throw AppExceptions(message: fallbackMessage);
    }
    if (rawData["status"] == "error") {
      final apiMessage = rawData["status_message"]?.toString();
      throw AppExceptions(
        message: (apiMessage != null && apiMessage.isNotEmpty)
            ? apiMessage
            : fallbackMessage,
      );
    }
    return rawData;
  }

  AppExceptions _handleException(Object exception, String fallbackMessage) {
    if (exception is AppExceptions) {
      return exception;
    }

    if (exception is DioException) {
      final responseData = exception.response?.data;
      if (responseData is Map<String, dynamic>) {
        final serverMessage = responseData["status_message"]?.toString();
        if (serverMessage != null && serverMessage.isNotEmpty) {
          return AppExceptions(message: serverMessage);
        }
      }
      return AppExceptions(message: exception.message ?? fallbackMessage);
    }

    return AppExceptions(message: exception.toString());
  }
}
