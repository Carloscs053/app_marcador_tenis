import 'package:flutter/material.dart';
import 'package:marcador_tenis/controller/tenis_controller.dart';
import 'package:marcador_tenis/models/jugador_model.dart';
import 'package:marcador_tenis/models/partido_model.dart';
import 'package:marcador_tenis/presentation/screens/resultado_screen.dart';
import 'package:marcador_tenis/theme/app_theme.dart';

class PartidoScreen extends StatefulWidget {
  final Partido partido;
  const PartidoScreen({super.key, required this.partido});

  @override
  State<PartidoScreen> createState() => _PartidoScreenState();
}

class _PartidoScreenState extends State<PartidoScreen> {
  final TenisController _controller = TenisController();

  void _sumarPunto(bool esJ1) {
    setState(() {
      _controller.sumarPunto(widget.partido, esJ1);

      if ((widget.partido.j1.sets ?? 0) == 2 ||
          (widget.partido.j2.sets ?? 0) == 2) {
        Future.delayed(const Duration(milliseconds: 500), () {
          if (mounted) {
            _irAResultados();
          }
        });
      }
    });
  }

  void _irAResultados() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => ResultadoScreen(partido: widget.partido),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final p = widget.partido;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "${p.torneo} - ${p.ronda}",
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const Text(
              "Pista I.E.S. Fernando III",
              style: TextStyle(fontSize: 12, color: Colors.grey),
            ),
          ],
        ),
        actions: [
          TextButton.icon(
            onPressed: _irAResultados,
            icon: const Icon(Icons.flag, color: Colors.red),
            label: const Text("Terminar", style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        child: Row(
          children: [
            Expanded(
              child: _JugadorColumn(
                jugador: p.j1,
                esTieBreak: p.tiebreak,
                colorBarra: Colors.blue,
                onPunto: () => _sumarPunto(true),
              ),
            ),

            Container(width: 1, color: Colors.grey.shade200),

            Expanded(
              child: _JugadorColumn(
                jugador: p.j2,
                esTieBreak: p.tiebreak,
                colorBarra: Colors.orange,
                onPunto: () => _sumarPunto(false),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _JugadorColumn extends StatelessWidget {
  final Jugador jugador;
  final bool esTieBreak;
  final Color colorBarra;
  final VoidCallback onPunto;
  final TenisController _controller = TenisController();

  _JugadorColumn({
    required this.jugador,
    required this.esTieBreak,
    required this.colorBarra,
    required this.onPunto,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border(left: BorderSide(color: colorBarra, width: 6)),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10),
        ],
      ),
      child: Column(
        children: [
          const SizedBox(height: 20),
          CircleAvatar(
            radius: 30,
            backgroundImage: NetworkImage(jugador.foto ?? ""),
          ),
          const SizedBox(height: 10),
          Text(
            jugador.nombre ?? "Jugador",
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey.shade300),
              borderRadius: BorderRadius.circular(4),
            ),
          ),

          const SizedBox(height: 30),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: jugador.juegos
                .map(
                  (j) => Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Column(
                      children: [
                        const Text(
                          "JUEGO",
                          style: TextStyle(fontSize: 10, color: Colors.grey),
                        ),
                        Text(
                          "$j",
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                )
                .toList(),
          ),

          const Spacer(),
          const Text(
            "PUNTOS ACTUALES",
            style: TextStyle(
              fontSize: 12,
              letterSpacing: 2,
              color: Colors.grey,
            ),
          ),

          Text(
            _controller.obtenerPuntuacionVisual(jugador.puntos, esTieBreak),
            style: const TextStyle(
              fontSize: 100,
              fontWeight: FontWeight.w900,
              height: 1,
            ),
          ),

          const Spacer(),

          Padding(
            padding: const EdgeInsets.all(20),
            child: SizedBox(
              width: double.infinity,
              height: 70,
              child: ElevatedButton.icon(
                onPressed: onPunto,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.verdeNeon,
                  foregroundColor: Colors.black,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadiusGeometry.circular(16),
                  ),
                  elevation: 0,
                ),
                icon: const Icon(Icons.add_circle_outline, size: 30),
                label: const Text(
                  "PUNTO",
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.w900),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
