import 'package:flutter/material.dart';

import '../domain/trajet.dart';
import '../main.dart';

/// Carte d'un trajet : départ, arrivée, prix et infos
class TrajetCard extends StatelessWidget {
  final Map<String, dynamic> t;
  final int places;
  final String quandTexte;
  final Widget? action;
  const TrajetCard({
    super.key,
    required this.t,
    required this.places,
    required this.quandTexte,
    this.action,
  });

  Widget point(IconData i, Color c, String ville) => Row(
    children: [
      Icon(i, size: 18, color: c),
      const SizedBox(width: 10),
      Text(
        ville,
        style: const TextStyle(
          color: darkBlue,
          fontSize: 16,
          fontWeight: FontWeight.w700,
        ),
      ),
    ],
  );

  @override
  Widget build(BuildContext context) => Card(
    child: Padding(
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    point(Icons.trip_origin, blue, t['from']),
                    const SizedBox(height: 8),
                    point(Icons.location_on, green, t['to']),
                  ],
                ),
              ),
              Text(
                '${t['price']} DT',
                style: const TextStyle(
                  color: blue,
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
          const Divider(height: 22),
          Text(
            '$quandTexte, ${t['driverName']}',
            style: const TextStyle(color: grey),
          ),
          Text(
            '${distanceKm(t['from'], t['to']).round()} km, ${dureeMin(t['from'], t['to'])} min, $places place(s)',
            style: const TextStyle(color: grey),
          ),
          Wrap(
            spacing: 10,
            children: [
              if (t['fumeur'] == true)
                const Icon(Icons.smoking_rooms, size: 18, color: grey),
              if (t['animaux'] == true)
                const Icon(Icons.pets, size: 18, color: grey),
              if (t['bagages'] == true)
                const Icon(Icons.luggage, size: 18, color: grey),
            ],
          ),
          if (action != null)
            Align(alignment: Alignment.centerRight, child: action),
        ],
      ),
    ),
  );
}

/// Distance, durée et prix d'un itinéraire
class Resume extends StatelessWidget {
  final double km;
  final int min;
  final double prix;
  const Resume(this.km, this.min, this.prix, {super.key});

  Widget bloc(IconData i, String v, String l) => Column(
    children: [
      Icon(i, color: blue),
      Text(
        v,
        style: const TextStyle(
          color: darkBlue,
          fontSize: 17,
          fontWeight: FontWeight.w800,
        ),
      ),
      Text(l, style: const TextStyle(color: grey, fontSize: 12)),
    ],
  );

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 10),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        bloc(Icons.straighten, '${km.round()} km', 'Distance'),
        bloc(
          Icons.schedule,
          '${min ~/ 60} h ${'${min % 60}'.padLeft(2, '0')}',
          'Durée',
        ),
        bloc(Icons.payments_outlined, '${prix.round()} DT', 'Par place'),
        bloc(
          Icons.eco_outlined,
          '${(km * 0.12).toStringAsFixed(1)} kg',
          'CO2 évité',
        ),
      ],
    ),
  );
}
