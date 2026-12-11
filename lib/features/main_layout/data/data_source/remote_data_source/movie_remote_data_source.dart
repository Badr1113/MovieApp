import 'package:movie/features/main_layout/data/models/movie_details_response/movie_details_response.dart';
import 'package:movie/features/main_layout/data/models/movie_suggestions_response/movie_suggestions_response.dart';
import 'package:movie/features/main_layout/data/models/movies_response/movies_response.dart';


abstract class MovieRemoteDataSource {

  Future<MoviesResponse> movieList({
    String? queryTerm,
    String? genre,
    int page = 1,
    int limit = 20,
  });

  Future<MovieDetailsResponse> movieDetails(String movieID);

  Future<MovieSuggestionsResponse> movieSuggestions(String movieID);
}
