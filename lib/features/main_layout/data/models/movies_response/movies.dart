import 'package:movie/features/main_layout/domin/entities/movies_entity.dart';

import '../movie.dart';

class Movies {
  int? movieCount;
  int? limit;
  int? pageNumber;
  List<Movie>? movies;

  Movies({this.movieCount, this.limit, this.pageNumber, this.movies});

  factory Movies.fromMap(Map<String, dynamic> data) => Movies(
    movieCount: data['movie_count'] as int?,
    limit: data['limit'] as int?,
    pageNumber: data['page_number'] as int?,
    movies: (data['movies'] as List<dynamic>?)
        ?.map((e) => Movie.fromJson(e as Map<String, dynamic>))
        .toList(),
  );

  MoviesEntity toMoviesEntity() {
    return MoviesEntity(
      movies: movies!.map((movie) => movie.toMovieEntity()).toList(),
    );
  }
}
