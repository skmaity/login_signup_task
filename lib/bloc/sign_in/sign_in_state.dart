part of 'sign_in_bloc.dart';

class SignInState {}

class LogInInitial extends SignInState {
  String? email;
  String? password;
  bool? rememberMe;
  LogInInitial(this.email, this.password, this.rememberMe);
}

class LoginValid extends SignInState {
  String? email;
  String? password;
  bool? rememberMe;
  LoginValid(this.email, this.password, this.rememberMe);
}

class LoginNotValid extends SignInState {
  String? email;
  String? password;
  bool? rememberMe;
  LoginNotValid(this.email, this.password, this.rememberMe);
}

class SignUpInitial extends SignInState {
  String? fullName;
  String? email;
  String? password;
  String? confirmPassword;
  SignUpInitial(this.confirmPassword, this.email, this.fullName, this.password);
}

class SignUpNotValid extends SignInState {
  String? fullName;
  String? email;
  String? password;
  String? confirmPassword;
  SignUpNotValid(
    this.confirmPassword,
    this.email,
    this.fullName,
    this.password,
  );
}

class SignUpValid extends SignInState {
  String? fullName;
  String? email;
  String? password;
  String? confirmPassword;
  SignUpValid(this.confirmPassword, this.email, this.fullName, this.password);
}
