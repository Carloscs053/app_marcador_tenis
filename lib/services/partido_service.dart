import 'dart:convert';

import 'package:http/http.dart';
import 'package:marcador_tenis/models/jugador_model.dart';
import 'package:marcador_tenis/models/partido_model.dart';

class PartidoService {
  static final String _baseUrl =
      "https://backend-tenis.onrender.com/api/v1/tenis";

  Future<List<Partido>> getPendientes() async {
    List<Partido> partidos = [];

    Uri uri = Uri.parse('$_baseUrl/pendientes');

    Response response = await get(uri);

    if (response.statusCode != 200) return partidos;

    dynamic jsonResponse = jsonDecode(response.body);

    List<dynamic> listaData = jsonResponse['data'];

    partidos = listaData.map((json) => Partido.fromJson(json)).toList();

    return partidos;
  }

  Future<List<Partido>> getHistoricos() async {
    List<Partido> partidos = [];

    Uri uri = Uri.parse('$_baseUrl/jugados');

    Response response = await get(uri);

    if (response.statusCode != 200) return partidos;

    dynamic jsonResponse = jsonDecode(response.body);

    List<dynamic> listaData = jsonResponse['data'];

    partidos = listaData.map((json) => Partido.fromJson(json)).toList();

    return partidos;
  }

  Future<bool> crearPartido(
    String torneo,
    String ronda,
    bool saque,
    Jugador idJ1,
    Jugador idJ2,
  ) async {
    Uri uri = Uri.parse('$_baseUrl/nuevoPartido');

    final body = {
      "torneo": torneo,
      "ronda": ronda,
      "saque": saque,
      "idJ1": idJ1,
      "idJ2": idJ2,
    };

    Response response = await post(
      uri,
      headers: {"Content-Type": "application/json"},
      body: jsonEncode(body),
    );

    return response.statusCode == 201;
  }

  Future<bool> finalizarPartido(Partido partido) async {
    try {
      Uri uri = Uri.parse('$_baseUrl/${partido.idPartido}/finalizar');

      final bodyMap = partido.toJson();
      final bodyString = jsonEncode(bodyMap);

      Response response = await post(
        uri,
        headers: {"Content-Type": "application/json"},
        body: bodyString,
      );

      return response.statusCode == 201 || response.statusCode == 200;
    } catch (e) {
      return false;
    }
  }
}
