part of 'auth_bloc.dart';

abstract class AuthState {}

final class AuthInitial extends AuthState {}

final class AuthLoading extends AuthState {}

final class Authenticated extends AuthState {
  final User user;

  Authenticated(this.user);
}

class Unauthenticated extends AuthState {}

class ForgotPasswordSuccess extends AuthState {}

class OtpVerifySuccess extends AuthState {}

class AuthError extends AuthState {
  final String error;

  AuthError(this.error);
}
