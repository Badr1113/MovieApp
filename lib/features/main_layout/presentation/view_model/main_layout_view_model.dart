import 'package:dartz/dartz.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie/features/main_layout/domin/entities/movies_entity.dart';
import 'package:movie/features/main_layout/domin/usecases/movies_usecase.dart';

class MainLayoutViewModel extends Cubit<MoviesState> {
  final MoviesUseCase _moviesUseCase;
  MainLayoutViewModel({required this._moviesUseCase})
    : super(MoviesInitialState());
  int _page = 1;
  final int _limit = 20;
  int _requestId = 0;
  String? _queryTerm;
  String? _genre;
  MoviesEntity _moviesEntity = MoviesEntity(movies: []);
  bool hasMore = true;
  bool _isLoadingMore = false;
  Future<void> getMovies({
    bool isLoadingMore = false,
    String? queryTerm,
    String? genre,
  }) async {
    if (!isLoadingMore) {
      _queryTerm = queryTerm;
      _genre = genre;
      _page = 1;
      hasMore = true;
      _isLoadingMore = false;
      _moviesEntity = MoviesEntity(movies: []);
      emit(MoviesLoadingState());
    }
    if (isLoadingMore && (!hasMore || _isLoadingMore)) {
      return;
    }
    if (isLoadingMore) {
      _isLoadingMore = true;
    }
    final requestId = ++_requestId;
    try {
      final Either<MoviesEntity, String> result = await _moviesUseCase.invoke(
        queryTerm: _queryTerm,
        genre: _genre,
        page: _page,
        limit: _limit,
      );
      if (requestId != _requestId || isClosed) {
        return;
      }
      result.fold(
        (newMovies) {
          if (newMovies.movies.isEmpty) {
            hasMore = false;
            emit(MoviesSuccessState(movies: _moviesEntity));
          } else {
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
      if (isLoadingMore && requestId == _requestId) {
        _isLoadingMore = false;
      }
    }
  }

  void reset() {
    _requestId++;
    _page = 1;
    _queryTerm = null;
    _genre = null;
    hasMore = true;
    _isLoadingMore = false;
    _moviesEntity = MoviesEntity(movies: []);
    emit(MoviesInitialState());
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
