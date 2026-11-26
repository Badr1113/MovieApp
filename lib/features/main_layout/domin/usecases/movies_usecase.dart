import 'package:dartz/dartz.dart';
import 'package:movie/features/main_layout/domin/entities/movies_entity.dart';
import 'package:movie/features/main_layout/domin/repo/movie_repo.dart';

class MoviesUseCase {
  MovieRepo repo;
  MoviesUseCase({required this.repo});
  Future<Either<MoviesEntity, String>> invoke() {
    return repo.getMoviesList();
  }
} //use
