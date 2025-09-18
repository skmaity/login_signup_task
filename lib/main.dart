import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:login_sign_up_application/bloc/sign_in/sign_in_bloc.dart';
import 'package:login_sign_up_application/initials.dart';
import 'package:login_sign_up_application/pages/login/login_page.dart';
import 'package:login_sign_up_application/theme/app_theme.dart';

Widget? defaultHome;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  defaultHome = await Initials.whereToGo();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [BlocProvider(create: (context) => SignInBloc())],
      child: GetMaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          scaffoldBackgroundColor: Color(0xffF6F8FA),
          colorSchemeSeed: AppTheme.mainGreen,
        ),
        home: defaultHome ?? LoginPage(),
      ),
    );
  }
}
