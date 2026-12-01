import 'package:material_ui/material_ui.dart';
import '../themes/app_theme.dart';

// Cabecera con el resumen del partido: LOCAL 10 VS 21 VISITA.
// Solo muestra datos: los puntos llegan desde la pantalla.
class ScoreHeader extends StatelessWidget {
  final int puntosLocal;
  final int puntosVisita;

  const ScoreHeader({
    super.key,
    required this.puntosLocal,
    required this.puntosVisita,
  });

  // Punto de color que acompaña al nombre de cada equipo
  Widget _punto(Color color) {
    return Container(
      width: 8,
      height: 8,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Tarjeta con fondo gris y borde claro
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: AppColors.tarjeta,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.borde),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Izquierda: ● LOCAL
          Row(children: [
            _punto(AppColors.azulClaro),
            const SizedBox(width: 6),
            const Text('LOCAL', style: TextStyle(color: AppColors.azulClaro, fontSize: 12, fontWeight: FontWeight.bold)),
          ]),
          // Centro: pastilla oscura con 10 VS 21
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            decoration: BoxDecoration(
              color: AppColors.fondo,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(children: [
              Text('$puntosLocal', style: const TextStyle(color: AppColors.azulClaro, fontSize: 16, fontWeight: FontWeight.bold)),
              const SizedBox(width: 12),
              const Text('VS', style: TextStyle(color: AppColors.textoSecundario, fontSize: 11, fontWeight: FontWeight.bold)),
              const SizedBox(width: 12),
              Text('$puntosVisita', style: const TextStyle(color: AppColors.rojoTexto, fontSize: 16, fontWeight: FontWeight.bold)),
            ]),
          ),
          // Derecha: VISITA ●
          Row(children: [
            const Text('VISITA', style: TextStyle(color: AppColors.rojoTexto, fontSize: 12, fontWeight: FontWeight.bold)),
            const SizedBox(width: 6),
            _punto(AppColors.rojoTexto),
          ]),
        ],
      ),
    );
  }
}