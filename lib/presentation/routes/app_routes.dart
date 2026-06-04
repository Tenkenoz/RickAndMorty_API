import 'package:flutter/material.dart';
import '../view/home_page.dart';
import '../view/detail_page.dart';

class AppRoutes {
  static const String home = "/";
  static const String detail = "/detalle";

  static Map<String, WidgetBuilder> routes = {
    home: (_) => const HomePage(),
    detail: (_) => const DetailPage()
  };
}
