import 'dart:convert';

import 'package:http/http.dart';
import 'package:marcador_tenis/models/jugador_model.dart';

class JugadorService {
  static final String _baseUrl =
      "https://backend-tenis.onrender.com/api/v1/tenis";

  Future<List<Jugador>> getJugadores() async {
    List<Jugador> jugadores = [];

    Uri uri = Uri.parse('$_baseUrl/jugadores');

    Response response = await get(uri);

    if (response.statusCode != 200) return jugadores;

    dynamic jsonResponse = jsonDecode(response.body);

    List<dynamic> listaData = jsonResponse['data'];

    jugadores = listaData.map((json) => Jugador.fromJson(json)).toList();

    return jugadores;
  }

  Future<Jugador?> getJugadorById(String id) async {
    Uri uri = Uri.parse('$_baseUrl/jugadores/$id');

    Response response = await get(uri);

    if (response.statusCode != 200) return null;

    dynamic jugadorData = jsonDecode(response.body);

    return Jugador.fromJson(jugadorData);
  }

  Future<bool> crearJugador(String nombre, String foto) async {
    Uri uri = Uri.parse('$_baseUrl/nuevoJugador');

    final body = {"nombre": nombre, "foto": foto};

    Response response = await post(
      uri,
      headers: {"Content-Type": "application/json"},
      body: jsonEncode(body),
    );

    return response.statusCode == 201;
  }
}
