import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:latlong2/latlong.dart';

import 'trajet.dart';

LatLng position(String ville) => LatLng(villes[ville]!.$1, villes[ville]!.$2);

class Itineraire {
  final List<LatLng> points;
  final double km;
  final int min;
  final bool reel; // false = estimation (pas de connexion)
  Itineraire(this.points, this.km, this.min, this.reel);
}

/// Route réelle via OSRM (serveur public de démonstration)
Future<Itineraire> calculerItineraire(String a, String b) async {
  final p = position(a), q = position(b);
  try {
    final rep = await http
        .get(
          Uri.parse(
            'https://router.project-osrm.org/route/v1/driving/'
            '${p.longitude},${p.latitude};${q.longitude},${q.latitude}'
            '?overview=full&geometries=geojson',
          ),
        )
        .timeout(const Duration(seconds: 8));
    final r = jsonDecode(rep.body)['routes'][0];
    return Itineraire(
      [
        for (final c in r['geometry']['coordinates'])
          LatLng((c[1] as num).toDouble(), (c[0] as num).toDouble()),
      ],
      (r['distance'] as num) / 1000,
      ((r['duration'] as num) / 60).round(),
      true,
    );
  } catch (_) {
    return Itineraire([p, q], distanceKm(a, b), dureeMin(a, b), false);
  }
}
