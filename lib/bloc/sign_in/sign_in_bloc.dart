import 'package:flutter_bloc/flutter_bloc.dart';
part 'sign_in_event.dart';
part 'sign_in_state.dart';

class SignInBloc extends Bloc<SignInEvent, SignInState> {
  SignInBloc() : super(LogInInitial('', '', false)) {
    // Login check
    on<LoginIsValid>((event, emit) {
      // Email validation regex pattern
      final emailRegex = RegExp(
        r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
      );

      // Check if both email and password are not empty and email is valid
      if (event.email != null &&
          event.password != null &&
          event.email!.isNotEmpty &&
          event.password!.isNotEmpty &&
          emailRegex.hasMatch(event.email!)) {
        emit(LoginValid(event.email, event.password, event.rememberMe));
      } else {
        emit(LoginNotValid(event.email, event.password, event.rememberMe));
      }
    });

    // others

    on<SignUpIsValid>((event, emit) {
      // Check if all fields are not empty
      bool allFieldsFilled =
          event.fullName!.isNotEmpty &&
          event.email!.isNotEmpty &&
          event.password!.isNotEmpty &&
          event.confirmPassword!.isNotEmpty;

      // Email validation using regex
      bool isEmailValid = RegExp(
        r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
      ).hasMatch(event.email!);

      // Password validation - at least 4 characters
      bool isPasswordValid = event.password!.length >= 4;

      // Check if password and confirm password match
      bool passwordsMatch = event.password == event.confirmPassword;

      // All validations must pass
      if (allFieldsFilled &&
          isEmailValid &&
          isPasswordValid &&
          passwordsMatch) {
        emit(
          SignUpValid(
            event.confirmPassword!,
            event.email!,
            event.fullName!,
            event.password!,
          ),
        );
      } else {
        emit(
          SignUpNotValid(
            event.confirmPassword!,
            event.email!,
            event.fullName!,
            event.password!,
          ),
        );
      }
    });
    // initial call for sign up
    on<SignUpPageInitilaCall>((event, emit) {
      emit(
        SignUpInitial(
          event.confirmPassword,
          event.email,
          event.fullName,
          event.password,
        ),
      );
    });
  }
}
