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

@DriftDatabase(tables: [SacuvaniZakupi, Osvezavanja])
class LokalnaBaza extends _$LokalnaBaza {
  LokalnaBaza(super.executor);

  @override
  int get schemaVersion => 1;
}