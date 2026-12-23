import 'package:blocs/blocs.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../text/poruke_gresaka.dart';

final _vreme = DateFormat('d. M. yyyy. u HH:mm');

class TrakaVeze extends StatelessWidget {
  const TrakaVeze({super.key, required this.stanje});

  final LokalniZakupiState stanje;

  @override
  Widget build(BuildContext context) {
    final boje = Theme.of(context).colorScheme;

    final (ikonica, tekst, boja) = stanje.osvezavanjeUToku
        ? (Icons.sync, 'Osvežavanje…', boje.primary)
        : switch (stanje.veza) {
            StanjeVeze.povezan => (Icons.cloud_done, 'Povezano', boje.primary),
            StanjeVeze.bezVeze => (
              Icons.cloud_off,
              'Nema veze sa serverom',
              boje.error,
            ),
            StanjeVeze.nepoznato => (
              Icons.cloud_queue,
              'Provera veze…',
              boje.outline,
            ),
          };

    final osvezeno = stanje.snimak?.osvezenoU;
    final greska = stanje.greska;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      color: boje.surfaceContainerHighest,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(ikonica, size: 18, color: boja),
              const SizedBox(width: 8),
              Text(tekst, style: TextStyle(color: boja)),
            ],
          ),
          Text(
            osvezeno == null
                ? 'Podaci još nisu preuzeti sa servera.'
                : 'Osveženo ${_vreme.format(osvezeno.toLocal())}',
          ),
          if (greska != null && !stanje.osvezavanjeUToku)
            Text(greska.poruka, style: TextStyle(color: boje.error)),
        ],
      ),
    );
  }
}
