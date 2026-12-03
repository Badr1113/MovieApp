import 'package:movie/features/main_layout/domin/entities/movie_entity.dart';

class MoviesEntity {
  final List<MovieEntity> movies;
  final int limit;
  final int pageNumber;
  final int movieCount;

  const MoviesEntity({
    required this.movies,
    this.limit = 20,
    this.pageNumber = 1,
    this.movieCount = 0,
  });

  const MoviesEntity.empty({this.pageNumber = 1, this.limit = 20})
    : movies = const [],
      movieCount = 0;

  // Getter بيحسب إجمالي عدد الصفحات المتاحة بتقسيم العدد الكلي على حجم الصفحة وتقريبه لأقرب رقم صحيح لأعلى
  int get totalPages => limit <= 0 ? 0 : (movieCount / limit).ceil();

  bool get hasMore {
    if (movies.isEmpty) return false;
    return (pageNumber * limit) < movieCount;
  }

  MoviesEntity appendPage(MoviesEntity nextPage) {
    final mergedMovies = List<MovieEntity>.from(movies)..addAll(nextPage.movies);
    return MoviesEntity(
      movies: mergedMovies,
      limit: nextPage.limit,
      pageNumber: nextPage.pageNumber,
      movieCount: nextPage.movieCount,
    );
  }
}
