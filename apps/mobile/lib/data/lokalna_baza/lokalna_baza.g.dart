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

class $RedOperacijaTable extends RedOperacija
    with TableInfo<$RedOperacijaTable, RedOperacijaData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RedOperacijaTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _kljucMeta = const VerificationMeta('kljuc');
  @override
  late final GeneratedColumn<String> kljuc = GeneratedColumn<String>(
    'kljuc',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _korisnikIdMeta = const VerificationMeta(
    'korisnikId',
  );
  @override
  late final GeneratedColumn<String> korisnikId = GeneratedColumn<String>(
    'korisnik_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _zakupIdMeta = const VerificationMeta(
    'zakupId',
  );
  @override
  late final GeneratedColumn<String> zakupId = GeneratedColumn<String>(
    'zakup_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _akcijaMeta = const VerificationMeta('akcija');
  @override
  late final GeneratedColumn<String> akcija = GeneratedColumn<String>(
    'akcija',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _napravljenoUMeta = const VerificationMeta(
    'napravljenoU',
  );
  @override
  late final GeneratedColumn<DateTime> napravljenoU = GeneratedColumn<DateTime>(
    'napravljeno_u',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _odbijanjeMeta = const VerificationMeta(
    'odbijanje',
  );
  @override
  late final GeneratedColumn<String> odbijanje = GeneratedColumn<String>(
    'odbijanje',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    kljuc,
    korisnikId,
    zakupId,
    akcija,
    napravljenoU,
    odbijanje,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'red_operacija';
  @override
  VerificationContext validateIntegrity(
    Insertable<RedOperacijaData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('kljuc')) {
      context.handle(
        _kljucMeta,
        kljuc.isAcceptableOrUnknown(data['kljuc']!, _kljucMeta),
      );
    } else if (isInserting) {
      context.missing(_kljucMeta);
    }
    if (data.containsKey('korisnik_id')) {
      context.handle(
        _korisnikIdMeta,
        korisnikId.isAcceptableOrUnknown(data['korisnik_id']!, _korisnikIdMeta),
      );
    } else if (isInserting) {
      context.missing(_korisnikIdMeta);
    }
    if (data.containsKey('zakup_id')) {
      context.handle(
        _zakupIdMeta,
        zakupId.isAcceptableOrUnknown(data['zakup_id']!, _zakupIdMeta),
      );
    } else if (isInserting) {
      context.missing(_zakupIdMeta);
    }
    if (data.containsKey('akcija')) {
      context.handle(
        _akcijaMeta,
        akcija.isAcceptableOrUnknown(data['akcija']!, _akcijaMeta),
      );
    } else if (isInserting) {
      context.missing(_akcijaMeta);
    }
    if (data.containsKey('napravljeno_u')) {
      context.handle(
        _napravljenoUMeta,
        napravljenoU.isAcceptableOrUnknown(
          data['napravljeno_u']!,
          _napravljenoUMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_napravljenoUMeta);
    }
    if (data.containsKey('odbijanje')) {
      context.handle(
        _odbijanjeMeta,
        odbijanje.isAcceptableOrUnknown(data['odbijanje']!, _odbijanjeMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  RedOperacijaData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RedOperacijaData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      kljuc: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kljuc'],
      )!,
      korisnikId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}korisnik_id'],
      )!,
      zakupId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}zakup_id'],
      )!,
      akcija: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}akcija'],
      )!,
      napravljenoU: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}napravljeno_u'],
      )!,
      odbijanje: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}odbijanje'],
      ),
    );
  }

  @override
  $RedOperacijaTable createAlias(String alias) {
    return $RedOperacijaTable(attachedDatabase, alias);
  }
}

class RedOperacijaData extends DataClass
    implements Insertable<RedOperacijaData> {
  final int id;
  final String kljuc;
  final String korisnikId;
  final String zakupId;
  final String akcija;
  final DateTime napravljenoU;
  final String? odbijanje;
  const RedOperacijaData({
    required this.id,
    required this.kljuc,
    required this.korisnikId,
    required this.zakupId,
    required this.akcija,
    required this.napravljenoU,
    this.odbijanje,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['kljuc'] = Variable<String>(kljuc);
    map['korisnik_id'] = Variable<String>(korisnikId);
    map['zakup_id'] = Variable<String>(zakupId);
    map['akcija'] = Variable<String>(akcija);
    map['napravljeno_u'] = Variable<DateTime>(napravljenoU);
    if (!nullToAbsent || odbijanje != null) {
      map['odbijanje'] = Variable<String>(odbijanje);
    }
    return map;
  }

  RedOperacijaCompanion toCompanion(bool nullToAbsent) {
    return RedOperacijaCompanion(
      id: Value(id),
      kljuc: Value(kljuc),
      korisnikId: Value(korisnikId),
      zakupId: Value(zakupId),
      akcija: Value(akcija),
      napravljenoU: Value(napravljenoU),
      odbijanje: odbijanje == null && nullToAbsent
          ? const Value.absent()
          : Value(odbijanje),
    );
  }

  factory RedOperacijaData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RedOperacijaData(
      id: serializer.fromJson<int>(json['id']),
      kljuc: serializer.fromJson<String>(json['kljuc']),
      korisnikId: serializer.fromJson<String>(json['korisnikId']),
      zakupId: serializer.fromJson<String>(json['zakupId']),
      akcija: serializer.fromJson<String>(json['akcija']),
      napravljenoU: serializer.fromJson<DateTime>(json['napravljenoU']),
      odbijanje: serializer.fromJson<String?>(json['odbijanje']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'kljuc': serializer.toJson<String>(kljuc),
      'korisnikId': serializer.toJson<String>(korisnikId),
      'zakupId': serializer.toJson<String>(zakupId),
      'akcija': serializer.toJson<String>(akcija),
      'napravljenoU': serializer.toJson<DateTime>(napravljenoU),
      'odbijanje': serializer.toJson<String?>(odbijanje),
    };
  }

  RedOperacijaData copyWith({
    int? id,
    String? kljuc,
    String? korisnikId,
    String? zakupId,
    String? akcija,
    DateTime? napravljenoU,
    Value<String?> odbijanje = const Value.absent(),
  }) => RedOperacijaData(
    id: id ?? this.id,
    kljuc: kljuc ?? this.kljuc,
    korisnikId: korisnikId ?? this.korisnikId,
    zakupId: zakupId ?? this.zakupId,
    akcija: akcija ?? this.akcija,
    napravljenoU: napravljenoU ?? this.napravljenoU,
    odbijanje: odbijanje.present ? odbijanje.value : this.odbijanje,
  );
  RedOperacijaData copyWithCompanion(RedOperacijaCompanion data) {
    return RedOperacijaData(
      id: data.id.present ? data.id.value : this.id,
      kljuc: data.kljuc.present ? data.kljuc.value : this.kljuc,
      korisnikId: data.korisnikId.present
          ? data.korisnikId.value
          : this.korisnikId,
      zakupId: data.zakupId.present ? data.zakupId.value : this.zakupId,
      akcija: data.akcija.present ? data.akcija.value : this.akcija,
      napravljenoU: data.napravljenoU.present
          ? data.napravljenoU.value
          : this.napravljenoU,
      odbijanje: data.odbijanje.present ? data.odbijanje.value : this.odbijanje,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RedOperacijaData(')
          ..write('id: $id, ')
          ..write('kljuc: $kljuc, ')
          ..write('korisnikId: $korisnikId, ')
          ..write('zakupId: $zakupId, ')
          ..write('akcija: $akcija, ')
          ..write('napravljenoU: $napravljenoU, ')
          ..write('odbijanje: $odbijanje')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    kljuc,
    korisnikId,
    zakupId,
    akcija,
    napravljenoU,
    odbijanje,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RedOperacijaData &&
          other.id == this.id &&
          other.kljuc == this.kljuc &&
          other.korisnikId == this.korisnikId &&
          other.zakupId == this.zakupId &&
          other.akcija == this.akcija &&
          other.napravljenoU == this.napravljenoU &&
          other.odbijanje == this.odbijanje);
}

class RedOperacijaCompanion extends UpdateCompanion<RedOperacijaData> {
  final Value<int> id;
  final Value<String> kljuc;
  final Value<String> korisnikId;
  final Value<String> zakupId;
  final Value<String> akcija;
  final Value<DateTime> napravljenoU;
  final Value<String?> odbijanje;
  const RedOperacijaCompanion({
    this.id = const Value.absent(),
    this.kljuc = const Value.absent(),
    this.korisnikId = const Value.absent(),
    this.zakupId = const Value.absent(),
    this.akcija = const Value.absent(),
    this.napravljenoU = const Value.absent(),
    this.odbijanje = const Value.absent(),
  });
  RedOperacijaCompanion.insert({
    this.id = const Value.absent(),
    required String kljuc,
    required String korisnikId,
    required String zakupId,
    required String akcija,
    required DateTime napravljenoU,
    this.odbijanje = const Value.absent(),
  }) : kljuc = Value(kljuc),
       korisnikId = Value(korisnikId),
       zakupId = Value(zakupId),
       akcija = Value(akcija),
       napravljenoU = Value(napravljenoU);
  static Insertable<RedOperacijaData> custom({
    Expression<int>? id,
    Expression<String>? kljuc,
    Expression<String>? korisnikId,
    Expression<String>? zakupId,
    Expression<String>? akcija,
    Expression<DateTime>? napravljenoU,
    Expression<String>? odbijanje,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (kljuc != null) 'kljuc': kljuc,
      if (korisnikId != null) 'korisnik_id': korisnikId,
      if (zakupId != null) 'zakup_id': zakupId,
      if (akcija != null) 'akcija': akcija,
      if (napravljenoU != null) 'napravljeno_u': napravljenoU,
      if (odbijanje != null) 'odbijanje': odbijanje,
    });
  }

  RedOperacijaCompanion copyWith({
    Value<int>? id,
    Value<String>? kljuc,
    Value<String>? korisnikId,
    Value<String>? zakupId,
    Value<String>? akcija,
    Value<DateTime>? napravljenoU,
    Value<String?>? odbijanje,
  }) {
    return RedOperacijaCompanion(
      id: id ?? this.id,
      kljuc: kljuc ?? this.kljuc,
      korisnikId: korisnikId ?? this.korisnikId,
      zakupId: zakupId ?? this.zakupId,
      akcija: akcija ?? this.akcija,
      napravljenoU: napravljenoU ?? this.napravljenoU,
      odbijanje: odbijanje ?? this.odbijanje,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (kljuc.present) {
      map['kljuc'] = Variable<String>(kljuc.value);
    }
    if (korisnikId.present) {
      map['korisnik_id'] = Variable<String>(korisnikId.value);
    }
    if (zakupId.present) {
      map['zakup_id'] = Variable<String>(zakupId.value);
    }
    if (akcija.present) {
      map['akcija'] = Variable<String>(akcija.value);
    }
    if (napravljenoU.present) {
      map['napravljeno_u'] = Variable<DateTime>(napravljenoU.value);
    }
    if (odbijanje.present) {
      map['odbijanje'] = Variable<String>(odbijanje.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RedOperacijaCompanion(')
          ..write('id: $id, ')
          ..write('kljuc: $kljuc, ')
          ..write('korisnikId: $korisnikId, ')
          ..write('zakupId: $zakupId, ')
          ..write('akcija: $akcija, ')
          ..write('napravljenoU: $napravljenoU, ')
          ..write('odbijanje: $odbijanje')
          ..write(')'))
        .toString();
  }
}

abstract class _$LokalnaBaza extends GeneratedDatabase {
  _$LokalnaBaza(QueryExecutor e) : super(e);
  $LokalnaBazaManager get managers => $LokalnaBazaManager(this);
  late final $SacuvaniZakupiTable sacuvaniZakupi = $SacuvaniZakupiTable(this);
  late final $OsvezavanjaTable osvezavanja = $OsvezavanjaTable(this);
  late final $RedOperacijaTable redOperacija = $RedOperacijaTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    sacuvaniZakupi,
    osvezavanja,
    redOperacija,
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
typedef $$RedOperacijaTableCreateCompanionBuilder =
    RedOperacijaCompanion Function({
      Value<int> id,
      required String kljuc,
      required String korisnikId,
      required String zakupId,
      required String akcija,
      required DateTime napravljenoU,
      Value<String?> odbijanje,
    });
typedef $$RedOperacijaTableUpdateCompanionBuilder =
    RedOperacijaCompanion Function({
      Value<int> id,
      Value<String> kljuc,
      Value<String> korisnikId,
      Value<String> zakupId,
      Value<String> akcija,
      Value<DateTime> napravljenoU,
      Value<String?> odbijanje,
    });

class $$RedOperacijaTableFilterComposer
    extends Composer<_$LokalnaBaza, $RedOperacijaTable> {
  $$RedOperacijaTableFilterComposer({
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

  ColumnFilters<String> get kljuc => $composableBuilder(
    column: $table.kljuc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get korisnikId => $composableBuilder(
    column: $table.korisnikId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get zakupId => $composableBuilder(
    column: $table.zakupId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get akcija => $composableBuilder(
    column: $table.akcija,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get napravljenoU => $composableBuilder(
    column: $table.napravljenoU,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get odbijanje => $composableBuilder(
    column: $table.odbijanje,
    builder: (column) => ColumnFilters(column),
  );
}

class $$RedOperacijaTableOrderingComposer
    extends Composer<_$LokalnaBaza, $RedOperacijaTable> {
  $$RedOperacijaTableOrderingComposer({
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

  ColumnOrderings<String> get kljuc => $composableBuilder(
    column: $table.kljuc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get korisnikId => $composableBuilder(
    column: $table.korisnikId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get zakupId => $composableBuilder(
    column: $table.zakupId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get akcija => $composableBuilder(
    column: $table.akcija,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get napravljenoU => $composableBuilder(
    column: $table.napravljenoU,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get odbijanje => $composableBuilder(
    column: $table.odbijanje,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$RedOperacijaTableAnnotationComposer
    extends Composer<_$LokalnaBaza, $RedOperacijaTable> {
  $$RedOperacijaTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get kljuc =>
      $composableBuilder(column: $table.kljuc, builder: (column) => column);

  GeneratedColumn<String> get korisnikId => $composableBuilder(
    column: $table.korisnikId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get zakupId =>
      $composableBuilder(column: $table.zakupId, builder: (column) => column);

  GeneratedColumn<String> get akcija =>
      $composableBuilder(column: $table.akcija, builder: (column) => column);

  GeneratedColumn<DateTime> get napravljenoU => $composableBuilder(
    column: $table.napravljenoU,
    builder: (column) => column,
  );

  GeneratedColumn<String> get odbijanje =>
      $composableBuilder(column: $table.odbijanje, builder: (column) => column);
}

class $$RedOperacijaTableTableManager
    extends
        RootTableManager<
          _$LokalnaBaza,
          $RedOperacijaTable,
          RedOperacijaData,
          $$RedOperacijaTableFilterComposer,
          $$RedOperacijaTableOrderingComposer,
          $$RedOperacijaTableAnnotationComposer,
          $$RedOperacijaTableCreateCompanionBuilder,
          $$RedOperacijaTableUpdateCompanionBuilder,
          (
            RedOperacijaData,
            BaseReferences<_$LokalnaBaza, $RedOperacijaTable, RedOperacijaData>,
          ),
          RedOperacijaData,
          PrefetchHooks Function()
        > {
  $$RedOperacijaTableTableManager(_$LokalnaBaza db, $RedOperacijaTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RedOperacijaTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RedOperacijaTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RedOperacijaTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> kljuc = const Value.absent(),
                Value<String> korisnikId = const Value.absent(),
                Value<String> zakupId = const Value.absent(),
                Value<String> akcija = const Value.absent(),
                Value<DateTime> napravljenoU = const Value.absent(),
                Value<String?> odbijanje = const Value.absent(),
              }) => RedOperacijaCompanion(
                id: id,
                kljuc: kljuc,
                korisnikId: korisnikId,
                zakupId: zakupId,
                akcija: akcija,
                napravljenoU: napravljenoU,
                odbijanje: odbijanje,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String kljuc,
                required String korisnikId,
                required String zakupId,
                required String akcija,
                required DateTime napravljenoU,
                Value<String?> odbijanje = const Value.absent(),
              }) => RedOperacijaCompanion.insert(
                id: id,
                kljuc: kljuc,
                korisnikId: korisnikId,
                zakupId: zakupId,
                akcija: akcija,
                napravljenoU: napravljenoU,
                odbijanje: odbijanje,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$RedOperacijaTable, RedOperacijaData>(table),
                  BaseReferences<
                    _$LokalnaBaza,
                    $RedOperacijaTable,
                    RedOperacijaData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$RedOperacijaTableProcessedTableManager =
    ProcessedTableManager<
      _$LokalnaBaza,
      $RedOperacijaTable,
      RedOperacijaData,
      $$RedOperacijaTableFilterComposer,
      $$RedOperacijaTableOrderingComposer,
      $$RedOperacijaTableAnnotationComposer,
      $$RedOperacijaTableCreateCompanionBuilder,
      $$RedOperacijaTableUpdateCompanionBuilder,
      (
        RedOperacijaData,
        BaseReferences<_$LokalnaBaza, $RedOperacijaTable, RedOperacijaData>,
      ),
      RedOperacijaData,
      PrefetchHooks Function()
    >;

class $LokalnaBazaManager {
  final _$LokalnaBaza _db;
  $LokalnaBazaManager(this._db);
  $$SacuvaniZakupiTableTableManager get sacuvaniZakupi =>
      $$SacuvaniZakupiTableTableManager(_db, _db.sacuvaniZakupi);
  $$OsvezavanjaTableTableManager get osvezavanja =>
      $$OsvezavanjaTableTableManager(_db, _db.osvezavanja);
  $$RedOperacijaTableTableManager get redOperacija =>
      $$RedOperacijaTableTableManager(_db, _db.redOperacija);
}
