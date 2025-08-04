part of 'auth_bloc.dart';


abstract class AuthEvent extends Equatable{
  const AuthEvent();

  @override
  List<Object?> get props => [];
}
class AppStarted extends AuthEvent {}
class SignInRequest extends AuthEvent{
  final String email;
  final String password;
  const SignInRequest(this.email,this.password);
  @override
  List<Object?> get props => [email,password];
}

class SignUpRequest extends AuthEvent{
  final String name;
  final String email;
  final String password;
  const SignUpRequest(this.name,this.email,this.password);
  @override
  List<Object?> get props => [name,email,password];
}
class GoogleSignInRequested extends AuthEvent {}
