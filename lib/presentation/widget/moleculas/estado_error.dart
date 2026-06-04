import 'package:flutter/material.dart';
import '../atomos/botonPrimario.dart';

class EstadoError extends StatelessWidget {
  final String mensaje;
  final VoidCallback onReintentar;

  const EstadoError({
    super.key, 
    required this.mensaje, 
    required this.onReintentar
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.error_outline, 
            size: 60, 
            color: Theme.of(context).colorScheme.error
          ),
          const SizedBox(height: 10),
          Text(
            mensaje, 
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 16),
          ),
          const SizedBox(height: 16),
          CustomButton(
            label: "Reintentar", 
            onPressed: onReintentar, 
            icon: Icons.refresh
          ),
        ],
      ),
    );
  }
}
