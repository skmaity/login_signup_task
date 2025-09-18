part of 'sign_in_bloc.dart';

class SignInEvent {}

class LoginIsValid extends SignInEvent {
  String? email;
  String? password;
  bool? rememberMe;
  LoginIsValid(this.email, this.password, this.rememberMe);
}

class SignUpIsValid extends SignInEvent {
  String? fullName;
  String? email;
  String? password;
  String? confirmPassword;
  SignUpIsValid(this.confirmPassword, this.email, this.fullName, this.password);
}

class SignUpPageInitilaCall extends SignInEvent {
  String? fullName;
  String? email;
  String? password;
  String? confirmPassword;
  SignUpPageInitilaCall(
    this.confirmPassword,
    this.email,
    this.fullName,
    this.password,
  );
}
