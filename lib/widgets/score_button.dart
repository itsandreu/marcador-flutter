import 'package:material_ui/material_ui.dart';

class ScoreButton extends StatelessWidget {
  final IconData icono;          // Icons.add o Icons.remove
  final Color color;             // color de fondo del botón
  final VoidCallback onPressed;  // función que se ejecuta al pulsar

  const ScoreButton({
    super.key,
    required this.icono,
    required this.color,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    // Material da el color de fondo y InkWell el efecto de pulsación
    return Material(
      color: color,
      child: InkWell(
        onTap: onPressed,
        child: SizedBox(
          width: double.infinity, // ocupa todo el ancho del panel
          child: Center(
            child: Icon(icono, size: 64, color: Colors.white),
          ),
        ),
      ),
    );
  }
}