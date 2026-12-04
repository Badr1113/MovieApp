import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:movie/core/errors/auth_failure.dart';
import 'package:movie/features/auth/domain/parameters/login_parameter.dart';
import 'package:movie/features/auth/domain/entities/user_entity.dart';
import 'package:movie/features/auth/domain/repository/auth_repo.dart';
@lazySingleton
class LoginUseCase {
  AuthRepo authRepo;
  LoginUseCase({required this.authRepo});
 Future <Either<UserEntity,AuthFailure>> invoke(LoginParameter parameter){
   return authRepo.login(parameter);
 }
}