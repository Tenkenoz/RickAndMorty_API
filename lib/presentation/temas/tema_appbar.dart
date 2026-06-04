import 'package:flutter/material.dart';
import 'esquema_color.dart';

class TemaAppbar {
  static const AppBarTheme tema = AppBarTheme(
    backgroundColor: ColoresApp.primario,
    foregroundColor: ColoresApp.onPrimario,
    centerTitle: true,
    elevation: 4,
    shadowColor: Colors.black26,
    scrolledUnderElevation: 2,
    titleTextStyle: TextStyle(
      fontSize: 22,
      fontWeight: FontWeight.bold,
      color: ColoresApp.onPrimario,
    ),
    iconTheme: IconThemeData(color: ColoresApp.onPrimario),
  );
}
