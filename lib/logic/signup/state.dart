class SignUpStates {}

class SignUPInitialState extends SignUpStates {}

class SignUPLoadingState extends SignUpStates {}

class SignUPSuccessState extends SignUpStates {}

class SignUPErrorState extends SignUpStates {
  final String errorMessage;
  SignUPErrorState({required this.errorMessage});
}
