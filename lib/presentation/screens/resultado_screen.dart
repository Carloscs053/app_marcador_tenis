import 'package:flutter/material.dart';
import 'package:marcador_tenis/models/partido_model.dart';
import 'package:marcador_tenis/presentation/screens/partido_screen.dart';
import 'package:marcador_tenis/services/partido_service.dart';
import 'package:marcador_tenis/theme/app_theme.dart';

class ResultadoScreen extends StatefulWidget {
  final Partido partido;
  const ResultadoScreen({super.key, required this.partido});

  @override
  State<ResultadoScreen> createState() => _ResultadoScreenState();
}

class _ResultadoScreenState extends State<ResultadoScreen> {
  final PartidoService _service = PartidoService();
  bool _guardando = false;

  Future<void> _procesarPartido({required bool irSiguiente}) async {
    if (_guardando) return;

    setState(() => _guardando = true);

    bool exito = await _service.finalizarPartido(widget.partido);

    if (!mounted) return;

    if (exito) {
      if (irSiguiente) {
        try {
          final pendientes = await _service.getPendientes();

          if (!mounted) return;

          if (pendientes.isNotEmpty) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (context) => PartidoScreen(partido: pendientes.first),
              ),
            );
          } else {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text(
                  '¡No hay más partidos pendientes! Torneo finalizado.',
                ),
                backgroundColor: Colors.orange,
              ),
            );
            Navigator.popUntil(context, (route) => route.isFirst);
          }
        } catch (e) {
          Navigator.popUntil(context, (route) => route.isFirst);
        }
      } else {
        Navigator.popUntil(context, (route) => route.isFirst);

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Partido registrado en el historial'),
            backgroundColor: Colors.green,
          ),
        );
      }
    } else {
      setState(() => _guardando = false);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Error al guardar resultados"),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final p = widget.partido;
    final ganaJ1 = (p.j1.sets ?? 0) > (p.j2.sets ?? 0);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Resumen del Partido"),
        centerTitle: false,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Resultado Final",
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.w900),
            ),
            Row(
              children: [
                const Icon(
                  Icons.access_time,
                  size: 16,
                  color: AppTheme.verdeNeon,
                ),
                const SizedBox(width: 8),
                const Spacer(),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.green.shade50,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text(
                    "PARTIDO FINALIZADO",
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                      color: Colors.green,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 30),

            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
              ),
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  const Row(
                    children: [
                      Expanded(
                        flex: 3,
                        child: Text(
                          "JUGADOR",
                          style: TextStyle(
                            fontSize: 10,
                            color: Colors.grey,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      Expanded(
                        child: Center(
                          child: Text(
                            "1",
                            style: TextStyle(
                              fontSize: 10,
                              color: Colors.grey,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        child: Center(
                          child: Text(
                            "2",
                            style: TextStyle(
                              fontSize: 10,
                              color: Colors.grey,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        child: Center(
                          child: Text(
                            "3",
                            style: TextStyle(
                              fontSize: 10,
                              color: Colors.grey,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const Divider(height: 30),

                  _ScoreRow(
                    nombre: p.j1.nombre ?? "J1",
                    foto: p.j1.foto,
                    juegos: p.j1.juegos,
                    esGanador: ganaJ1,
                  ),
                  const SizedBox(height: 20),

                  _ScoreRow(
                    nombre: p.j2.nombre ?? "J2",
                    foto: p.j2.foto,
                    juegos: p.j2.juegos,
                    esGanador: !ganaJ1,
                  ),
                ],
              ),
            ),

            const Spacer(),

            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () {
                      _procesarPartido(irSiguiente: false);
                    },
                    icon: const Icon(Icons.home, color: Colors.black),
                    label: const Text(
                      "Volver al menú",
                      style: TextStyle(color: Colors.black),
                    ),
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 20),
                      side: const BorderSide(color: Colors.grey),
                    ),
                  ),
                ),
                const SizedBox(width: 20),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () {
                      _procesarPartido(irSiguiente: false);
                    },
                    icon: const Icon(Icons.arrow_forward_ios),
                    label: _guardando
                        ? const CircularProgressIndicator(color: Colors.black)
                        : const Text("Siguiente partido"),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppTheme.verdeNeon,
                      foregroundColor: Colors.black,
                      padding: const EdgeInsets.symmetric(vertical: 20),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _ScoreRow extends StatelessWidget {
  final String nombre;
  final String? foto;
  final List<int> juegos;
  final bool esGanador;

  const _ScoreRow({
    required this.nombre,
    required this.foto,
    required this.juegos,
    required this.esGanador,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CircleAvatar(backgroundImage: NetworkImage(foto ?? "")),
        const SizedBox(width: 10),
        Expanded(
          flex: 3,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                nombre,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              if (esGanador)
                const Text(
                  "Ganador",
                  style: TextStyle(
                    color: Colors.green,
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                  ),
                ),
            ],
          ),
        ),

        ...List.generate(3, (index) {
          int puntaje = index < juegos.length ? juegos[index] : 0;
          return Expanded(
            child: Center(
              child: Text(
                index < juegos.length ? "$puntaje" : "-",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: puntaje >= 6 ? Colors.black : Colors.grey,
                ),
              ),
            ),
          );
        }),
      ],
    );
  }
}
