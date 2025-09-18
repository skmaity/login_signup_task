import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:login_sign_up_application/bloc/sign_in/sign_in_bloc.dart';
import 'package:login_sign_up_application/components/common_text_field.dart';
import 'package:login_sign_up_application/components/message_component.dart';
import 'package:login_sign_up_application/components/top_header.dart';
import 'package:login_sign_up_application/constants/nav_constants.dart';
import 'package:login_sign_up_application/pages/dash_board/chat_bot_page.dart';
import 'package:login_sign_up_application/pages/login/login_page.dart';
import 'package:login_sign_up_application/theme/app_theme.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  TextEditingController fullNameController = TextEditingController();
  TextEditingController emailAddressController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();

  @override
  void initState() {
    context.read<SignInBloc>().add(
      SignUpPageInitilaCall(
        confirmPasswordController.text.trim(),
        emailAddressController.text.trim(),
        fullNameController.text.trim(),
        passwordController.text.trim(),
      ),
    );
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    // bool isChecked = false;

    return BlocBuilder<SignInBloc, SignInState>(
      builder: (context, state) {
        return Scaffold(
          body: SingleChildScrollView(
            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  children: [
                    TopHeader(
                      onTap: () {
                        Navigator.pop(context);
                      },
                    ),

                    Text(
                      'Sign up',

                      style: GoogleFonts.roboto(
                        fontSize: 30,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    SizedBox(height: 12),
                    Text(
                      'Create your account by entering your\nname, email, and password.',
                      textAlign: TextAlign.center,
                      style: GoogleFonts.roboto(
                        fontSize: 14,
                        color: Colors.grey[600],
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    SizedBox(height: 36),

                    CommonTextField(
                      controller: fullNameController,
                      onChanged: (p0) {
                        context.read<SignInBloc>().add(
                          SignUpIsValid(
                            confirmPasswordController.text.trim(),
                            emailAddressController.text.trim(),
                            fullNameController.text.trim(),
                            passwordController.text.trim(),
                          ),
                        );
                      },
                      iconData: Icons.person,
                      hintText: 'Full name',
                    ),
                    SizedBox(height: 20),

                    CommonTextField(
                      onChanged: (p0) {
                        context.read<SignInBloc>().add(
                          SignUpIsValid(
                            confirmPasswordController.text.trim(),
                            emailAddressController.text.trim(),
                            fullNameController.text.trim(),
                            passwordController.text.trim(),
                          ),
                        );
                      },
                      controller: emailAddressController,
                      iconData: Icons.email_rounded,
                      hintText: 'Email address',
                    ),
                    SizedBox(height: 20),
                    CommonTextField(
                      controller: passwordController,
                      isPassword: true,
                      onChanged: (p0) {
                        context.read<SignInBloc>().add(
                          SignUpIsValid(
                            confirmPasswordController.text.trim(),
                            emailAddressController.text.trim(),
                            fullNameController.text.trim(),
                            passwordController.text.trim(),
                          ),
                        );
                      },
                      iconData: Icons.lock,
                      hintText: 'Password',
                    ),
                    SizedBox(height: 20),
                    CommonTextField(
                      onChanged: (p0) {
                        context.read<SignInBloc>().add(
                          SignUpIsValid(
                            confirmPasswordController.text.trim(),
                            emailAddressController.text.trim(),
                            fullNameController.text.trim(),
                            passwordController.text.trim(),
                          ),
                        );
                      },
                      controller: confirmPasswordController,
                      isPassword: true,

                      iconData: Icons.lock_rounded,
                      hintText: 'Confirm password',
                    ),
                    // SizedBox(height: 20),
                    // Row(
                    //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    //   children: [
                    //     Row(
                    //       children: [
                    //         SizedBox(
                    //           width: 26,
                    //           child: Checkbox(
                    //             activeColor: Color(0xff3CB77E),
                    //             side: BorderSide(color: Colors.grey),
                    //             value: isChecked,
                    //             onChanged: (v) {
                    //               isChecked = v!;
                    //               setState(() {});
                    //             },
                    //           ),
                    //         ),
                    //         SizedBox(width: 6),
                    //         Text(
                    //           'Remember me',
                    //           style: GoogleFonts.roboto(
                    //             fontSize: 12,
                    //             color: Colors.black,
                    //             fontWeight: FontWeight.w500,
                    //           ),
                    //         ),
                    //       ],
                    //     ),

                    //     GestureDetector(
                    //       onTap: () {},
                    //       child: Text(
                    //         'forgot password?',
                    //         style: GoogleFonts.roboto(
                    //           fontSize: 12,
                    //           color: Colors.black,
                    //           fontWeight: FontWeight.w500,
                    //         ),
                    //       ),
                    //     ),
                    //   ],
                    // ),
                    SizedBox(height: 30),
                    InkWell(
                      borderRadius: BorderRadius.circular(30),
                      onTap: () async {
                        if (state is SignUpValid) {
                          SharedPreferences pref =
                              await SharedPreferences.getInstance();
                          pref.setBool('login', true);
                          Get.to(
                            () => ChatBotPage(),
                            transition: NavConstants.defaultTrans,
                            curve: NavConstants.defaultCurve,
                            duration: NavConstants.defaultDuration,
                          );
                        } else {
                          CommonMsg.showMsg('Please enter valid details');
                        }
                      },
                      child: Container(
                        height: 55,
                        decoration: BoxDecoration(
                          color:
                              state is SignUpNotValid || state is SignUpInitial
                              ? AppTheme.mainGreen.withAlpha(100)
                              : AppTheme.mainGreen,
                          borderRadius: BorderRadius.circular(30),
                          boxShadow:
                              state is SignUpNotValid || state is SignUpInitial
                              ? []
                              : [
                                  BoxShadow(
                                    color: Colors.grey.withAlpha(100),
                                    blurRadius: 10,
                                    offset: Offset(5, 5),
                                  ),
                                ],
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'Signup',
                              style: GoogleFonts.roboto(
                                fontSize: 16,
                                color: Colors.white,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: 24),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Already have an account? ',
                          style: GoogleFonts.roboto(
                            fontSize: 14,
                            color: Colors.grey[600],
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        SizedBox(width: 6),
                        GestureDetector(
                          onTap: () {
                            Get.to(
                              () => LoginPage(),
                              transition: NavConstants.defaultTrans,
                              curve: NavConstants.defaultCurve,
                              duration: NavConstants.defaultDuration,
                            );
                          },
                          child: Text(
                            'Log in here',
                            style: GoogleFonts.roboto(
                              fontSize: 14,
                              color: Color(0xff3CB77E),
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 25),

                    // Divider(color: Colors.grey[400]),
                    // SizedBox(height: 25),
                    // Text(
                    //   'Or Continue with Account',
                    //   style: GoogleFonts.roboto(
                    //     fontSize: 14,
                    //     color: Colors.grey[600],
                    //     fontWeight: FontWeight.w500,
                    //   ),
                    // ),
                    // SizedBox(height: 25),

                    // Row(
                    //   mainAxisAlignment: MainAxisAlignment.center,
                    //   children: [
                    //     otherAccounts(Icons.facebook, () {
                    //       // Handle Facebook login
                    //     }),
                    //     SizedBox(width: 20),
                    //     otherAccounts(Icons.apple, () {
                    //       // Handle Apple login
                    //     }),
                    //     SizedBox(width: 20),
                    //     otherAccounts(Icons.g_mobiledata, () {
                    //       // Handle Google login
                    //     }),
                    //   ],
                    // ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
