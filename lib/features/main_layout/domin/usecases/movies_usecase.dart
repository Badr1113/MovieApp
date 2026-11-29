import 'package:dartz/dartz.dart';
import 'package:movie/features/main_layout/domin/entities/movies_entity.dart';
import 'package:movie/features/main_layout/domin/repo/movie_repo.dart';

class MoviesUseCase {
  MovieRepo _repo;
  MoviesUseCase({required this._repo});
  Future<Either<MoviesEntity, String>> invoke() {
    return _repo.getMoviesList();
  }
} //use
