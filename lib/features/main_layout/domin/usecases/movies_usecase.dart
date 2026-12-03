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
    final trimmedQuery = queryTerm?.trim();
    final normalizedQuery = (trimmedQuery == null || trimmedQuery.isEmpty)
        ? null
        : trimmedQuery;

    // Business Rule 2
    final trimmedGenre = genre?.trim();
    final normalizedGenre = (trimmedGenre == null || trimmedGenre.isEmpty)
        ? null
        : trimmedGenre;

    // Business Rule 3
    final safePage = page < 1 ? 1 : page;

    // Business Rule 4 
    final safeLimit = limit.clamp(1, 50);

    return _repo.getMoviesList(
      queryTerm: normalizedQuery,
      genre: normalizedGenre,
      page: safePage,
      limit: safeLimit,
    );
  }
}
