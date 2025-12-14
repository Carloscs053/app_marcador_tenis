import 'package:flutter/material.dart';
import 'package:marcador_tenis/models/partido_model.dart';

class PartidoCardWidget extends StatelessWidget {
  final Partido partido;
  final VoidCallback onTap;

  const PartidoCardWidget({
    super.key,
    required this.partido,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ListTile(
        onTap: onTap,
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        leading: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Colors.blue.shade50,
            shape: BoxShape.circle,
          ),
          child: const Icon(Icons.schedule, color: Colors.blue),
        ),
        title: const Text(
          "Próximo Partido",
          style: TextStyle(fontSize: 12, color: Colors.grey),
        ),
        subtitle: Text(
          "${partido.j1.nombre} VS ${partido.j2.nombre}",
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        trailing: const Icon(
          Icons.arrow_forward_ios,
          size: 14,
          color: Colors.grey,
        ),
      ),
    );
  }
}
