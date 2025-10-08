import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_project/logic/signup/state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SignUPCubit extends Cubit<SignUpStates> {
  SignUPCubit() : super(SignUPInitialState());

  /// function to create account with email & password
  Future signUp({required String email, required String password}) async {
    emit(SignUPLoadingState());
    try {
      await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      emit(SignUPSuccessState());
    } catch (e) {
      emit(SignUPErrorState(errorMessage: e.toString()));
    }
  }

  

}
