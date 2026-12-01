import 'package:material_ui/material_ui.dart';

import 'screens/scoreboard_screen.dart';
import 'themes/app_theme.dart';


void main() {
  runApp(const MarcadorApp());
}
class MarcadorApp extends StatelessWidget {
  const MarcadorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Marcador',
      debugShowCheckedModeBanner: false, // Quita la etiqueta «DEBUG» de la esquina
      theme: AppTheme.tema,              // Tema definido en themes/app_theme.dart
      home: const ScoreboardScreen(),    // Pantalla inicial
    );
  }
}