import 'package:dartz/dartz.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:injectable/injectable.dart';
import 'package:movie/core/errors/auth_failure.dart';
import 'package:movie/features/auth/data/data_source/auth_remote_data_source.dart';
import 'package:movie/features/auth/domain/entities/user_entity.dart';
import 'package:movie/features/auth/domain/parameters/login_parameter.dart';
import 'package:movie/features/auth/domain/parameters/register_parameter.dart';
import 'package:movie/features/auth/domain/repository/auth_repo.dart';
@LazySingleton(as:AuthRepo)
class RepoImpl implements AuthRepo{
  AuthRemoteDataSource authRemoteDataSource;
  RepoImpl({required this.authRemoteDataSource});
  @override
  Future<Either<UserEntity, AuthFailure>> register(RegisterParameter parameter)async {
    try {
      var model = await authRemoteDataSource.register(parameter);
      return left(model);
    }on FirebaseAuthException catch(exception){
      return right(_mapAuthError(exception.code));
    } on FirebaseException catch(_){
      return right(NetworkFailure());
    } catch(_){
      return right(UnKnownFailure());
    }
  }

  @override
  Future<Either<UserEntity, AuthFailure>> login(LoginParameter parameter)async {
  try  {
      var model = await authRemoteDataSource.login(parameter);
      return left(model);
    }on FirebaseAuthException catch(exception){
    return right(_mapAuthError(exception.code));
  } on FirebaseException catch(_){
    return right(NetworkFailure());
  } catch(_){
    return right(UnKnownFailure());
  }

  }

  AuthFailure _mapAuthError(String code) => switch (code) {
    'email-already-in-use' => EmailInUseFailure(),
    'weak-password' => WeakPasswordFailure(),
    'invalid-credential' || 'wrong-password' || 'user-not-found' =>
        InvalidCredentialsFailure(),
    'network-request-failed' => NetworkFailure(),
    _ => UnKnownFailure(),
  };

}