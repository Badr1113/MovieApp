import 'package:movie/features/auth/data/models/user_model.dart';
import 'package:movie/features/auth/domain/parameters/login_parameter.dart';
import 'package:movie/features/auth/domain/parameters/register_parameter.dart';
abstract class AuthRemoteDataSource {
  Future<UserModel> register(RegisterParameter parameter);
  Future<UserModel> login(LoginParameter parameter);

}