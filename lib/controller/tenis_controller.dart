import 'package:marcador_tenis/models/jugador_model.dart';
import 'package:marcador_tenis/models/partido_model.dart';

class TenisController {
  void sumarPunto(Partido partido, bool esJugador1) {
    if (partido.j1.juegos.isEmpty) partido.j1.juegos.add(0);
    if (partido.j2.juegos.isEmpty) partido.j2.juegos.add(0);

    Jugador anotador = esJugador1 ? partido.j1 : partido.j2;
    Jugador rival = esJugador1 ? partido.j2 : partido.j1;

    if (partido.tiebreak) {
      _logicaTieBreak(partido, anotador, rival);
    } else {
      _logicaJuegoNormal(partido, anotador, rival);
    }
  }

  void _logicaJuegoNormal(Partido partido, Jugador anotador, Jugador rival) {
    if (anotador.puntos == 0) {
      anotador.puntos = 15;
    } else if (anotador.puntos == 15) {
      anotador.puntos = 30;
    } else if (anotador.puntos == 30) {
      anotador.puntos = 40;
    } else if (anotador.puntos == 40) {
      if (rival.puntos == 40) {
        anotador.puntos = 45;
      } else if (rival.puntos == 45) {
        rival.puntos = 40;
      } else {
        _ganaJuego(partido, anotador, rival);
      }
    } else if (anotador.puntos == 45) {
      _ganaJuego(partido, anotador, rival);
    }
  }

  void _logicaTieBreak(Partido partido, Jugador anotador, Jugador rival) {
    anotador.puntos += 1;

    if (anotador.puntos >= 7 && (anotador.puntos >= rival.puntos + 2)) {
      _ganaJuego(partido, anotador, rival);
    }
  }

  void _ganaJuego(Partido partido, Jugador ganador, Jugador perdedor) {
    ganador.puntos = 0;
    perdedor.puntos = 0;

    int setIndex = (ganador.sets ?? 0) + (perdedor.sets ?? 0);

    if (ganador.juegos.length <= setIndex) ganador.juegos.add(0);
    if (perdedor.juegos.length <= setIndex) perdedor.juegos.add(0);

    ganador.juegos[setIndex]++;

    int juegosGanador = ganador.juegos[setIndex];
    int juegosPerdedor = perdedor.juegos[setIndex];

    if ((juegosGanador >= 6 && (juegosGanador >= juegosPerdedor + 2)) ||
        juegosGanador == 7) {
      ganador.sets = (ganador.sets ?? 0) + 1;
      partido.tiebreak = false;

      if ((ganador.sets ?? 0) < 2 && (perdedor.sets ?? 0) < 2) {
        partido.j1.juegos.add(0);
        partido.j2.juegos.add(0);
      }
    } else if (juegosGanador == 6 && juegosPerdedor == 6) {
      partido.tiebreak = true;
    }
  }

  String obtenerPuntuacionVisual(int puntos, bool esTieBreak) {
    if (esTieBreak) return puntos.toString();
    if (puntos == 45) return "AD";
    return puntos.toString();
  }
}
