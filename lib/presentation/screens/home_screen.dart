import 'package:flutter/material.dart';
import 'package:marcador_tenis/models/partido_model.dart';
import 'package:marcador_tenis/presentation/screens/partido_screen.dart';
import 'package:marcador_tenis/presentation/widgets/partido_card.dart';
import 'package:marcador_tenis/services/partido_service.dart';
import 'package:marcador_tenis/theme/app_theme.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final PartidoService _partidoService = PartidoService();
  late Future<List<Partido>> _partidosFuture;

  @override
  void initState() {
    super.initState();
    _cargarPartidos();
  }

  void _cargarPartidos() {
    setState(() {
      _partidosFuture = _partidoService.getPendientes();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('F3 Tenis'),
        actions: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.settings)),
          const CircleAvatar(
            backgroundImage: NetworkImage("https://i.pravatar.cc/150?img=12"),
            radius: 18,
          ),
          const SizedBox(width: 16),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Bienvenido, \nJuez de Silla",
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.w900,
                  height: 1.1,
                  color: AppTheme.textoNegro,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                "Todo listo para el partido en la Pista Central",
                style: TextStyle(
                  color: Colors.green,
                  fontWeight: FontWeight.w500,
                ),
              ),

              const SizedBox(height: 20),

              Container(
                height: 200,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  image: const DecorationImage(
                    image: NetworkImage(
                      "https://images.unsplash.com/photo-1622279457486-62dcc4a431d6?q=80&w=1000&auto=format&fit=crop",
                    ),
                    fit: BoxFit.cover,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 10,
                      offset: Offset(0, 5),
                    ),
                  ],
                ),
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    gradient: LinearGradient(
                      begin: Alignment.bottomRight,
                      colors: [
                        Colors.black.withOpacity(0.5),
                        Colors.transparent,
                      ],
                    ),
                  ),
                  alignment: Alignment.bottomLeft,
                  padding: const EdgeInsets.all(16),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.3),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.location_on, color: Colors.white, size: 16),
                        SizedBox(width: 4),
                        Text(
                          "Wimbledon, Pista Central",
                          style: TextStyle(color: Colors.white, fontSize: 12),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 30),

              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton.icon(
                  onPressed: () async {
                    final pendientes = await _partidoService.getPendientes();

                    if (pendientes.isNotEmpty) {
                      final siguientePartido = pendientes.first;

                      await Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                              PartidoScreen(partido: siguientePartido),
                        ),
                      );

                      _cargarPartidos();
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text(
                            "¡Todo al día! No hay partidos pendeintes.",
                          ),
                          backgroundColor: Colors.green,
                        ),
                      );
                    }
                  },
                  icon: const Icon(Icons.sports_tennis),
                  label: const Text(
                    "Arbitrar el siguiente partido",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ),
              ),

              const SizedBox(height: 30),
              const Text(
                "Próximos Partidos",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),

              FutureBuilder<List<Partido>>(
                future: _partidosFuture,
                builder: (context, snapshot) {
                  if (!snapshot.hasData || snapshot.data!.isEmpty) {
                    return const Text("No hay partidos programados");
                  }

                  return ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: snapshot.data!.length,
                    itemBuilder: (context, index) {
                      final partido = snapshot.data![index];

                      return PartidoCardWidget(
                        partido: partido,
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => PartidoScreen(partido: partido),
                          ),
                        ).then((_) => _cargarPartidos()),
                      );
                    },
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
