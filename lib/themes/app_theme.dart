import 'package:material_ui/material_ui.dart';

// Paleta de colores de la aplicación, sacada del mockup
class AppColors {
  // Fondos, bordes y textos neutros
  static const Color fondo = Color(0xFF111317);
  static const Color tarjeta = Color(0xFF24262A);
  static const Color botonReset = Color(0xFF303235);
  static const Color borde = Color(0xFFA7A7A8);
  static const Color textoSecundario = Color(0xFFC3C4C5);

  // Equipo local (azul)
  static const Color azulClaro = Color(0xFF3B82F6);
  static const Color azulOscuro = Color(0xFF2E5EAF);

  // Equipo visitante (rojo)
  static const Color rojoClaro = Color(0xFFDC2626);
  static const Color rojoOscuro = Color(0xFF9B2021);
  static const Color rojoTexto = Color(0xFFEF4444);
}

// Tema global de la aplicación: modo oscuro con los colores del mockup.
class AppTheme {
  static ThemeData get tema => ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: AppColors.fondo,
    colorScheme: const ColorScheme.dark(
      primary: AppColors.azulClaro,           // Color principal de la app
      surface: AppColors.fondo,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.fondo,       // Barra superior del mismo color que el fondo
      foregroundColor: Colors.white,          // Título e iconos en blanco
      elevation: 0,                           // Sin sombra bajo la barra
    ),
  );
}