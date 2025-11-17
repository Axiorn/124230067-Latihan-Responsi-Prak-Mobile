import 'package:flutter/material.dart';
import 'package:latres_ppam/features/auth/pages/login_page.dart';
import 'package:latres_ppam/features/auth/pages/register_page.dart';
import 'package:latres_ppam/features/home/pages/home_page.dart';
import 'package:latres_ppam/features/detail/pages/detail_page.dart';

class AppRoutes {
  static const String register = '/register';
  static const String login = '/login';
  static const String home = '/home';
  static const String detail = '/detail';

  static Map<String, WidgetBuilder> routes = {
    register: (context) => RegisterPage(),
    login: (context) => LoginPage(),
    home: (context) => HomePage(),
    detail: (context) {
      final args =
          ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;
      return DetailPage(anime: args);
    },
  };
}