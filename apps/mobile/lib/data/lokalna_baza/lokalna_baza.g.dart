// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'lokalna_baza.dart';

// ignore_for_file: type=lint
class $SacuvaniZakupiTable extends SacuvaniZakupi
    with TableInfo<$SacuvaniZakupiTable, SacuvaniZakupiData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SacuvaniZakupiTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _datumOdMeta = const VerificationMeta(
    'datumOd',
  );
  @override
  late final GeneratedColumn<String> datumOd = GeneratedColumn<String>(
    'datum_od',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _ugovorMeta = const VerificationMeta('ugovor');
  @override
  late final GeneratedColumn<String> ugovor = GeneratedColumn<String>(
    'ugovor',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, datumOd, ugovor];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sacuvani_zakupi';
  @override
  VerificationContext validateIntegrity(
    Insertable<SacuvaniZakupiData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('datum_od')) {
      context.handle(
        _datumOdMeta,
        datumOd.isAcceptableOrUnknown(data['datum_od']!, _datumOdMeta),
      );
    } else if (isInserting) {
      context.missing(_datumOdMeta);
    }
    if (data.containsKey('ugovor')) {
      context.handle(
        _ugovorMeta,
        ugovor.isAcceptableOrUnknown(data['ugovor']!, _ugovorMeta),
      );
    } else if (isInserting) {
      context.missing(_ugovorMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SacuvaniZakupiData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SacuvaniZakupiData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      datumOd: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}datum_od'],
      )!,
      ugovor: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}ugovor'],
      )!,
    );
  }

  @override
  $SacuvaniZakupiTable createAlias(String alias) {
    return $SacuvaniZakupiTable(attachedDatabase, alias);
  }
}

class SacuvaniZakupiData extends DataClass
    implements Insertable<SacuvaniZakupiData> {
  final String id;
  final String datumOd;
  final String ugovor;
  const SacuvaniZakupiData({
    required this.id,
    required this.datumOd,
    required this.ugovor,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['datum_od'] = Variable<String>(datumOd);
    map['ugovor'] = Variable<String>(ugovor);
    return map;
  }

  SacuvaniZakupiCompanion toCompanion(bool nullToAbsent) {
    return SacuvaniZakupiCompanion(
      id: Value(id),
      datumOd: Value(datumOd),
      ugovor: Value(ugovor),
    );
  }

  factory SacuvaniZakupiData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SacuvaniZakupiData(
      id: serializer.fromJson<String>(json['id']),
      datumOd: serializer.fromJson<String>(json['datumOd']),
      ugovor: serializer.fromJson<String>(json['ugovor']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'datumOd': serializer.toJson<String>(datumOd),
      'ugovor': serializer.toJson<String>(ugovor),
    };
  }

  SacuvaniZakupiData copyWith({String? id, String? datumOd, String? ugovor}) =>
      SacuvaniZakupiData(
        id: id ?? this.id,
        datumOd: datumOd ?? this.datumOd,
        ugovor: ugovor ?? this.ugovor,
      );
  SacuvaniZakupiData copyWithCompanion(SacuvaniZakupiCompanion data) {
    return SacuvaniZakupiData(
      id: data.id.present ? data.id.value : this.id,
      datumOd: data.datumOd.present ? data.datumOd.value : this.datumOd,
      ugovor: data.ugovor.present ? data.ugovor.value : this.ugovor,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SacuvaniZakupiData(')
          ..write('id: $id, ')
          ..write('datumOd: $datumOd, ')
          ..write('ugovor: $ugovor')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, datumOd, ugovor);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SacuvaniZakupiData &&
          other.id == this.id &&
          other.datumOd == this.datumOd &&
          other.ugovor == this.ugovor);
}

class SacuvaniZakupiCompanion extends UpdateCompanion<SacuvaniZakupiData> {
  final Value<String> id;
  final Value<String> datumOd;
  final Value<String> ugovor;
  final Value<int> rowid;
  const SacuvaniZakupiCompanion({
    this.id = const Value.absent(),
    this.datumOd = const Value.absent(),
    this.ugovor = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SacuvaniZakupiCompanion.insert({
    required String id,
    required String datumOd,
    required String ugovor,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       datumOd = Value(datumOd),
       ugovor = Value(ugovor);
  static Insertable<SacuvaniZakupiData> custom({
    Expression<String>? id,
    Expression<String>? datumOd,
    Expression<String>? ugovor,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (datumOd != null) 'datum_od': datumOd,
      if (ugovor != null) 'ugovor': ugovor,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SacuvaniZakupiCompanion copyWith({
    Value<String>? id,
    Value<String>? datumOd,
    Value<String>? ugovor,
    Value<int>? rowid,
  }) {
    return SacuvaniZakupiCompanion(
      id: id ?? this.id,
      datumOd: datumOd ?? this.datumOd,
      ugovor: ugovor ?? this.ugovor,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (datumOd.present) {
      map['datum_od'] = Variable<String>(datumOd.value);
    }
    if (ugovor.present) {
      map['ugovor'] = Variable<String>(ugovor.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SacuvaniZakupiCompanion(')
          ..write('id: $id, ')
          ..write('datumOd: $datumOd, ')
          ..write('ugovor: $ugovor, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $OsvezavanjaTable extends Osvezavanja
    with TableInfo<$OsvezavanjaTable, OsvezavanjaData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $OsvezavanjaTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _osvezenoUMeta = const VerificationMeta(
    'osvezenoU',
  );
  @override
  late final GeneratedColumn<DateTime> osvezenoU = GeneratedColumn<DateTime>(
    'osvezeno_u',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, osvezenoU];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'osvezavanja';
  @override
  VerificationContext validateIntegrity(
    Insertable<OsvezavanjaData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('osvezeno_u')) {
      context.handle(
        _osvezenoUMeta,
        osvezenoU.isAcceptableOrUnknown(data['osvezeno_u']!, _osvezenoUMeta),
      );
    } else if (isInserting) {
      context.missing(_osvezenoUMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  OsvezavanjaData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return OsvezavanjaData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      osvezenoU: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}osvezeno_u'],
      )!,
    );
  }

  @override
  $OsvezavanjaTable createAlias(String alias) {
    return $OsvezavanjaTable(attachedDatabase, alias);
  }
}

class OsvezavanjaData extends DataClass implements Insertable<OsvezavanjaData> {
  final int id;
  final DateTime osvezenoU;
  const OsvezavanjaData({required this.id, required this.osvezenoU});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['osvezeno_u'] = Variable<DateTime>(osvezenoU);
    return map;
  }

  OsvezavanjaCompanion toCompanion(bool nullToAbsent) {
    return OsvezavanjaCompanion(id: Value(id), osvezenoU: Value(osvezenoU));
  }

  factory OsvezavanjaData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return OsvezavanjaData(
      id: serializer.fromJson<int>(json['id']),
      osvezenoU: serializer.fromJson<DateTime>(json['osvezenoU']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'osvezenoU': serializer.toJson<DateTime>(osvezenoU),
    };
  }

  OsvezavanjaData copyWith({int? id, DateTime? osvezenoU}) => OsvezavanjaData(
    id: id ?? this.id,
    osvezenoU: osvezenoU ?? this.osvezenoU,
  );
  OsvezavanjaData copyWithCompanion(OsvezavanjaCompanion data) {
    return OsvezavanjaData(
      id: data.id.present ? data.id.value : this.id,
      osvezenoU: data.osvezenoU.present ? data.osvezenoU.value : this.osvezenoU,
    );
  }

  @override
  String toString() {
    return (StringBuffer('OsvezavanjaData(')
          ..write('id: $id, ')
          ..write('osvezenoU: $osvezenoU')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, osvezenoU);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is OsvezavanjaData &&
          other.id == this.id &&
          other.osvezenoU == this.osvezenoU);
}

class OsvezavanjaCompanion extends UpdateCompanion<OsvezavanjaData> {
  final Value<int> id;
  final Value<DateTime> osvezenoU;
  const OsvezavanjaCompanion({
    this.id = const Value.absent(),
    this.osvezenoU = const Value.absent(),
  });
  OsvezavanjaCompanion.insert({
    this.id = const Value.absent(),
    required DateTime osvezenoU,
  }) : osvezenoU = Value(osvezenoU);
  static Insertable<OsvezavanjaData> custom({
    Expression<int>? id,
    Expression<DateTime>? osvezenoU,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (osvezenoU != null) 'osvezeno_u': osvezenoU,
    });
  }

  OsvezavanjaCompanion copyWith({Value<int>? id, Value<DateTime>? osvezenoU}) {
    return OsvezavanjaCompanion(
      id: id ?? this.id,
      osvezenoU: osvezenoU ?? this.osvezenoU,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (osvezenoU.present) {
      map['osvezeno_u'] = Variable<DateTime>(osvezenoU.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('OsvezavanjaCompanion(')
          ..write('id: $id, ')
          ..write('osvezenoU: $osvezenoU')
          ..write(')'))
        .toString();
  }
}

abstract class _$LokalnaBaza extends GeneratedDatabase {
  _$LokalnaBaza(QueryExecutor e) : super(e);
  $LokalnaBazaManager get managers => $LokalnaBazaManager(this);
  late final $SacuvaniZakupiTable sacuvaniZakupi = $SacuvaniZakupiTable(this);
  late final $OsvezavanjaTable osvezavanja = $OsvezavanjaTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    sacuvaniZakupi,
    osvezavanja,
  ];
  @override
  DriftDatabaseOptions get options =>
      const DriftDatabaseOptions(storeDateTimeAsText: true);
}

typedef $$SacuvaniZakupiTableCreateCompanionBuilder =
    SacuvaniZakupiCompanion Function({
      required String id,
      required String datumOd,
      required String ugovor,
      Value<int> rowid,
    });
typedef $$SacuvaniZakupiTableUpdateCompanionBuilder =
    SacuvaniZakupiCompanion Function({
      Value<String> id,
      Value<String> datumOd,
      Value<String> ugovor,
      Value<int> rowid,
    });

class $$SacuvaniZakupiTableFilterComposer
    extends Composer<_$LokalnaBaza, $SacuvaniZakupiTable> {
  $$SacuvaniZakupiTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get datumOd => $composableBuilder(
    column: $table.datumOd,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get ugovor => $composableBuilder(
    column: $table.ugovor,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SacuvaniZakupiTableOrderingComposer
    extends Composer<_$LokalnaBaza, $SacuvaniZakupiTable> {
  $$SacuvaniZakupiTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get datumOd => $composableBuilder(
    column: $table.datumOd,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get ugovor => $composableBuilder(
    column: $table.ugovor,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SacuvaniZakupiTableAnnotationComposer
    extends Composer<_$LokalnaBaza, $SacuvaniZakupiTable> {
  $$SacuvaniZakupiTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get datumOd =>
      $composableBuilder(column: $table.datumOd, builder: (column) => column);

  GeneratedColumn<String> get ugovor =>
      $composableBuilder(column: $table.ugovor, builder: (column) => column);
}

class $$SacuvaniZakupiTableTableManager
    extends
        RootTableManager<
          _$LokalnaBaza,
          $SacuvaniZakupiTable,
          SacuvaniZakupiData,
          $$SacuvaniZakupiTableFilterComposer,
          $$SacuvaniZakupiTableOrderingComposer,
          $$SacuvaniZakupiTableAnnotationComposer,
          $$SacuvaniZakupiTableCreateCompanionBuilder,
          $$SacuvaniZakupiTableUpdateCompanionBuilder,
          (
            SacuvaniZakupiData,
            BaseReferences<
              _$LokalnaBaza,
              $SacuvaniZakupiTable,
              SacuvaniZakupiData
            >,
          ),
          SacuvaniZakupiData,
          PrefetchHooks Function()
        > {
  $$SacuvaniZakupiTableTableManager(
    _$LokalnaBaza db,
    $SacuvaniZakupiTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SacuvaniZakupiTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SacuvaniZakupiTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SacuvaniZakupiTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> datumOd = const Value.absent(),
                Value<String> ugovor = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SacuvaniZakupiCompanion(
                id: id,
                datumOd: datumOd,
                ugovor: ugovor,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String datumOd,
                required String ugovor,
                Value<int> rowid = const Value.absent(),
              }) => SacuvaniZakupiCompanion.insert(
                id: id,
                datumOd: datumOd,
                ugovor: ugovor,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SacuvaniZakupiTable, SacuvaniZakupiData>(table),
                  BaseReferences<
                    _$LokalnaBaza,
                    $SacuvaniZakupiTable,
                    SacuvaniZakupiData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SacuvaniZakupiTableProcessedTableManager =
    ProcessedTableManager<
      _$LokalnaBaza,
      $SacuvaniZakupiTable,
      SacuvaniZakupiData,
      $$SacuvaniZakupiTableFilterComposer,
      $$SacuvaniZakupiTableOrderingComposer,
      $$SacuvaniZakupiTableAnnotationComposer,
      $$SacuvaniZakupiTableCreateCompanionBuilder,
      $$SacuvaniZakupiTableUpdateCompanionBuilder,
      (
        SacuvaniZakupiData,
        BaseReferences<_$LokalnaBaza, $SacuvaniZakupiTable, SacuvaniZakupiData>,
      ),
      SacuvaniZakupiData,
      PrefetchHooks Function()
    >;
typedef $$OsvezavanjaTableCreateCompanionBuilder =
    OsvezavanjaCompanion Function({Value<int> id, required DateTime osvezenoU});
typedef $$OsvezavanjaTableUpdateCompanionBuilder =
    OsvezavanjaCompanion Function({Value<int> id, Value<DateTime> osvezenoU});

class $$OsvezavanjaTableFilterComposer
    extends Composer<_$LokalnaBaza, $OsvezavanjaTable> {
  $$OsvezavanjaTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get osvezenoU => $composableBuilder(
    column: $table.osvezenoU,
    builder: (column) => ColumnFilters(column),
  );
}

class $$OsvezavanjaTableOrderingComposer
    extends Composer<_$LokalnaBaza, $OsvezavanjaTable> {
  $$OsvezavanjaTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get osvezenoU => $composableBuilder(
    column: $table.osvezenoU,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$OsvezavanjaTableAnnotationComposer
    extends Composer<_$LokalnaBaza, $OsvezavanjaTable> {
  $$OsvezavanjaTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get osvezenoU =>
      $composableBuilder(column: $table.osvezenoU, builder: (column) => column);
}

class $$OsvezavanjaTableTableManager
    extends
        RootTableManager<
          _$LokalnaBaza,
          $OsvezavanjaTable,
          OsvezavanjaData,
          $$OsvezavanjaTableFilterComposer,
          $$OsvezavanjaTableOrderingComposer,
          $$OsvezavanjaTableAnnotationComposer,
          $$OsvezavanjaTableCreateCompanionBuilder,
          $$OsvezavanjaTableUpdateCompanionBuilder,
          (
            OsvezavanjaData,
            BaseReferences<_$LokalnaBaza, $OsvezavanjaTable, OsvezavanjaData>,
          ),
          OsvezavanjaData,
          PrefetchHooks Function()
        > {
  $$OsvezavanjaTableTableManager(_$LokalnaBaza db, $OsvezavanjaTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$OsvezavanjaTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$OsvezavanjaTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$OsvezavanjaTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<DateTime> osvezenoU = const Value.absent(),
          }) => OsvezavanjaCompanion(id: id, osvezenoU: osvezenoU),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required DateTime osvezenoU,
          }) => OsvezavanjaCompanion.insert(id: id, osvezenoU: osvezenoU),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$OsvezavanjaTable, OsvezavanjaData>(table),
                  BaseReferences<
                    _$LokalnaBaza,
                    $OsvezavanjaTable,
                    OsvezavanjaData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$OsvezavanjaTableProcessedTableManager =
    ProcessedTableManager<
      _$LokalnaBaza,
      $OsvezavanjaTable,
      OsvezavanjaData,
      $$OsvezavanjaTableFilterComposer,
      $$OsvezavanjaTableOrderingComposer,
      $$OsvezavanjaTableAnnotationComposer,
      $$OsvezavanjaTableCreateCompanionBuilder,
      $$OsvezavanjaTableUpdateCompanionBuilder,
      (
        OsvezavanjaData,
        BaseReferences<_$LokalnaBaza, $OsvezavanjaTable, OsvezavanjaData>,
      ),
      OsvezavanjaData,
      PrefetchHooks Function()
    >;

class $LokalnaBazaManager {
  final _$LokalnaBaza _db;
  $LokalnaBazaManager(this._db);
  $$SacuvaniZakupiTableTableManager get sacuvaniZakupi =>
      $$SacuvaniZakupiTableTableManager(_db, _db.sacuvaniZakupi);
  $$OsvezavanjaTableTableManager get osvezavanja =>
      $$OsvezavanjaTableTableManager(_db, _db.osvezavanja);
}
