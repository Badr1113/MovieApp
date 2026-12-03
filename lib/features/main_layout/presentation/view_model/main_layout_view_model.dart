import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie/features/main_layout/domin/entities/movies_entity.dart';
import 'package:movie/features/main_layout/domin/usecases/movies_usecase.dart';

class MainLayoutViewModel extends Cubit<MoviesState> {
  MoviesUseCase _moviesUseCase;
  MainLayoutViewModel({required this._moviesUseCase})
    : super(MoviesInitialState());
  int _page = 1;
  final int _limit = 20;
  MoviesEntity _moviesEntity = MoviesEntity(movies: []);
  bool hasMore = true;
  bool _isLoadingMore = false;
  Future<void> getMovies({bool isLoadingMore = false}) async {
    if (isLoadingMore && (!hasMore || _isLoadingMore)) {
      return;
    }
    if (isLoadingMore) {
      _isLoadingMore = true;
    }
    if (!isLoadingMore) {
      _page = 1;
      hasMore = true;
      _moviesEntity.movies.clear();
      emit(MoviesLoadingState());
    }
    try {
      Either<MoviesEntity, String> result = await _moviesUseCase.invoke(
        page: _page,
        limit: _limit,
      );
      result.fold(
        (newMovies) {
          if (newMovies.movies.isEmpty) {
            hasMore = false;
            emit(MoviesSuccessState(movies: _moviesEntity));
          } else {
            debugPrint("==============================\n");
            _moviesEntity.movies.addAll(newMovies.movies);
            _page++;
            emit(MoviesSuccessState(movies: _moviesEntity));
          }
        },
        (message) {
          emit(MoviesErrorState(message: message));
        },
      );
    } finally {
      if (isLoadingMore) {
        _isLoadingMore = false;
      }
    }
  }
}

sealed class MoviesState {}

class MoviesSuccessState extends MoviesState {
  MoviesEntity movies;
  MoviesSuccessState({required this.movies});
}

class MoviesLoadingState extends MoviesState {}

class MoviesInitialState extends MoviesState {}

class MoviesErrorState extends MoviesState {
  String? message;
  MoviesErrorState({this.message});
}
