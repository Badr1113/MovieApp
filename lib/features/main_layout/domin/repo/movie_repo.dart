import 'package:dartz/dartz.dart';
import 'package:movie/features/main_layout/domin/entities/movie_entity.dart';
import 'package:movie/features/main_layout/domin/entities/movies_entity.dart';

abstract class MovieRepo {
  Future<Either<MoviesEntity, String>> getMoviesList({
    String? queryTerm,
    String? genre,
    int page = 1,
    int limit = 20,
  });

  Future<Either<MovieEntity, String>> getMovieDetails(String movieID);

  Future<Either<MoviesEntity, String>> getMoviesSuggestions(String movieID);
}
