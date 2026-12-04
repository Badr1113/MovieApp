sealed class AuthFailure {
  final String message;
   AuthFailure(this.message);
}

class EmailInUseFailure extends AuthFailure {
   EmailInUseFailure() : super('Email already in use');
}

class InvalidCredentialsFailure extends AuthFailure {
   InvalidCredentialsFailure() : super('Invalid email or password');
}

class WeakPasswordFailure extends AuthFailure {
   WeakPasswordFailure() : super('Password is too weak');
}

class NetworkFailure extends AuthFailure {
   NetworkFailure() : super('Network error');
}
class UnKnownFailure extends AuthFailure{
  UnKnownFailure(): super("UnExcepted Error");
}