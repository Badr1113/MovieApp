import 'package:dartz/dartz.dart';
import 'package:movie/features/main_layout/domin/entities/movie_entity.dart';
import 'package:movie/features/main_layout/domin/repo/movie_repo.dart';

class MovieDetailsUseCase {
  MovieRepo repo;
  MovieDetailsUseCase({required this.repo});

  Future<Either<MovieEntity, String>> invoke(String movieID) {
    return repo.getMovieDetails(movieID);
  }
}
