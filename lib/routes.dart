import 'package:flutter/material.dart';
import 'pages/splashPage.dart';
import 'pages/daftarPage.dart';
import 'pages/loginPage.dart';
import 'pages/homePage.dart';
import 'pages/linimasaPage.dart';
import 'pages/profilPage.dart';
import 'pages/detailBook.dart';

class Routes {
  static const splash = "/";
  static const login = "/login";
  static const daftar = "/daftar";
  static const home = "/home";
  static const timeline = "/timeline";
  static const profile = "/profile";
  static const detailBook = "/detailBook";

  static Map<String, WidgetBuilder> generateRoute() {
    return {
      splash: (_) => const SplashPage(),
      login: (_) => const LoginPage(),
      daftar: (_) => const DaftarPage(),
      home: (_) => const HomePage(),
      timeline: (_) => const TimelinePage(),
      profile: (_) => const ProfilePage(),
      detailBook: (_) => const DetailBookPage(),
    };
  }
}
