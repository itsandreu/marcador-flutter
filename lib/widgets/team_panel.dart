import 'package:material_ui/material_ui.dart';
import 'score_button.dart';

// Panel de un equipo: botón +, puntuación, botón − y nombre.
// Se usa dos veces (local y visitante) cambiando solo los parámetros.
class TeamPanel extends StatelessWidget {
  final String nombre;           // texto del pie, p. ej. 'EQUIPO LOCAL'
  final int puntos;              // puntuación que se muestra
  final Color colorClaro;        // color de los botones
  final Color colorOscuro;       // color del número y del pie
  final VoidCallback onSumar;    // qué hacer al pulsar +
  final VoidCallback onRestar;   // qué hacer al pulsar −

  const TeamPanel({
    super.key,
    required this.nombre,
    required this.puntos,
    required this.colorClaro,
    required this.colorOscuro,
    required this.onSumar,
    required this.onRestar,
  });

  @override
  Widget build(BuildContext context) {
    // ClipRRect redondea las esquinas de todo el panel
    return ClipRRect(
      borderRadius: BorderRadius.circular(26),
      child: Column(
        children: [
          // Botón +
          Expanded(
            flex: 2,
            child: ScoreButton(icono: Icons.add, color: colorClaro, onPressed: onSumar),
          ),
          // Puntuación
          Expanded(
            flex: 5,
            child: Container(
              color: colorOscuro,
              width: double.infinity,
              alignment: Alignment.center,
              child: Text(
                '$puntos',
                style: const TextStyle(fontSize: 96, fontWeight: FontWeight.bold, color: Colors.white),
              ),
            ),
          ),
          // Botón −
          Expanded(
            flex: 2,
            child: ScoreButton(icono: Icons.remove, color: colorClaro, onPressed: onRestar),
          ),
          // Pie con el nombre del equipo
          Container(
            color: colorOscuro,
            height: 32,
            width: double.infinity,
            alignment: Alignment.center,
            child: Text(
              nombre,
              style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }
}