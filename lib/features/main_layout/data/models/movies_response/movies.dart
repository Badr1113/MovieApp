import 'package:movie/features/main_layout/domin/entities/movies_entity.dart';

import '../movie.dart';

class Movies {
  int? movieCount;
  int? limit;
  int? pageNumber;
  List<Movie>? movies;

  Movies({this.movieCount, this.limit, this.pageNumber, this.movies});

  factory Movies.fromMap(Map<String, dynamic> data) => Movies(
    movieCount: (data['movie_count'] as num?)?.toInt(),
    limit: (data['limit'] as num?)?.toInt(),
    pageNumber: (data['page_number'] as num?)?.toInt(),
    movies: (data['movies'] as List<dynamic>?)
        ?.map((e) => Movie.fromJson(e as Map<String, dynamic>))
        .toList(),
  );

  MoviesEntity toMoviesEntity({int fallbackPage = 1, int fallbackLimit = 20}) {
    return MoviesEntity(
      movies: movies?.map((movie) => movie.toMovieEntity()).toList() ?? [],
      pageNumber: pageNumber ?? fallbackPage,
      limit: limit ?? fallbackLimit,
      movieCount: movieCount ?? 0,
    );
  }
}
