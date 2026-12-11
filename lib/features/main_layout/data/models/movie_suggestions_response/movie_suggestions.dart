import 'package:movie/features/main_layout/data/models/movie.dart';
import 'package:movie/features/main_layout/domin/entities/movies_entity.dart';

class MovieSuggestions {
  int? movieCount;
  List<Movie>? movies;

  MovieSuggestions({this.movieCount, this.movies});

  factory MovieSuggestions.fromJson(Map<String, dynamic> data) {
    return MovieSuggestions(
      movieCount: data['movie_count'] as int?,
      movies: (data['movies'] as List<dynamic>?)
          ?.map((e) => Movie.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }
  // تحويل المقترحات لـ MoviesEntity مع حماية من null لو القائمة رجعت فاضية
  MoviesEntity toMoviesEntity() {
    return MoviesEntity(
      movies: movies?.map((movie) => movie.toMovieEntity()).toList() ?? [],
      movieCount: movieCount ?? 0,
    );
  }
}
