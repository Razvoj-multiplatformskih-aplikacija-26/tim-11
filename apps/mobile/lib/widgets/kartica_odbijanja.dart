import 'package:domain/domain.dart';
import 'package:flutter/material.dart';
import 'package:ui_text/ui_text.dart';

class KarticaOdbijanja extends StatelessWidget {
  const KarticaOdbijanja({
    super.key,
    required this.odbijena,
    required this.onPotvrdi,
    this.zakup,
  });

  final OdbijenaOperacija odbijena;
  final VoidCallback onPotvrdi;
  final Zakup? zakup;

  String get _sta {
    final z = zakup;
    return z == null
        ? 'zakup ${odbijena.zakupId.value}'
        : '${z.predmet.brend} ${z.predmet.naziv}';
  }

  String get _zasto => switch (odbijena.razlog) {
    'nedozvoljen_prelaz' =>
      'Zakup je u međuvremenu promenjen na serveru, pa otkazivanje '
          'više nije moguće.',
    final kod => ServerskaGreska(kod).poruka,
  };

  @override
  Widget build(BuildContext context) {
    final boje = Theme.of(context).colorScheme;
    final stil = TextStyle(color: boje.onErrorContainer);

    return Card(
      color: boje.errorContainer,
      margin: const EdgeInsets.fromLTRB(12, 8, 12, 0),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(12, 12, 4, 12),
        child: Row(
          children: [
            Icon(Icons.error_outline, color: boje.onErrorContainer),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Otkazivanje nije prošlo: $_sta',
                    style: stil.copyWith(fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 2),
                  Text(_zasto, style: stil),
                ],
              ),
            ),
            TextButton(onPressed: onPotvrdi, child: const Text('U redu')),
          ],
        ),
      ),
    );
  }
}
