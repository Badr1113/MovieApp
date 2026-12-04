import 'package:dartz/dartz.dart';
import 'package:movie/core/errors/auth_failure.dart';
import 'package:movie/features/auth/domain/parameters/login_parameter.dart';
import 'package:movie/features/auth/domain/parameters/register_parameter.dart';
import 'package:movie/features/auth/domain/entities/user_entity.dart';
abstract class AuthRepo {

 Future <Either<UserEntity,AuthFailure>> register(RegisterParameter registerParameter);
  Future<Either<UserEntity,AuthFailure>> login(LoginParameter loginParameter);
}