import 'package:material_ui/material_ui.dart';
import '../themes/app_theme.dart';

// Botón RESET que pone los dos marcadores a 0.
// Como los demás widgets, no sabe qué hace: la pantalla le pasa la función.
class ResetButton extends StatelessWidget {
  final VoidCallback onPressed;

  const ResetButton({super.key, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 180,
      height: 40,
      child: OutlinedButton.icon(
        onPressed: onPressed,
        icon: const Icon(Icons.refresh),
        label: const Text('RESET', style: TextStyle(fontWeight: FontWeight.bold)),
        style: OutlinedButton.styleFrom(
          backgroundColor: AppColors.botonReset,
          foregroundColor: Colors.white,              // color del icono y del texto
          side: const BorderSide(color: AppColors.borde),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
      ),
    );
  }
}