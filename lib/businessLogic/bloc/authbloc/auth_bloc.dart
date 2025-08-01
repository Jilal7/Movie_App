import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../../repository/auth_repository.dart';


part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthRepository authRepository;
  AuthBloc(this.authRepository) : super(AuthInitial()) {
    on<SignInRequest>(_logIn);
    on<SignUpRequest>(_signUp);
  }
  Future<void> _logIn(SignInRequest event,Emitter<AuthState>emit) async{
   emit(AuthLoading());
   try{
     final user=await authRepository.logIn(event.email, event.password);
     emit(Authenticated(user!));

   }
   catch (e) {
     emit(AuthError(e.toString()));
     emit(Unauthenticated());
   }
  }
  Future<void> _signUp(SignUpRequest event,Emitter<AuthState>emit) async{
    emit(AuthLoading());
    try{
      final user=await authRepository.signUp(event.name,event.email, event.password);
      emit(Authenticated(user!));

    }
    catch (e) {
      emit(AuthError(e.toString()));
      emit(Unauthenticated());
    }
  }
}
