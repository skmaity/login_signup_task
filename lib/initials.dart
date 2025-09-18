import 'package:flutter/widgets.dart';
import 'package:login_sign_up_application/pages/dash_board/chat_bot_page.dart';
import 'package:login_sign_up_application/pages/login/login_page.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Initials {
  static Future<Widget> whereToGo() async {
    SharedPreferences pref = await SharedPreferences.getInstance();
    bool isLogin = pref.getBool('login') ?? false;
    if (isLogin) {
      return ChatBotPage();
    } else {
      return LoginPage();
    }
  }
}
