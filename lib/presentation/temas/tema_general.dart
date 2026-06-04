import 'package:flutter/material.dart';
import 'esquema_color.dart';
import 'tema_botones.dart';
import 'tipografia.dart';
import 'tema_appbar.dart';
import 'tema_formularios.dart';

class TemaGeneral {
  static ThemeData claro = ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: ColoresApp.primario,
      primary: ColoresApp.primario,
      onPrimary: ColoresApp.onPrimario,
      primaryContainer: ColoresApp.primarioContenedor,
      onPrimaryContainer: ColoresApp.onPrimarioContenedor,
      secondary: ColoresApp.secundario,
      onSecondary: ColoresApp.onSecundario,
      secondaryContainer: ColoresApp.secundarioContenedor,
      onSecondaryContainer: ColoresApp.onSecundarioContenedor,
      error: ColoresApp.error,
      onError: ColoresApp.onError,
      surface: ColoresApp.superficie,
      onSurface: ColoresApp.onSuperficie,
      surfaceVariant: ColoresApp.superficieVariante,
      onSurfaceVariant: ColoresApp.onSuperficieVariante,
      outline: ColoresApp.borde,
    ),
    textTheme: Tipografia.tema,
    appBarTheme: TemaAppbar.tema,
    elevatedButtonTheme: TemaBotones.botonPrincipal,
    outlinedButtonTheme: TemaBotones.botonSecundario,
    inputDecorationTheme: TemaFormularios.campoTexto,
    scaffoldBackgroundColor: ColoresApp.fondo,
    cardTheme: CardThemeData(
      color: Colors.white,
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    ),
    checkboxTheme: CheckboxThemeData(
      fillColor: WidgetStateProperty.resolveWith<Color?>((states) {
        if (states.contains(WidgetState.selected)) {
          return ColoresApp.secundario;
        }
        return null;
      }),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
    ),
  );
}
