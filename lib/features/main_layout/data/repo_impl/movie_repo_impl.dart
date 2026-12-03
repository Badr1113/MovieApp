import 'package:dartz/dartz.dart';
import 'package:movie/core/custom_exceptions/app_exceptions.dart';
import 'package:movie/features/main_layout/data/data_source/remote_data_source/movie_remote_data_source.dart';
import 'package:movie/features/main_layout/data/models/movie_details_response/movie_details_response.dart';
import 'package:movie/features/main_layout/data/models/movie_suggestions_response/movie_suggestions_response.dart';
import 'package:movie/features/main_layout/data/models/movies_response/movies_response.dart';
import 'package:movie/features/main_layout/domin/entities/movie_entity.dart';
import 'package:movie/features/main_layout/domin/entities/movies_entity.dart';
import 'package:movie/features/main_layout/domin/repo/movie_repo.dart';

class MovieRepoImpl implements MovieRepo {
  final MovieRemoteDataSource remoteDataSource;

  MovieRepoImpl({required this.remoteDataSource});

  @override
  Future<Either<MovieEntity, String>> getMovieDetails(String movieID) async {
    try {
      final MovieDetailsResponse response = await remoteDataSource.movieDetails(
        movieID,
      );
      final movie = response.data?.movie;
      if (movie == null) {
        return const Right("Movie details not found");
      }
      return Left(movie.toMovieEntity());
    } on AppExceptions catch (exception) {
      return Right(exception.message);
    }
  }

  @override
  Future<Either<MoviesEntity, String>> getMoviesList({
    String? queryTerm,
    String? genre,
    int page = 1,
    int limit = 20,
  }) async {
    try {
      final MoviesResponse moviesResponse = await remoteDataSource.movieList(
        queryTerm: queryTerm,
        genre: genre,
        page: page,
        limit: limit,
      );

      final data = moviesResponse.data;
      if (data == null) {
        return Left(MoviesEntity.empty(pageNumber: page, limit: limit));
      }

      return Left(
        data.toMoviesEntity(fallbackPage: page, fallbackLimit: limit),
      );
    } on AppExceptions catch (exception) {
      return Right(exception.message);
    }
  }

  @override
  Future<Either<MoviesEntity, String>> getMoviesSuggestions(
    String movieID,
  ) async {
    try {
      final MovieSuggestionsResponse response = await remoteDataSource
          .movieSuggestions(movieID);
      final data = response.data;
      if (data == null) {
        return const Left(MoviesEntity.empty());
      }
      return Left(data.toMoviesEntity());
    } on AppExceptions catch (exception) {
      return Right(exception.message);
    }
  }
}
