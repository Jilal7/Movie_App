import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:task11/helper/constant/constants_resource.dart';
import 'package:task11/helper/constant/strings_resource.dart';

import '../../../helper/constant/dimensions_resource.dart';
import '../../../repository/auth_repository.dart';

part 'auth_event.dart';

part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthRepository authRepository;

  AuthBloc({required this.authRepository}) : super(AuthInitial()) {
    on<AppStarted>(_appStarted);
    on<SignUpRequest>(_signUp);
    on<SignInRequest>(_logIn);
    on<GoogleSignInRequested>(_googleSignIn);
    on<ForgotPasswordRequested>(_onForgotPasswordRequested);
    on<OtpVerifyRequest>(_onOtpVerify);
    on<TogglePasswordVisibilityEvent>(_onPasswordVisibility);
    on<ToggleConfirmPasswordVisibilityEvent>(_onConfirmPasswordVisibility);
    on<RememberMeEvent>(_onRememberMe);
    on<HideSplashEvent>(_onSplahVisible);
  }

  bool _isPasswordVisible = false;
  bool _isConfirmPasswordVisible = false;
  bool _isRememberMeChecked = false;

  Future<void> _appStarted(AppStarted event, Emitter<AuthState> emit) async {
    emit(SplashState(showSplash: true));
    await Future.delayed(Duration(seconds: DimensionsResources.INT_3));
    final user = authRepository.getCurrentUser();
    if (user != null) {
      emit(Authenticated(user));
    } else {
      emit(Unauthenticated());
    }
  }

  Future<void> _signUp(SignUpRequest event, Emitter<AuthState> emit) async {
    emit(AuthLoading());
    try {
      final user = await authRepository.signUp(
        event.name,
        event.email,
        event.password,
      );
      if (user != null) {
        emit(Authenticated(user));
      } else {
        emit(AuthError(StringResources.STR_INVALID_CREDENTIAL));
      }
    } on FirebaseAuthException catch (e) {
      String errorMessage;
      switch (e.code) {
        case ConstantResources.EMAIL_ALREADY_IN_USE:
          errorMessage = StringResources.STR_EMAIL_ALREADY_IN_USE_MSG;
          break;
        case ConstantResources.INVALID_EMAIL:
          errorMessage = StringResources.STR_INVALID_EMAIL_MSG;
          break;
        case ConstantResources.WEAK_PASSWORD:
          errorMessage = StringResources.STR_WEAK_PASSWORD_MSG;
          break;
        case ConstantResources.OPERATION_NOT_ALLOWED:
          errorMessage = StringResources.STR_OPERATION_NOT_ALLOWED_MSG;
          break;
        case ConstantResources.NETWORK_ERROR:
          errorMessage = StringResources.STR_NETWORK_ERROR_MSG;
          break;
        default:
          errorMessage = StringResources.STR_CREATION_ERROR_MSG;
          break;
      }
      emit(AuthError(errorMessage));
    }
  }

  Future<void> _logIn(SignInRequest event, Emitter<AuthState> emit) async {
    emit(AuthLoading());
    try {
      final user = await authRepository.signIn(event.email, event.password);
      if (user != null) {
        emit(Authenticated(user));
      } else {
        emit(AuthError(StringResources.STR_LOGIN_ERROR_MSG));
      }
    } on FirebaseAuthException catch (e) {
      String errorMessage;
      switch (e.code) {
        case ConstantResources.USER_NOT_FOUND:
          errorMessage = StringResources.STR_USER_NOT_FOUND_MSG;
          break;
        case ConstantResources.WRONG_PASSWORD:
          errorMessage = StringResources.STR_WRONG_PASSWORD_MSG;
          break;
        case ConstantResources.INVALID_EMAIL:
          errorMessage = StringResources.STR_INVALID_EMAIL_MSG;
          break;
        case ConstantResources.NETWORK_ERROR:
          errorMessage = StringResources.STR_NETWORK_ERROR_MSG;
          break;
        case ConstantResources.INVALID_CREDENTIAL:
          errorMessage = StringResources.STR_INVALID_CREDENTIAL_MSG;
          break;
        default:
          errorMessage = StringResources.STR_LOGIN_ERROR_MSG;
          break;
      }
      emit(AuthError(errorMessage));
    }
  }

  Future<void> _googleSignIn(
    GoogleSignInRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());
    try {
      final user = await authRepository.signInWithGoogle();
      if (user != null) {
        emit(Authenticated(user));
      } else {
        emit(AuthError(StringResources.STR_GOOGLE_SIGNIN_FAILED));
      }
    } on FirebaseAuthException catch (e) {
      String errorMessage;
      switch (e.code) {
        case ConstantResources.NETWORK_ERROR:
          errorMessage = StringResources.STR_NETWORK_ERROR_MSG;
          break;
        case ConstantResources.INVALID_CREDENTIAL:
          errorMessage = StringResources.STR_INVALID_CREDENTIAL_MSG;
          break;
        default:
          errorMessage = StringResources.STR_GOOGLE_SIGNIN_FAILED;
          break;
      }
      emit(AuthError(errorMessage));
    }
  }

  Future<void> _onForgotPasswordRequested(
    ForgotPasswordRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());
    try {
      await authRepository.sendOtpToEmail(event.email);
      emit(ForgotPasswordSuccess());
    } catch (e) {
      emit(AuthError(StringResources.STR_SEND_OTP_FAILED));
    }
  }

  Future<void> _onOtpVerify(
    OtpVerifyRequest event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());
    try {
      bool result = await authRepository.verifyOtp(event.otpCode);
      if (result) {
        emit((OtpVerifySuccess()));
      } else {
        emit(AuthError(StringResources.STR_INVALID_OTP));
      }
    } catch (e) {
      emit(AuthError(StringResources.STR_INVALID_OTP));
    }
  }

  Future<void> _onPasswordVisibility(
    TogglePasswordVisibilityEvent event,
    Emitter<AuthState> emit,
  ) async {
    _isPasswordVisible = event.isVisible;
    emit(
      PasswordVisibilityChanged(
        isPasswordVisible: _isPasswordVisible,
        isConfirmPasswordVisible: _isConfirmPasswordVisible,
      ),
    );
  }

  Future<void> _onConfirmPasswordVisibility(
    ToggleConfirmPasswordVisibilityEvent event,
    Emitter<AuthState> emit,
  ) async {
    _isConfirmPasswordVisible = event.isVisible;
    emit(
      PasswordVisibilityChanged(
        isPasswordVisible: _isPasswordVisible,
        isConfirmPasswordVisible: _isConfirmPasswordVisible,
      ),
    );
  }

  Future<void> _onRememberMe(
    RememberMeEvent event,
    Emitter<AuthState> emit,
  ) async {
    _isRememberMeChecked = event.isChecked;
    emit(RememberMeChanged(isChecked: _isRememberMeChecked));
  }

  void _onSplahVisible(HideSplashEvent event, Emitter<AuthState> emit) {
    emit(SplashState(showSplash: false));
  }
}
