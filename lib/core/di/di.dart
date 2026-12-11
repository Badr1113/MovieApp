import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'package:movie/core/di/di.config.dart';
import 'package:movie/features/main_layout/data/data_source_impl/movie_api_remote_data_source.dart';
import 'package:movie/features/main_layout/data/repo_impl/movie_repo_impl.dart';
import 'package:movie/features/main_layout/domin/usecases/movies_usecase.dart';
import 'package:movie/features/main_layout/presentation/view_model/main_layout_view_model.dart';

final GetIt getIt = GetIt.instance;
@InjectableInit()
void configureDependencies(){
  getIt.init();
  getIt.registerSingleton(MovieApiRemoteDataSource());
  getIt.registerSingleton(
    MovieRepoImpl(remoteDataSource: getIt.get<MovieApiRemoteDataSource>()),
  );
  getIt.registerSingleton(MoviesUseCase(repo: getIt.get<MovieRepoImpl>()));
  getIt.registerSingleton(
    MainLayoutViewModel(moviesUseCase: getIt.get<MoviesUseCase>()),
  );
}

