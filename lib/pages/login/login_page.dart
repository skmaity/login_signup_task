import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:login_sign_up_application/bloc/sign_in/sign_in_bloc.dart';
import 'package:login_sign_up_application/components/common_text_field.dart';
import 'package:login_sign_up_application/components/message_component.dart';
import 'package:login_sign_up_application/components/top_header.dart';
// import 'package:login_sign_up_application/components/top_header.dart';
import 'package:login_sign_up_application/constants/nav_constants.dart';
import 'package:login_sign_up_application/pages/dash_board/chat_bot_page.dart';
import 'package:login_sign_up_application/pages/login/sign_up_page.dart';
import 'package:login_sign_up_application/theme/app_theme.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  bool isChecked = false;

  TextEditingController emailController = TextEditingController();
  TextEditingController paswwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SignInBloc, SignInState>(
      builder: (context, state) {
        // if (state is LogInInitial) {
        //   emailController.text = state.email ?? '';
        //   paswwordController.text = state.password ?? '';
        // }
        return Scaffold(
          body: SingleChildScrollView(
            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  children: [
                    Opacity(
                      opacity: 0,
                      child: TopHeader(
                        onTap: () {
                          // Navigator.pop(context);
                        },
                      ),
                    ),
                    Text(
                      'Log in',

                      style: GoogleFonts.roboto(
                        fontSize: 30,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    SizedBox(height: 12),
                    Text(
                      'Enter your email and password to securely access\nyour account and manage your services.',
                      textAlign: TextAlign.center,
                      style: GoogleFonts.roboto(
                        fontSize: 14,
                        color: Colors.grey[600],
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    SizedBox(height: 36),
                    CommonTextField(
                      onChanged: (p0) {
                        context.read<SignInBloc>().add(
                          LoginIsValid(
                            emailController.text.trim(),
                            paswwordController.text.trim(),
                            isChecked,
                          ),
                        );
                      },
                      controller: emailController,
                      iconData: Icons.email_rounded,
                      hintText: 'Email address',
                    ),
                    SizedBox(height: 20),
                    CommonTextField(
                      isPassword: true,
                      onChanged: (p0) {
                        context.read<SignInBloc>().add(
                          LoginIsValid(
                            emailController.text.trim(),
                            paswwordController.text.trim(),
                            isChecked,
                          ),
                        );
                      },
                      controller: paswwordController,

                      iconData: Icons.lock_rounded,
                      hintText: 'Password',
                    ),
                    SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            SizedBox(
                              width: 26,
                              child: Checkbox(
                                activeColor: AppTheme.mainGreen,
                                side: BorderSide(color: Colors.grey),
                                value: isChecked,
                                onChanged: (v) {
                                  isChecked = v!;
                                  setState(() {});
                                },
                              ),
                            ),
                            SizedBox(width: 6),
                            Text(
                              'Remember me',
                              style: GoogleFonts.roboto(
                                fontSize: 12,
                                color: Colors.black,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),

                        GestureDetector(
                          onTap: () {},
                          child: Text(
                            'forgot password?',
                            style: GoogleFonts.roboto(
                              fontSize: 12,
                              color: Colors.black,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 30),
                    InkWell(
                      borderRadius: BorderRadius.circular(30),
                      onTap: () async {
                        if (state is LoginNotValid || state is LogInInitial) {
                          CommonMsg.showMsg('Please enter valid details');
                        } else {
                          SharedPreferences pref =
                              await SharedPreferences.getInstance();
                          pref.setBool('login', true);
                          Get.to(
                            () => ChatBotPage(),
                            transition: NavConstants.defaultTrans,
                            curve: NavConstants.defaultCurve,
                            duration: NavConstants.defaultDuration,
                          );
                        }
                      },
                      child: Container(
                        height: 55,
                        decoration: BoxDecoration(
                          color: state is LoginNotValid || state is LogInInitial
                              ? AppTheme.mainGreen.withAlpha(100)
                              : AppTheme.mainGreen,
                          borderRadius: BorderRadius.circular(30),
                          boxShadow:
                              state is LoginNotValid || state is LogInInitial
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
                              'Login',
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
                          'Don\'t have an account? ',
                          style: GoogleFonts.roboto(
                            fontSize: 14,
                            color: Colors.grey[600],
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        SizedBox(width: 6),
                        GestureDetector(
                          onTap: () {
                            FocusScope.of(context).unfocus();
                            Get.to(
                              () => SignUpPage(),
                              transition: NavConstants.defaultTrans,
                              curve: NavConstants.defaultCurve,
                              duration: NavConstants.defaultDuration,
                            );
                          },
                          child: Text(
                            'Sign up here',
                            style: GoogleFonts.roboto(
                              fontSize: 14,
                              color: AppTheme.mainGreen,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 25),

                    Divider(color: Colors.grey[400]),
                    SizedBox(height: 25),
                    Text(
                      'Or Continue with Account',
                      style: GoogleFonts.roboto(
                        fontSize: 14,
                        color: Colors.grey[600],
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    SizedBox(height: 25),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        otherAccounts(Icons.facebook, () {
                          // Handle Facebook login
                        }),
                        SizedBox(width: 20),
                        otherAccounts(Icons.apple, () {
                          // Handle Apple login
                        }),
                        SizedBox(width: 20),
                        otherAccounts(Icons.g_mobiledata, () {
                          // Handle Google login
                        }),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget otherAccounts(IconData icon, void Function()? onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(50),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withAlpha(50),

              blurRadius: 10,
              offset: Offset(1, 5),
            ),
          ],
        ),

        child: Padding(
          padding: const EdgeInsets.all(13),
          child: Icon(icon, size: 19),
        ),
      ),
    );
  }
}
