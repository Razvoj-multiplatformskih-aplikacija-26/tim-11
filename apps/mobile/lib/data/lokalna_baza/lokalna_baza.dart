import 'package:drift/drift.dart';

part 'lokalna_baza.g.dart';

class SacuvaniZakupi extends Table {
  TextColumn get id => text()();
  TextColumn get datumOd => text()();
  TextColumn get ugovor => text()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

class Osvezavanja extends Table {
  IntColumn get id => integer()();
  DateTimeColumn get osvezenoU => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

class RedOperacija extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get kljuc => text().unique()();
  TextColumn get korisnikId => text()();
  TextColumn get zakupId => text()();
  TextColumn get akcija => text()();
  DateTimeColumn get napravljenoU => dateTime()();
  TextColumn get odbijanje => text().nullable()();
}

@DriftDatabase(tables: [SacuvaniZakupi, Osvezavanja, RedOperacija])
class LokalnaBaza extends _$LokalnaBaza {
  LokalnaBaza(super.executor);

  @override
  int get schemaVersion => 2;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onUpgrade: (migrator, od, ka) async {
      if (od < 2) await migrator.createTable(redOperacija);
    },
  );
}
