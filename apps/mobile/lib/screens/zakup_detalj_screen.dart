import 'package:blocs/blocs.dart';
import 'package:domain/domain.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

import '../text/poruke_gresaka.dart';
import '../widgets/slika_predmeta.dart';
import '../widgets/status_oznaka.dart';
import '../widgets/timeline_zakupa.dart';
import '../widgets/traka_veze.dart';
import '../widgets/oznaka_ceka_slanje.dart';
import '../widgets/kartica_odbijanja.dart';

final _datum = DateFormat('d. M. yyyy.');

class ZakupDetaljScreen extends StatelessWidget {
  const ZakupDetaljScreen({super.key, required this.id});

  final ZakupId id;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<LokalniZakupiBloc, LokalniZakupiState>(
      listenWhen: (prethodno, sledece) =>
          sledece.obavestenje != null &&
          prethodno.obavestenje != sledece.obavestenje,
      listener: (context, stanje) {
        final poruka = switch (stanje.obavestenje) {
          AkcijaUspela(:final zakup)
          when zakup.id == id &&
              (stanje.snimak?.cekaju.contains(id) ?? false) =>
          'Otkazivanje je sačuvano. Biće poslato kad server bude dostupan.',
          AkcijaUspela(:final zakup) when zakup.id == id =>
            switch (zakup.status) {
              Placen() => 'Zakup je plaćen.',
              Otkazan(besplatno: true) => 'Zakup je otkazan bez naknade.',
              Otkazan() => 'Zakup je otkazan uz naknadu.',
              _ => null,
            },
          AkcijaOdbijena(:final greska) => greska.poruka,
          _ => null,
        };

        if (poruka != null) {
          ScaffoldMessenger.of(context)
              .showSnackBar(SnackBar(content: Text(poruka)));
        }

        context.read<LokalniZakupiBloc>().add(const ObavestenjeProcitano());
      },
      builder: (context, stanje) {
        for (final zakup in stanje.snimak?.zakupi ?? const <Zakup>[]) {
          if (zakup.id == id) {
            final odbijena = stanje.snimak?.odbijene
                .where((o) => o.zakupId == id)
                .firstOrNull;
            return _Sadrzaj(
              odbijanje: odbijena == null
                  ? null
                  : KarticaOdbijanja(
                odbijena: odbijena,
                zakup: zakup,
                onPotvrdi: () => context
                    .read<LokalniZakupiBloc>()
                    .add(OdbijanjePotvrdjeno(id)),
              ),
              zakup: zakup,
              akcijaUToku: stanje.akcijaUToku != null,
              traka: TrakaVeze(stanje: stanje),
              cekaSlanje: stanje.snimak?.cekaju.contains(id) ?? false,
            );
          }
        }

        return Scaffold(
          appBar: AppBar(title: const Text('Detalj zakupa')),
          body: Center(
            child: stanje.procitano
                ? const Text('Zakup nije dostupan.')
                : const CircularProgressIndicator(),
          ),
        );
      },
    );
  }
}

class _Sadrzaj extends StatelessWidget {
  const _Sadrzaj({
    required this.zakup,
    required this.akcijaUToku,
    required this.traka,
    required this.cekaSlanje,
    this.odbijanje,
  });

  final Zakup zakup;
  final bool akcijaUToku;
  final Widget traka;
  final bool cekaSlanje;
  final Widget? odbijanje;

  bool get _mozeDaPlati =>
      imaPravoNaAkciju(
        uloga: Uloga.zakupac,
        akcija: AkcijaZakupa.plati,
        jeSvojZakup: true,
      ) &&
      platiZakup(zakup).jeUspeh;

  bool get _mozeDaOtkaze =>
      imaPravoNaAkciju(
        uloga: Uloga.zakupac,
        akcija: AkcijaZakupa.otkazi,
        jeSvojZakup: true,
      ) &&
      otkaziZakup(zakup, sada: DateTime.now()).jeUspeh;

  @override
  Widget build(BuildContext context) {
    final predmet = zakup.predmet;
    final tekst = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Detalj zakupa')),
      body: Column(
        children: [
          traka,
          if (odbijanje case final kartica?) kartica,
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                SlikaPredmeta(
                  predmet: predmet,
                  sirina: double.infinity,
                  visina: 260,
                  zaobljenje: 16,
                ),
                const SizedBox(height: 16),
                Text(predmet.brend, style: tekst.labelLarge),
                Text(predmet.naziv, style: tekst.headlineSmall),
                const SizedBox(height: 12),
                const SizedBox(height: 12),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Wrap(
                    spacing: 8,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      StatusOznaka(status: zakup.status),
                      if (cekaSlanje) const OznakaCekaSlanje(),
                    ],
                  ),
                ),
                if (cekaSlanje) ...[
                  const SizedBox(height: 8),
                  Text(
                    'Otkazivanje je sačuvano na telefonu i biće poslato '
                        'serveru čim bude dostupan.',
                    style: tekst.bodySmall,
                  ),
                ],
                const SizedBox(height: 16),
                const SizedBox(height: 16),
                _Red('Preuzimanje', _datum.format(zakup.datumOd)),
                _Red('Vraćanje', _datum.format(zakup.datumDo)),
                _Red('Broj dana', '${zakup.brojDana}'),
                _Red('Cena po danu', '${predmet.cenaPoDanu} €'),
                _Red('Ukupno', '${zakup.ukupnaCena} €'),
                _Red('Depozit', '${predmet.depozit} €'),
                _Red('Vlasnik', predmet.vlasnik),
                if (zakup.status case Zavrsen(depozitVracen: final bool vracen))
                  _Red('Odluka o depozitu', vracen ? 'Vraćen' : 'Naplaćen'),
                if (zakup.status case Odbijen(:final razlog))
                  _Red('Razlog odbijanja', razlog),
                if (zakup.status case Otkazan(:final besplatno))
                  _Red('Otkazivanje', besplatno ? 'besplatno' : 'uz naknadu'),
                if (zakup.status case Sporan(:final opis))
                  _Red('Opis problema', opis),
                const SizedBox(height: 24),
                Text('Tok zakupa', style: tekst.titleMedium),
                const SizedBox(height: 12),
                TimelineZakupa(zakup: zakup),
                if (_mozeDaPlati)
                  FilledButton.icon(
                    onPressed: akcijaUToku ? null : () => _plati(context),
                    icon: const Icon(Icons.payment),
                    label: const Text('Plati'),
                  ),
                if (_mozeDaOtkaze && !cekaSlanje) ...[
                  const SizedBox(height: 8),
                  OutlinedButton.icon(
                    onPressed: akcijaUToku ? null : () => _otkazi(context),
                    icon: const Icon(Icons.cancel_outlined),
                    label: Text(akcijaUToku ? 'Sačekaj…' : 'Otkaži zakup'),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _plati(BuildContext context) async {
    if (!_mozeDaPlati || akcijaUToku) return;

    final potvrdjeno = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog.adaptive(
        title: const Text('Platiti zakup?'),
        content: Text(
          'Cena zakupa je ${zakup.ukupnaCena} €, a depozit '
          '${zakup.predmet.depozit} €. '
          'U ovom demou plaćanje je simulirano.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Odustani'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('Plati'),
          ),
        ],
      ),
    );

    if (potvrdjeno != true || !context.mounted) return;

    context.read<LokalniZakupiBloc>().add(PlacanjeZakupaZatrazeno(zakup.id));
  }

  Future<void> _otkazi(BuildContext context) async {
    if (!_mozeDaOtkaze || akcijaUToku) return;

    final besplatno = besplatnoOtkazivanje(zakup, sada: DateTime.now());

    final potvrdjeno = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog.adaptive(
        title: const Text('Otkazati zakup?'),
        content: Text(
          besplatno
              ? 'Otkazivanje je besplatno jer do preuzimanja ima bar '
                    '$danaZaBesplatnoOtkazivanje dana. '
                    'Ova radnja ne može da se poništi.'
              : 'Do preuzimanja je ostalo manje od '
                    '$danaZaBesplatnoOtkazivanje dana, pa otkazivanje '
                    'nije besplatno. Ova radnja ne može da se poništi.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Odustani'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('Otkaži zakup'),
          ),
        ],
      ),
    );

    if (potvrdjeno != true || !context.mounted) return;

    context.read<LokalniZakupiBloc>().add(OtkazivanjeZakupaZatrazeno(zakup.id));
  }
}

class _Red extends StatelessWidget {
  const _Red(this.naziv, this.vrednost);

  final String naziv;
  final String vrednost;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Text(
              naziv,
              style: TextStyle(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Flexible(
            child: Text(
              vrednost,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }
}
