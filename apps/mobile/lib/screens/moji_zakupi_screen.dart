import 'package:blocs/blocs.dart';
import 'package:domain/domain.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../data/mobilna_sesija.dart';
import '../text/poruke_gresaka.dart';
import '../widgets/prijava_zakupca.dart';
import '../widgets/zakup_kartica.dart';
import '../widgets/traka_veze.dart';
import '../widgets/kartica_odbijanja.dart';

class MojiZakupiScreen extends StatefulWidget {
  const MojiZakupiScreen({super.key});

  @override
  State<MojiZakupiScreen> createState() => _MojiZakupiScreenState();
}

class _MojiZakupiScreenState extends State<MojiZakupiScreen> {
  bool _odjavaUToku = false;

  Future<void> _prijaviSe() async {
    final izvor = context.read<IzvorZakupa>();
    final bloc = context.read<LokalniZakupiBloc>();

    final prijavljen = await zatraziPrijavuZakupca(context);
    if (!mounted || !prijavljen) return;

    await izvor.obrisiSve();
    bloc.add(const OsvezavanjeZakupaZatrazeno());

    if (mounted) setState(() {});
  }

  Future<void> _odjaviSe() async {
    if (_odjavaUToku) return;

    final sesija = context.read<MobilnaSesija>();
    final izvor = context.read<IzvorZakupa>();
    final poruke = ScaffoldMessenger.of(context);
    setState(() => _odjavaUToku = true);

    final serverPotvrdio = await sesija.odjaviSe();
    await izvor.obrisiSve();

    if (!mounted) return;
    setState(() => _odjavaUToku = false);

    poruke.showSnackBar(
      SnackBar(
        content: Text(
          serverPotvrdio
              ? 'Odjavljen si.'
              : 'Odjavljen si na ovom telefonu. Server nije dostupan, '
                    'pa će prijava na serveru sama isteći.',
        ),
      ),
    );
  }

  Future<void> _osvezi() async {
    final bloc = context.read<LokalniZakupiBloc>();
    bloc.add(const OsvezavanjeZakupaZatrazeno());
    await bloc.stream.firstWhere((s) => !s.osvezavanjeUToku);
  }

  Widget _sadrzaj(LokalniZakupiState stanje) {
    final snimak = stanje.snimak;

    if (snimak == null) {
      if (!stanje.procitano || stanje.osvezavanjeUToku) {
        return const Center(child: CircularProgressIndicator());
      }

      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(stanje.greska?.poruka ?? 'Zakupi još nisu preuzeti.'),
            TextButton(onPressed: _osvezi, child: const Text('Pokušaj ponovo')),
          ],
        ),
      );
    }

    final zakupi = snimak.zakupi;

    return RefreshIndicator(
      onRefresh: _osvezi,
      child: zakupi.isEmpty
          ? ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              children: const [
                SizedBox(height: 120),
                Center(child: Text('Još nemaš nijedan zakup.')),
              ],
            )
          : ListView.builder(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.all(12),
              itemCount: zakupi.length,
              itemBuilder: (context, i) {
                final zakup = zakupi[i];
                return ZakupKartica(
                  zakup: zakup,
                  cekaSlanje: snimak.cekaju.contains(zakup.id),
                  onTap: () => context.push('/zakupi/${zakup.id.value}'),
                );
              },
            ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final sesija = context.read<MobilnaSesija>();
    final token = sesija.token;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Moji zakupi'),
        actions: [
          if (token != null)
            IconButton(
              onPressed: _osvezi,
              icon: const Icon(Icons.refresh),
              tooltip: 'Osveži zakupe',
            ),
          if (token != null)
            IconButton(
              onPressed: _odjavaUToku ? null : _odjaviSe,
              icon: const Icon(Icons.logout),
              tooltip: 'Odjavi se',
            ),
        ],
      ),
      body: token == null
          ? Center(
              child: FilledButton(
                onPressed: _prijaviSe,
                child: const Text('Prijavi se da vidiš svoje zakupe'),
              ),
            )
          : BlocConsumer<LokalniZakupiBloc, LokalniZakupiState>(
              listenWhen: (prethodno, sledece) =>
                  prethodno.greska != sledece.greska,
              listener: (context, stanje) async {
                if (stanje.greska case ServerskaGreska(
                  kod: 'potrebna_prijava',
                )) {
                  final izvor = context.read<IzvorZakupa>();
                  try {
                    await sesija.zaboraviToken(token);
                  } on Exception {
                    //
                  }
                  await izvor.obrisiSve();
                  if (!mounted || !context.mounted) return;
                  setState(() {});
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Prijava je istekla. Prijavi se ponovo.'),
                    ),
                  );
                }
              },
              builder: (context, stanje) => Column(
                children: [
                  TrakaVeze(stanje: stanje),
                  for (final o
                      in stanje.snimak?.odbijene ?? const <OdbijenaOperacija>[])
                    KarticaOdbijanja(
                      odbijena: o,
                      zakup: stanje.snimak!.zakupi
                          .where((z) => z.id == o.zakupId)
                          .firstOrNull,
                      onPotvrdi: () => context.read<LokalniZakupiBloc>().add(
                        OdbijanjePotvrdjeno(o.zakupId),
                      ),
                    ),
                  Expanded(child: _sadrzaj(stanje)),
                ],
              ),
            ),
    );
  }
}
