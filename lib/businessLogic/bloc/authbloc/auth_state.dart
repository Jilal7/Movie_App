part of 'auth_bloc.dart';


abstract class AuthState extends Equatable{}

final class AuthInitial extends AuthState {
  @override

  List<Object?> get props => [];
}
final class AuthLoading extends AuthState {
  @override

  List<Object?> get props => [];
}
final class Authenticated extends AuthState {
  final User user;
  Authenticated(this.user);
  @override

  List<Object?> get props => [user];
}
class Unauthenticated extends AuthState {
  @override
  // TODO: implement props
  List<Object?> get props =>[];
}
class AuthError extends AuthState {
final String error;
AuthError(this.error);

  @override

  List<Object?> get props =>[error];
}
