import 'package:dartz/dartz.dart';
import 'package:movie/features/main_layout/domin/entities/movies_entity.dart';
import 'package:movie/features/main_layout/domin/repo/movie_repo.dart';

class MovieDetailsUseCase {
  MovieRepo repo;
  MovieDetailsUseCase({required this.repo});

  Future<Either<MoviesEntity, String>> invoke(String movieID) {
    return repo.getMoviesSuggestions(movieID);
  }
}
