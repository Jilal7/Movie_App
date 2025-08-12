part of 'auth_bloc.dart';

abstract class AuthState {}

class AuthInitial extends AuthState {}

class AuthLoading extends AuthState {}

class Authenticated extends AuthState {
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

class PasswordVisibilityChanged extends AuthState {
  final bool isPasswordVisible;
  final bool isConfirmPasswordVisible;

  PasswordVisibilityChanged({
    required this.isPasswordVisible,
    required this.isConfirmPasswordVisible,
  });
}

class RememberMeChanged extends AuthState {
  final bool isChecked;

  RememberMeChanged({required this.isChecked});
}
