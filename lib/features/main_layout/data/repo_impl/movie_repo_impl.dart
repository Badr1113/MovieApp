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
  late MovieRemoteDataSource remoteDataSource;
  MovieRepoImpl({required this.remoteDataSource});
  @override
  Future<Either<MovieEntity, String>> getMovieDetails(String movieID) async {
    try {
      MovieDetailsResponse response = await remoteDataSource.movieDetails(
        movieID,
      );
      return Left(response.data!.movie!.toMovieEntity());
    } on AppExceptions catch (exception) {
      return Right(exception.message);
    }
  }

  @override
  Future<Either<MoviesEntity, String>> getMoviesList({
    required int limit,
    required int page,
  }) async {
    try {
      MoviesResponse moviesResponse = await remoteDataSource.movieList(
        page: page,
        limit: limit,
      );
      return Left(moviesResponse.data!.toMoviesEntity());
    } on AppExceptions catch (exception) {
      return Right(exception.message);
    }
  }

  @override
  Future<Either<MoviesEntity, String>> getMoviesSuggestions(
    String movieID,
  ) async {
    try {
      MovieSuggestionsResponse response = await remoteDataSource
          .movieSuggestions(movieID);
      return Left(response.data!.toMoviesEntity());
    } on AppExceptions catch (exception) {
      return Right(exception.message);
    }
  }
}
