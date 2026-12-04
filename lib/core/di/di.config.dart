// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:movie/features/auth/data/data_source/auth_remote_data_source.dart'
    as _i793;
import 'package:movie/features/auth/data/data_source_impl/auth_firebase_remote_data_source.dart'
    as _i600;
import 'package:movie/features/auth/data/repo_impl/repo_impl.dart' as _i219;
import 'package:movie/features/auth/domain/repository/auth_repo.dart' as _i444;
import 'package:movie/features/auth/domain/use_cases/login_use_case.dart'
    as _i596;
import 'package:movie/features/auth/domain/use_cases/register_use_case.dart'
    as _i411;
import 'package:movie/features/auth/presentation/view_model/auth_view_model.dart'
    as _i1062;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.lazySingleton<_i793.AuthRemoteDataSource>(
      () => _i600.AuthFirebaseRemoteDataSource(),
    );
    gh.lazySingleton<_i444.AuthRepo>(
      () => _i219.RepoImpl(
        authRemoteDataSource: gh<_i793.AuthRemoteDataSource>(),
      ),
    );
    gh.lazySingleton<_i596.LoginUseCase>(
      () => _i596.LoginUseCase(authRepo: gh<_i444.AuthRepo>()),
    );
    gh.lazySingleton<_i411.RegisterUseCase>(
      () => _i411.RegisterUseCase(authRepo: gh<_i444.AuthRepo>()),
    );
    gh.factory<_i1062.AuthViewModel>(
      () => _i1062.AuthViewModel(
        registerUseCase: gh<_i411.RegisterUseCase>(),
        loginUseCase: gh<_i596.LoginUseCase>(),
      ),
    );
    return this;
  }
}
