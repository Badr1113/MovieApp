import 'package:dartz/dartz.dart';
import 'package:movie/features/main_layout/domin/entities/movies_entity.dart';
import 'package:movie/features/main_layout/domin/repo/movie_repo.dart';

class MoviesUseCase {
  final MovieRepo _repo;

  MoviesUseCase({required this._repo});

  Future<Either<MoviesEntity, String>> invoke({
    String? queryTerm,
    String? genre,
    int page = 1,
    int limit = 20,
  }) {
    // Business Rule 1

    return _repo.getMoviesList(
      queryTerm: queryTerm,
      genre: genre,
      page: page,
      limit: limit,
    );
  }
}
