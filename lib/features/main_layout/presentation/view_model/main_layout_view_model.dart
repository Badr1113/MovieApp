import 'package:dartz/dartz.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie/features/main_layout/domin/entities/movies_entity.dart';
import 'package:movie/features/main_layout/domin/usecases/movies_usecase.dart';

class MainLayoutViewModel extends Cubit<MoviesState> {
  MoviesUseCase moviesUseCase;
  MainLayoutViewModel({required this.moviesUseCase})
    : super(MoviesInitialState());

  void getMovies() async {
    emit(MoviesLoadingState());
    Either<MoviesEntity, String> result = await moviesUseCase.invoke();
    result.fold(
      (movies) {
        emit(MoviesSuccessState(movies: movies));
      },
      (message) {
        emit(MoviesErrorState(message: message));
      },
    );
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
