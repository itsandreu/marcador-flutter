import 'package:marcador/themes/app_theme.dart';
import 'package:marcador/widgets/reset_button.dart';
import 'package:marcador/widgets/score_button.dart';
import 'package:marcador/widgets/score_header.dart';
import 'package:marcador/widgets/team_panel.dart';
import 'package:material_ui/material_ui.dart';

class ScoreboardScreen extends StatefulWidget {
  const ScoreboardScreen({super.key});

  @override
  State<ScoreboardScreen> createState() => _ScoreboardScreenState();
}
class _ScoreboardScreenState extends State<ScoreboardScreen> {
  // Estado: puntuación de cada equipo
  int _puntosLocal = 0;
  int _puntosVisita = 0;

  void _reiniciar() {
    setState(() {
      _puntosLocal = 0;
      _puntosVisita = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Cabecera: icono de baloncesto + título «MARCADOR»
      appBar: AppBar(
        title: const Row(
          children: [
            Icon(Icons.sports_basketball),
            SizedBox(width: 8),
            Text('MARCADOR', style: TextStyle(fontWeight: FontWeight.bold)
            ),
          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Cabecera: lee las mismas variables que los paneles
            ScoreHeader(puntosLocal: _puntosLocal, puntosVisita: _puntosVisita),
            const SizedBox(height: 16),
            // Panel del equipo local
            Expanded(
              child: Row (
                children: [
                  Expanded(
                      child: TeamPanel(
                        nombre: 'EQUIPO LOCAL',
                        puntos: _puntosLocal,
                        colorClaro: AppColors.azulClaro,
                        colorOscuro: AppColors.azulOscuro,
                        onSumar: () => setState(() => _puntosLocal++),
                        onRestar: () => setState(() {
                          if (_puntosLocal > 0) _puntosLocal--; // nunca por debajo de 0
                        }),
                      ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: TeamPanel(
                      nombre: 'EQUIPO VISITA',
                      puntos: _puntosVisita,
                      colorClaro: AppColors.rojoClaro,
                      colorOscuro: AppColors.rojoOscuro,
                      onSumar: () => setState(() => _puntosVisita++),
                      onRestar: () => setState(() {
                        if (_puntosVisita > 0) _puntosVisita--; // nunca por debajo de 0
                      }),
                    ),
                  ),
                ],
              )
            ),
            const SizedBox(height: 16),
            ResetButton(onPressed: _reiniciar),
          ],
        ),
      ),
    );
  }
}