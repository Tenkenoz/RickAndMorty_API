import 'package:flutter/material.dart';
import 'esquema_color.dart';

class TemaFormularios {
  static final campoTexto = InputDecorationTheme(
    filled: true,
    fillColor: Colors.white,
    labelStyle: const TextStyle(color: ColoresApp.onSuperficieVariante),
    hintStyle: TextStyle(color: ColoresApp.onSuperficieVariante.withOpacity(0.5)),
    prefixIconColor: ColoresApp.secundario,
    suffixIconColor: ColoresApp.secundario,
    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: const BorderSide(color: ColoresApp.borde),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: const BorderSide(color: ColoresApp.borde),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: const BorderSide(color: ColoresApp.secundario, width: 2),
    ),
    errorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: const BorderSide(color: ColoresApp.error),
    ),
  );
}
