part of 'auth_bloc.dart';

abstract class AuthEvent {
  const AuthEvent();
}

class AppStarted extends AuthEvent {}

class SignInRequest extends AuthEvent {
  final String email;
  final String password;

  const SignInRequest(this.email, this.password);
}

class SignUpRequest extends AuthEvent {
  final String name;
  final String email;
  final String password;

  const SignUpRequest(this.name, this.email, this.password);
}

class ForgotPasswordRequested extends AuthEvent {
  final String email;

  ForgotPasswordRequested(this.email);
}

class OtpVerifyRequest extends AuthEvent {
  final String otpCode;

  OtpVerifyRequest(this.otpCode);
}

class TogglePasswordVisibilityEvent extends AuthEvent {
  final bool isVisible;

  TogglePasswordVisibilityEvent(this.isVisible);
}

class ToggleConfirmPasswordVisibilityEvent extends AuthEvent {
  final bool isVisible;

  ToggleConfirmPasswordVisibilityEvent(this.isVisible);
}

class RememberMeEvent extends AuthEvent {
  final bool isChecked;

  RememberMeEvent(this.isChecked);
}

class SplashState extends AuthState {
  final bool showSplash;

  SplashState({this.showSplash = true});
}

class HideSplashEvent extends AuthEvent {}

class GoogleSignInRequested extends AuthEvent {}
