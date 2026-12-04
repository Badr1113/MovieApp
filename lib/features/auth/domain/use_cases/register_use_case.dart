import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:movie/core/errors/auth_failure.dart';
import 'package:movie/features/auth/domain/entities/user_entity.dart';
import 'package:movie/features/auth/domain/repository/auth_repo.dart';

import '../parameters/register_parameter.dart';
@lazySingleton
class RegisterUseCase {
  AuthRepo authRepo;
  RegisterUseCase({required this.authRepo});
  Future <Either<UserEntity,AuthFailure>> invoke(RegisterParameter parameter){
    return authRepo.register(parameter);
  }
}