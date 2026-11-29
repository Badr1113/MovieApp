import 'package:movie/features/main_layout/data/models/movie.dart';

class MovieDetails {
  Movie? movie;

  MovieDetails({this.movie});

  factory MovieDetails.fromJson(Map<String, dynamic> data) {
    return MovieDetails(
      movie: data['movie'] == null
          ? null
          : Movie.fromJson(data['movie'] as Map<String, dynamic>),
    );
  }
}
