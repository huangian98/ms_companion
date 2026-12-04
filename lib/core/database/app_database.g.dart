// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $HealthProfilesTable extends HealthProfiles
    with TableInfo<$HealthProfilesTable, HealthProfile> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $HealthProfilesTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _fullNameMeta = const VerificationMeta(
    'fullName',
  );
  @override
  late final GeneratedColumn<String> fullName = GeneratedColumn<String>(
    'full_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _msTypeMeta = const VerificationMeta('msType');
  @override
  late final GeneratedColumn<String> msType = GeneratedColumn<String>(
    'ms_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('RRMS'),
  );
  static const VerificationMeta _diagnosisDateMeta = const VerificationMeta(
    'diagnosisDate',
  );
  @override
  late final GeneratedColumn<DateTime> diagnosisDate =
      GeneratedColumn<DateTime>(
        'diagnosis_date',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _bloodTypeMeta = const VerificationMeta(
    'bloodType',
  );
  @override
  late final GeneratedColumn<String> bloodType = GeneratedColumn<String>(
    'blood_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _allergiesMeta = const VerificationMeta(
    'allergies',
  );
  @override
  late final GeneratedColumn<String> allergies = GeneratedColumn<String>(
    'allergies',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _emergencyNotesMeta = const VerificationMeta(
    'emergencyNotes',
  );
  @override
  late final GeneratedColumn<String> emergencyNotes = GeneratedColumn<String>(
    'emergency_notes',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _emergencyContactNameMeta =
      const VerificationMeta('emergencyContactName');
  @override
  late final GeneratedColumn<String> emergencyContactName =
      GeneratedColumn<String>(
        'emergency_contact_name',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant(''),
      );
  static const VerificationMeta _emergencyContactPhoneMeta =
      const VerificationMeta('emergencyContactPhone');
  @override
  late final GeneratedColumn<String> emergencyContactPhone =
      GeneratedColumn<String>(
        'emergency_contact_phone',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant(''),
      );
  static const VerificationMeta _regionCodeMeta = const VerificationMeta(
    'regionCode',
  );
  @override
  late final GeneratedColumn<String> regionCode = GeneratedColumn<String>(
    'region_code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('GLOBAL'),
  );
  static const VerificationMeta _tempUnitMeta = const VerificationMeta(
    'tempUnit',
  );
  @override
  late final GeneratedColumn<String> tempUnit = GeneratedColumn<String>(
    'temp_unit',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('C'),
  );
  static const VerificationMeta _dailySpoonBudgetMeta = const VerificationMeta(
    'dailySpoonBudget',
  );
  @override
  late final GeneratedColumn<int> dailySpoonBudget = GeneratedColumn<int>(
    'daily_spoon_budget',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(12),
  );
  static const VerificationMeta _dailyHydrationGoalMlMeta =
      const VerificationMeta('dailyHydrationGoalMl');
  @override
  late final GeneratedColumn<int> dailyHydrationGoalMl = GeneratedColumn<int>(
    'daily_hydration_goal_ml',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(2000),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    fullName,
    msType,
    diagnosisDate,
    bloodType,
    allergies,
    emergencyNotes,
    emergencyContactName,
    emergencyContactPhone,
    regionCode,
    tempUnit,
    dailySpoonBudget,
    dailyHydrationGoalMl,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'health_profiles';
  @override
  VerificationContext validateIntegrity(
    Insertable<HealthProfile> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('full_name')) {
      context.handle(
        _fullNameMeta,
        fullName.isAcceptableOrUnknown(data['full_name']!, _fullNameMeta),
      );
    }
    if (data.containsKey('ms_type')) {
      context.handle(
        _msTypeMeta,
        msType.isAcceptableOrUnknown(data['ms_type']!, _msTypeMeta),
      );
    }
    if (data.containsKey('diagnosis_date')) {
      context.handle(
        _diagnosisDateMeta,
        diagnosisDate.isAcceptableOrUnknown(
          data['diagnosis_date']!,
          _diagnosisDateMeta,
        ),
      );
    }
    if (data.containsKey('blood_type')) {
      context.handle(
        _bloodTypeMeta,
        bloodType.isAcceptableOrUnknown(data['blood_type']!, _bloodTypeMeta),
      );
    }
    if (data.containsKey('allergies')) {
      context.handle(
        _allergiesMeta,
        allergies.isAcceptableOrUnknown(data['allergies']!, _allergiesMeta),
      );
    }
    if (data.containsKey('emergency_notes')) {
      context.handle(
        _emergencyNotesMeta,
        emergencyNotes.isAcceptableOrUnknown(
          data['emergency_notes']!,
          _emergencyNotesMeta,
        ),
      );
    }
    if (data.containsKey('emergency_contact_name')) {
      context.handle(
        _emergencyContactNameMeta,
        emergencyContactName.isAcceptableOrUnknown(
          data['emergency_contact_name']!,
          _emergencyContactNameMeta,
        ),
      );
    }
    if (data.containsKey('emergency_contact_phone')) {
      context.handle(
        _emergencyContactPhoneMeta,
        emergencyContactPhone.isAcceptableOrUnknown(
          data['emergency_contact_phone']!,
          _emergencyContactPhoneMeta,
        ),
      );
    }
    if (data.containsKey('region_code')) {
      context.handle(
        _regionCodeMeta,
        regionCode.isAcceptableOrUnknown(data['region_code']!, _regionCodeMeta),
      );
    }
    if (data.containsKey('temp_unit')) {
      context.handle(
        _tempUnitMeta,
        tempUnit.isAcceptableOrUnknown(data['temp_unit']!, _tempUnitMeta),
      );
    }
    if (data.containsKey('daily_spoon_budget')) {
      context.handle(
        _dailySpoonBudgetMeta,
        dailySpoonBudget.isAcceptableOrUnknown(
          data['daily_spoon_budget']!,
          _dailySpoonBudgetMeta,
        ),
      );
    }
    if (data.containsKey('daily_hydration_goal_ml')) {
      context.handle(
        _dailyHydrationGoalMlMeta,
        dailyHydrationGoalMl.isAcceptableOrUnknown(
          data['daily_hydration_goal_ml']!,
          _dailyHydrationGoalMlMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  HealthProfile map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return HealthProfile(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      fullName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}full_name'],
      )!,
      msType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}ms_type'],
      )!,
      diagnosisDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}diagnosis_date'],
      ),
      bloodType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}blood_type'],
      )!,
      allergies: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}allergies'],
      )!,
      emergencyNotes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}emergency_notes'],
      )!,
      emergencyContactName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}emergency_contact_name'],
      )!,
      emergencyContactPhone: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}emergency_contact_phone'],
      )!,
      regionCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}region_code'],
      )!,
      tempUnit: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}temp_unit'],
      )!,
      dailySpoonBudget: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}daily_spoon_budget'],
      )!,
      dailyHydrationGoalMl: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}daily_hydration_goal_ml'],
      )!,
    );
  }

  @override
  $HealthProfilesTable createAlias(String alias) {
    return $HealthProfilesTable(attachedDatabase, alias);
  }
}

class HealthProfile extends DataClass implements Insertable<HealthProfile> {
  final int id;
  final String fullName;
  final String msType;
  final DateTime? diagnosisDate;
  final String bloodType;
  final String allergies;
  final String emergencyNotes;
  final String emergencyContactName;
  final String emergencyContactPhone;
  final String regionCode;
  final String tempUnit;
  final int dailySpoonBudget;
  final int dailyHydrationGoalMl;
  const HealthProfile({
    required this.id,
    required this.fullName,
    required this.msType,
    this.diagnosisDate,
    required this.bloodType,
    required this.allergies,
    required this.emergencyNotes,
    required this.emergencyContactName,
    required this.emergencyContactPhone,
    required this.regionCode,
    required this.tempUnit,
    required this.dailySpoonBudget,
    required this.dailyHydrationGoalMl,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['full_name'] = Variable<String>(fullName);
    map['ms_type'] = Variable<String>(msType);
    if (!nullToAbsent || diagnosisDate != null) {
      map['diagnosis_date'] = Variable<DateTime>(diagnosisDate);
    }
    map['blood_type'] = Variable<String>(bloodType);
    map['allergies'] = Variable<String>(allergies);
    map['emergency_notes'] = Variable<String>(emergencyNotes);
    map['emergency_contact_name'] = Variable<String>(emergencyContactName);
    map['emergency_contact_phone'] = Variable<String>(emergencyContactPhone);
    map['region_code'] = Variable<String>(regionCode);
    map['temp_unit'] = Variable<String>(tempUnit);
    map['daily_spoon_budget'] = Variable<int>(dailySpoonBudget);
    map['daily_hydration_goal_ml'] = Variable<int>(dailyHydrationGoalMl);
    return map;
  }

  HealthProfilesCompanion toCompanion(bool nullToAbsent) {
    return HealthProfilesCompanion(
      id: Value(id),
      fullName: Value(fullName),
      msType: Value(msType),
      diagnosisDate: diagnosisDate == null && nullToAbsent
          ? const Value.absent()
          : Value(diagnosisDate),
      bloodType: Value(bloodType),
      allergies: Value(allergies),
      emergencyNotes: Value(emergencyNotes),
      emergencyContactName: Value(emergencyContactName),
      emergencyContactPhone: Value(emergencyContactPhone),
      regionCode: Value(regionCode),
      tempUnit: Value(tempUnit),
      dailySpoonBudget: Value(dailySpoonBudget),
      dailyHydrationGoalMl: Value(dailyHydrationGoalMl),
    );
  }

  factory HealthProfile.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return HealthProfile(
      id: serializer.fromJson<int>(json['id']),
      fullName: serializer.fromJson<String>(json['fullName']),
      msType: serializer.fromJson<String>(json['msType']),
      diagnosisDate: serializer.fromJson<DateTime?>(json['diagnosisDate']),
      bloodType: serializer.fromJson<String>(json['bloodType']),
      allergies: serializer.fromJson<String>(json['allergies']),
      emergencyNotes: serializer.fromJson<String>(json['emergencyNotes']),
      emergencyContactName: serializer.fromJson<String>(
        json['emergencyContactName'],
      ),
      emergencyContactPhone: serializer.fromJson<String>(
        json['emergencyContactPhone'],
      ),
      regionCode: serializer.fromJson<String>(json['regionCode']),
      tempUnit: serializer.fromJson<String>(json['tempUnit']),
      dailySpoonBudget: serializer.fromJson<int>(json['dailySpoonBudget']),
      dailyHydrationGoalMl: serializer.fromJson<int>(
        json['dailyHydrationGoalMl'],
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'fullName': serializer.toJson<String>(fullName),
      'msType': serializer.toJson<String>(msType),
      'diagnosisDate': serializer.toJson<DateTime?>(diagnosisDate),
      'bloodType': serializer.toJson<String>(bloodType),
      'allergies': serializer.toJson<String>(allergies),
      'emergencyNotes': serializer.toJson<String>(emergencyNotes),
      'emergencyContactName': serializer.toJson<String>(emergencyContactName),
      'emergencyContactPhone': serializer.toJson<String>(emergencyContactPhone),
      'regionCode': serializer.toJson<String>(regionCode),
      'tempUnit': serializer.toJson<String>(tempUnit),
      'dailySpoonBudget': serializer.toJson<int>(dailySpoonBudget),
      'dailyHydrationGoalMl': serializer.toJson<int>(dailyHydrationGoalMl),
    };
  }

  HealthProfile copyWith({
    int? id,
    String? fullName,
    String? msType,
    Value<DateTime?> diagnosisDate = const Value.absent(),
    String? bloodType,
    String? allergies,
    String? emergencyNotes,
    String? emergencyContactName,
    String? emergencyContactPhone,
    String? regionCode,
    String? tempUnit,
    int? dailySpoonBudget,
    int? dailyHydrationGoalMl,
  }) => HealthProfile(
    id: id ?? this.id,
    fullName: fullName ?? this.fullName,
    msType: msType ?? this.msType,
    diagnosisDate: diagnosisDate.present
        ? diagnosisDate.value
        : this.diagnosisDate,
    bloodType: bloodType ?? this.bloodType,
    allergies: allergies ?? this.allergies,
    emergencyNotes: emergencyNotes ?? this.emergencyNotes,
    emergencyContactName: emergencyContactName ?? this.emergencyContactName,
    emergencyContactPhone: emergencyContactPhone ?? this.emergencyContactPhone,
    regionCode: regionCode ?? this.regionCode,
    tempUnit: tempUnit ?? this.tempUnit,
    dailySpoonBudget: dailySpoonBudget ?? this.dailySpoonBudget,
    dailyHydrationGoalMl: dailyHydrationGoalMl ?? this.dailyHydrationGoalMl,
  );
  HealthProfile copyWithCompanion(HealthProfilesCompanion data) {
    return HealthProfile(
      id: data.id.present ? data.id.value : this.id,
      fullName: data.fullName.present ? data.fullName.value : this.fullName,
      msType: data.msType.present ? data.msType.value : this.msType,
      diagnosisDate: data.diagnosisDate.present
          ? data.diagnosisDate.value
          : this.diagnosisDate,
      bloodType: data.bloodType.present ? data.bloodType.value : this.bloodType,
      allergies: data.allergies.present ? data.allergies.value : this.allergies,
      emergencyNotes: data.emergencyNotes.present
          ? data.emergencyNotes.value
          : this.emergencyNotes,
      emergencyContactName: data.emergencyContactName.present
          ? data.emergencyContactName.value
          : this.emergencyContactName,
      emergencyContactPhone: data.emergencyContactPhone.present
          ? data.emergencyContactPhone.value
          : this.emergencyContactPhone,
      regionCode: data.regionCode.present
          ? data.regionCode.value
          : this.regionCode,
      tempUnit: data.tempUnit.present ? data.tempUnit.value : this.tempUnit,
      dailySpoonBudget: data.dailySpoonBudget.present
          ? data.dailySpoonBudget.value
          : this.dailySpoonBudget,
      dailyHydrationGoalMl: data.dailyHydrationGoalMl.present
          ? data.dailyHydrationGoalMl.value
          : this.dailyHydrationGoalMl,
    );
  }

  @override
  String toString() {
    return (StringBuffer('HealthProfile(')
          ..write('id: $id, ')
          ..write('fullName: $fullName, ')
          ..write('msType: $msType, ')
          ..write('diagnosisDate: $diagnosisDate, ')
          ..write('bloodType: $bloodType, ')
          ..write('allergies: $allergies, ')
          ..write('emergencyNotes: $emergencyNotes, ')
          ..write('emergencyContactName: $emergencyContactName, ')
          ..write('emergencyContactPhone: $emergencyContactPhone, ')
          ..write('regionCode: $regionCode, ')
          ..write('tempUnit: $tempUnit, ')
          ..write('dailySpoonBudget: $dailySpoonBudget, ')
          ..write('dailyHydrationGoalMl: $dailyHydrationGoalMl')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    fullName,
    msType,
    diagnosisDate,
    bloodType,
    allergies,
    emergencyNotes,
    emergencyContactName,
    emergencyContactPhone,
    regionCode,
    tempUnit,
    dailySpoonBudget,
    dailyHydrationGoalMl,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is HealthProfile &&
          other.id == this.id &&
          other.fullName == this.fullName &&
          other.msType == this.msType &&
          other.diagnosisDate == this.diagnosisDate &&
          other.bloodType == this.bloodType &&
          other.allergies == this.allergies &&
          other.emergencyNotes == this.emergencyNotes &&
          other.emergencyContactName == this.emergencyContactName &&
          other.emergencyContactPhone == this.emergencyContactPhone &&
          other.regionCode == this.regionCode &&
          other.tempUnit == this.tempUnit &&
          other.dailySpoonBudget == this.dailySpoonBudget &&
          other.dailyHydrationGoalMl == this.dailyHydrationGoalMl);
}

class HealthProfilesCompanion extends UpdateCompanion<HealthProfile> {
  final Value<int> id;
  final Value<String> fullName;
  final Value<String> msType;
  final Value<DateTime?> diagnosisDate;
  final Value<String> bloodType;
  final Value<String> allergies;
  final Value<String> emergencyNotes;
  final Value<String> emergencyContactName;
  final Value<String> emergencyContactPhone;
  final Value<String> regionCode;
  final Value<String> tempUnit;
  final Value<int> dailySpoonBudget;
  final Value<int> dailyHydrationGoalMl;
  const HealthProfilesCompanion({
    this.id = const Value.absent(),
    this.fullName = const Value.absent(),
    this.msType = const Value.absent(),
    this.diagnosisDate = const Value.absent(),
    this.bloodType = const Value.absent(),
    this.allergies = const Value.absent(),
    this.emergencyNotes = const Value.absent(),
    this.emergencyContactName = const Value.absent(),
    this.emergencyContactPhone = const Value.absent(),
    this.regionCode = const Value.absent(),
    this.tempUnit = const Value.absent(),
    this.dailySpoonBudget = const Value.absent(),
    this.dailyHydrationGoalMl = const Value.absent(),
  });
  HealthProfilesCompanion.insert({
    this.id = const Value.absent(),
    this.fullName = const Value.absent(),
    this.msType = const Value.absent(),
    this.diagnosisDate = const Value.absent(),
    this.bloodType = const Value.absent(),
    this.allergies = const Value.absent(),
    this.emergencyNotes = const Value.absent(),
    this.emergencyContactName = const Value.absent(),
    this.emergencyContactPhone = const Value.absent(),
    this.regionCode = const Value.absent(),
    this.tempUnit = const Value.absent(),
    this.dailySpoonBudget = const Value.absent(),
    this.dailyHydrationGoalMl = const Value.absent(),
  });
  static Insertable<HealthProfile> custom({
    Expression<int>? id,
    Expression<String>? fullName,
    Expression<String>? msType,
    Expression<DateTime>? diagnosisDate,
    Expression<String>? bloodType,
    Expression<String>? allergies,
    Expression<String>? emergencyNotes,
    Expression<String>? emergencyContactName,
    Expression<String>? emergencyContactPhone,
    Expression<String>? regionCode,
    Expression<String>? tempUnit,
    Expression<int>? dailySpoonBudget,
    Expression<int>? dailyHydrationGoalMl,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (fullName != null) 'full_name': fullName,
      if (msType != null) 'ms_type': msType,
      if (diagnosisDate != null) 'diagnosis_date': diagnosisDate,
      if (bloodType != null) 'blood_type': bloodType,
      if (allergies != null) 'allergies': allergies,
      if (emergencyNotes != null) 'emergency_notes': emergencyNotes,
      if (emergencyContactName != null)
        'emergency_contact_name': emergencyContactName,
      if (emergencyContactPhone != null)
        'emergency_contact_phone': emergencyContactPhone,
      if (regionCode != null) 'region_code': regionCode,
      if (tempUnit != null) 'temp_unit': tempUnit,
      if (dailySpoonBudget != null) 'daily_spoon_budget': dailySpoonBudget,
      if (dailyHydrationGoalMl != null)
        'daily_hydration_goal_ml': dailyHydrationGoalMl,
    });
  }

  HealthProfilesCompanion copyWith({
    Value<int>? id,
    Value<String>? fullName,
    Value<String>? msType,
    Value<DateTime?>? diagnosisDate,
    Value<String>? bloodType,
    Value<String>? allergies,
    Value<String>? emergencyNotes,
    Value<String>? emergencyContactName,
    Value<String>? emergencyContactPhone,
    Value<String>? regionCode,
    Value<String>? tempUnit,
    Value<int>? dailySpoonBudget,
    Value<int>? dailyHydrationGoalMl,
  }) {
    return HealthProfilesCompanion(
      id: id ?? this.id,
      fullName: fullName ?? this.fullName,
      msType: msType ?? this.msType,
      diagnosisDate: diagnosisDate ?? this.diagnosisDate,
      bloodType: bloodType ?? this.bloodType,
      allergies: allergies ?? this.allergies,
      emergencyNotes: emergencyNotes ?? this.emergencyNotes,
      emergencyContactName: emergencyContactName ?? this.emergencyContactName,
      emergencyContactPhone:
          emergencyContactPhone ?? this.emergencyContactPhone,
      regionCode: regionCode ?? this.regionCode,
      tempUnit: tempUnit ?? this.tempUnit,
      dailySpoonBudget: dailySpoonBudget ?? this.dailySpoonBudget,
      dailyHydrationGoalMl: dailyHydrationGoalMl ?? this.dailyHydrationGoalMl,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (fullName.present) {
      map['full_name'] = Variable<String>(fullName.value);
    }
    if (msType.present) {
      map['ms_type'] = Variable<String>(msType.value);
    }
    if (diagnosisDate.present) {
      map['diagnosis_date'] = Variable<DateTime>(diagnosisDate.value);
    }
    if (bloodType.present) {
      map['blood_type'] = Variable<String>(bloodType.value);
    }
    if (allergies.present) {
      map['allergies'] = Variable<String>(allergies.value);
    }
    if (emergencyNotes.present) {
      map['emergency_notes'] = Variable<String>(emergencyNotes.value);
    }
    if (emergencyContactName.present) {
      map['emergency_contact_name'] = Variable<String>(
        emergencyContactName.value,
      );
    }
    if (emergencyContactPhone.present) {
      map['emergency_contact_phone'] = Variable<String>(
        emergencyContactPhone.value,
      );
    }
    if (regionCode.present) {
      map['region_code'] = Variable<String>(regionCode.value);
    }
    if (tempUnit.present) {
      map['temp_unit'] = Variable<String>(tempUnit.value);
    }
    if (dailySpoonBudget.present) {
      map['daily_spoon_budget'] = Variable<int>(dailySpoonBudget.value);
    }
    if (dailyHydrationGoalMl.present) {
      map['daily_hydration_goal_ml'] = Variable<int>(
        dailyHydrationGoalMl.value,
      );
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('HealthProfilesCompanion(')
          ..write('id: $id, ')
          ..write('fullName: $fullName, ')
          ..write('msType: $msType, ')
          ..write('diagnosisDate: $diagnosisDate, ')
          ..write('bloodType: $bloodType, ')
          ..write('allergies: $allergies, ')
          ..write('emergencyNotes: $emergencyNotes, ')
          ..write('emergencyContactName: $emergencyContactName, ')
          ..write('emergencyContactPhone: $emergencyContactPhone, ')
          ..write('regionCode: $regionCode, ')
          ..write('tempUnit: $tempUnit, ')
          ..write('dailySpoonBudget: $dailySpoonBudget, ')
          ..write('dailyHydrationGoalMl: $dailyHydrationGoalMl')
          ..write(')'))
        .toString();
  }
}

class $CareTeamMembersTable extends CareTeamMembers
    with TableInfo<$CareTeamMembersTable, CareTeamMember> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CareTeamMembersTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _roleMeta = const VerificationMeta('role');
  @override
  late final GeneratedColumn<String> role = GeneratedColumn<String>(
    'role',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _phoneMeta = const VerificationMeta('phone');
  @override
  late final GeneratedColumn<String> phone = GeneratedColumn<String>(
    'phone',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _clinicMeta = const VerificationMeta('clinic');
  @override
  late final GeneratedColumn<String> clinic = GeneratedColumn<String>(
    'clinic',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  @override
  List<GeneratedColumn> get $columns => [id, name, role, phone, clinic, notes];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'care_team_members';
  @override
  VerificationContext validateIntegrity(
    Insertable<CareTeamMember> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('role')) {
      context.handle(
        _roleMeta,
        role.isAcceptableOrUnknown(data['role']!, _roleMeta),
      );
    } else if (isInserting) {
      context.missing(_roleMeta);
    }
    if (data.containsKey('phone')) {
      context.handle(
        _phoneMeta,
        phone.isAcceptableOrUnknown(data['phone']!, _phoneMeta),
      );
    }
    if (data.containsKey('clinic')) {
      context.handle(
        _clinicMeta,
        clinic.isAcceptableOrUnknown(data['clinic']!, _clinicMeta),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CareTeamMember map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CareTeamMember(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      role: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}role'],
      )!,
      phone: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}phone'],
      )!,
      clinic: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}clinic'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      )!,
    );
  }

  @override
  $CareTeamMembersTable createAlias(String alias) {
    return $CareTeamMembersTable(attachedDatabase, alias);
  }
}

class CareTeamMember extends DataClass implements Insertable<CareTeamMember> {
  final int id;
  final String name;
  final String role;
  final String phone;
  final String clinic;
  final String notes;
  const CareTeamMember({
    required this.id,
    required this.name,
    required this.role,
    required this.phone,
    required this.clinic,
    required this.notes,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['role'] = Variable<String>(role);
    map['phone'] = Variable<String>(phone);
    map['clinic'] = Variable<String>(clinic);
    map['notes'] = Variable<String>(notes);
    return map;
  }

  CareTeamMembersCompanion toCompanion(bool nullToAbsent) {
    return CareTeamMembersCompanion(
      id: Value(id),
      name: Value(name),
      role: Value(role),
      phone: Value(phone),
      clinic: Value(clinic),
      notes: Value(notes),
    );
  }

  factory CareTeamMember.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CareTeamMember(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      role: serializer.fromJson<String>(json['role']),
      phone: serializer.fromJson<String>(json['phone']),
      clinic: serializer.fromJson<String>(json['clinic']),
      notes: serializer.fromJson<String>(json['notes']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'role': serializer.toJson<String>(role),
      'phone': serializer.toJson<String>(phone),
      'clinic': serializer.toJson<String>(clinic),
      'notes': serializer.toJson<String>(notes),
    };
  }

  CareTeamMember copyWith({
    int? id,
    String? name,
    String? role,
    String? phone,
    String? clinic,
    String? notes,
  }) => CareTeamMember(
    id: id ?? this.id,
    name: name ?? this.name,
    role: role ?? this.role,
    phone: phone ?? this.phone,
    clinic: clinic ?? this.clinic,
    notes: notes ?? this.notes,
  );
  CareTeamMember copyWithCompanion(CareTeamMembersCompanion data) {
    return CareTeamMember(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      role: data.role.present ? data.role.value : this.role,
      phone: data.phone.present ? data.phone.value : this.phone,
      clinic: data.clinic.present ? data.clinic.value : this.clinic,
      notes: data.notes.present ? data.notes.value : this.notes,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CareTeamMember(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('role: $role, ')
          ..write('phone: $phone, ')
          ..write('clinic: $clinic, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, role, phone, clinic, notes);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CareTeamMember &&
          other.id == this.id &&
          other.name == this.name &&
          other.role == this.role &&
          other.phone == this.phone &&
          other.clinic == this.clinic &&
          other.notes == this.notes);
}

class CareTeamMembersCompanion extends UpdateCompanion<CareTeamMember> {
  final Value<int> id;
  final Value<String> name;
  final Value<String> role;
  final Value<String> phone;
  final Value<String> clinic;
  final Value<String> notes;
  const CareTeamMembersCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.role = const Value.absent(),
    this.phone = const Value.absent(),
    this.clinic = const Value.absent(),
    this.notes = const Value.absent(),
  });
  CareTeamMembersCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required String role,
    this.phone = const Value.absent(),
    this.clinic = const Value.absent(),
    this.notes = const Value.absent(),
  }) : name = Value(name),
       role = Value(role);
  static Insertable<CareTeamMember> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? role,
    Expression<String>? phone,
    Expression<String>? clinic,
    Expression<String>? notes,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (role != null) 'role': role,
      if (phone != null) 'phone': phone,
      if (clinic != null) 'clinic': clinic,
      if (notes != null) 'notes': notes,
    });
  }

  CareTeamMembersCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<String>? role,
    Value<String>? phone,
    Value<String>? clinic,
    Value<String>? notes,
  }) {
    return CareTeamMembersCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      role: role ?? this.role,
      phone: phone ?? this.phone,
      clinic: clinic ?? this.clinic,
      notes: notes ?? this.notes,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (role.present) {
      map['role'] = Variable<String>(role.value);
    }
    if (phone.present) {
      map['phone'] = Variable<String>(phone.value);
    }
    if (clinic.present) {
      map['clinic'] = Variable<String>(clinic.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CareTeamMembersCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('role: $role, ')
          ..write('phone: $phone, ')
          ..write('clinic: $clinic, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }
}

class $MedicationsTable extends Medications
    with TableInfo<$MedicationsTable, Medication> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MedicationsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _categoryMeta = const VerificationMeta(
    'category',
  );
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
    'category',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dosageMeta = const VerificationMeta('dosage');
  @override
  late final GeneratedColumn<String> dosage = GeneratedColumn<String>(
    'dosage',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _scheduleTypeMeta = const VerificationMeta(
    'scheduleType',
  );
  @override
  late final GeneratedColumn<String> scheduleType = GeneratedColumn<String>(
    'schedule_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _intervalDaysMeta = const VerificationMeta(
    'intervalDays',
  );
  @override
  late final GeneratedColumn<int> intervalDays = GeneratedColumn<int>(
    'interval_days',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _reminderTimeMeta = const VerificationMeta(
    'reminderTime',
  );
  @override
  late final GeneratedColumn<String> reminderTime = GeneratedColumn<String>(
    'reminder_time',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('08:00'),
  );
  static const VerificationMeta _trackInjectionSiteMeta =
      const VerificationMeta('trackInjectionSite');
  @override
  late final GeneratedColumn<bool> trackInjectionSite = GeneratedColumn<bool>(
    'track_injection_site',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("track_injection_site" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _isActiveMeta = const VerificationMeta(
    'isActive',
  );
  @override
  late final GeneratedColumn<bool> isActive = GeneratedColumn<bool>(
    'is_active',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_active" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _nextDueAtMeta = const VerificationMeta(
    'nextDueAt',
  );
  @override
  late final GeneratedColumn<DateTime> nextDueAt = GeneratedColumn<DateTime>(
    'next_due_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _remainingAmountMeta = const VerificationMeta(
    'remainingAmount',
  );
  @override
  late final GeneratedColumn<int> remainingAmount = GeneratedColumn<int>(
    'remaining_amount',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _refillThresholdMeta = const VerificationMeta(
    'refillThreshold',
  );
  @override
  late final GeneratedColumn<int> refillThreshold = GeneratedColumn<int>(
    'refill_threshold',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    category,
    dosage,
    scheduleType,
    intervalDays,
    reminderTime,
    trackInjectionSite,
    isActive,
    nextDueAt,
    remainingAmount,
    refillThreshold,
    notes,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'medications';
  @override
  VerificationContext validateIntegrity(
    Insertable<Medication> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryMeta);
    }
    if (data.containsKey('dosage')) {
      context.handle(
        _dosageMeta,
        dosage.isAcceptableOrUnknown(data['dosage']!, _dosageMeta),
      );
    } else if (isInserting) {
      context.missing(_dosageMeta);
    }
    if (data.containsKey('schedule_type')) {
      context.handle(
        _scheduleTypeMeta,
        scheduleType.isAcceptableOrUnknown(
          data['schedule_type']!,
          _scheduleTypeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_scheduleTypeMeta);
    }
    if (data.containsKey('interval_days')) {
      context.handle(
        _intervalDaysMeta,
        intervalDays.isAcceptableOrUnknown(
          data['interval_days']!,
          _intervalDaysMeta,
        ),
      );
    }
    if (data.containsKey('reminder_time')) {
      context.handle(
        _reminderTimeMeta,
        reminderTime.isAcceptableOrUnknown(
          data['reminder_time']!,
          _reminderTimeMeta,
        ),
      );
    }
    if (data.containsKey('track_injection_site')) {
      context.handle(
        _trackInjectionSiteMeta,
        trackInjectionSite.isAcceptableOrUnknown(
          data['track_injection_site']!,
          _trackInjectionSiteMeta,
        ),
      );
    }
    if (data.containsKey('is_active')) {
      context.handle(
        _isActiveMeta,
        isActive.isAcceptableOrUnknown(data['is_active']!, _isActiveMeta),
      );
    }
    if (data.containsKey('next_due_at')) {
      context.handle(
        _nextDueAtMeta,
        nextDueAt.isAcceptableOrUnknown(data['next_due_at']!, _nextDueAtMeta),
      );
    }
    if (data.containsKey('remaining_amount')) {
      context.handle(
        _remainingAmountMeta,
        remainingAmount.isAcceptableOrUnknown(
          data['remaining_amount']!,
          _remainingAmountMeta,
        ),
      );
    }
    if (data.containsKey('refill_threshold')) {
      context.handle(
        _refillThresholdMeta,
        refillThreshold.isAcceptableOrUnknown(
          data['refill_threshold']!,
          _refillThresholdMeta,
        ),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Medication map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Medication(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      category: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category'],
      )!,
      dosage: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}dosage'],
      )!,
      scheduleType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}schedule_type'],
      )!,
      intervalDays: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}interval_days'],
      )!,
      reminderTime: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reminder_time'],
      )!,
      trackInjectionSite: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}track_injection_site'],
      )!,
      isActive: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_active'],
      )!,
      nextDueAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}next_due_at'],
      ),
      remainingAmount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}remaining_amount'],
      ),
      refillThreshold: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}refill_threshold'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      )!,
    );
  }

  @override
  $MedicationsTable createAlias(String alias) {
    return $MedicationsTable(attachedDatabase, alias);
  }
}

class Medication extends DataClass implements Insertable<Medication> {
  final int id;
  final String name;
  final String category;
  final String dosage;
  final String scheduleType;
  final int intervalDays;
  final String reminderTime;
  final bool trackInjectionSite;
  final bool isActive;
  final DateTime? nextDueAt;
  final int? remainingAmount;
  final int? refillThreshold;
  final String notes;
  const Medication({
    required this.id,
    required this.name,
    required this.category,
    required this.dosage,
    required this.scheduleType,
    required this.intervalDays,
    required this.reminderTime,
    required this.trackInjectionSite,
    required this.isActive,
    this.nextDueAt,
    this.remainingAmount,
    this.refillThreshold,
    required this.notes,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['category'] = Variable<String>(category);
    map['dosage'] = Variable<String>(dosage);
    map['schedule_type'] = Variable<String>(scheduleType);
    map['interval_days'] = Variable<int>(intervalDays);
    map['reminder_time'] = Variable<String>(reminderTime);
    map['track_injection_site'] = Variable<bool>(trackInjectionSite);
    map['is_active'] = Variable<bool>(isActive);
    if (!nullToAbsent || nextDueAt != null) {
      map['next_due_at'] = Variable<DateTime>(nextDueAt);
    }
    if (!nullToAbsent || remainingAmount != null) {
      map['remaining_amount'] = Variable<int>(remainingAmount);
    }
    if (!nullToAbsent || refillThreshold != null) {
      map['refill_threshold'] = Variable<int>(refillThreshold);
    }
    map['notes'] = Variable<String>(notes);
    return map;
  }

  MedicationsCompanion toCompanion(bool nullToAbsent) {
    return MedicationsCompanion(
      id: Value(id),
      name: Value(name),
      category: Value(category),
      dosage: Value(dosage),
      scheduleType: Value(scheduleType),
      intervalDays: Value(intervalDays),
      reminderTime: Value(reminderTime),
      trackInjectionSite: Value(trackInjectionSite),
      isActive: Value(isActive),
      nextDueAt: nextDueAt == null && nullToAbsent
          ? const Value.absent()
          : Value(nextDueAt),
      remainingAmount: remainingAmount == null && nullToAbsent
          ? const Value.absent()
          : Value(remainingAmount),
      refillThreshold: refillThreshold == null && nullToAbsent
          ? const Value.absent()
          : Value(refillThreshold),
      notes: Value(notes),
    );
  }

  factory Medication.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Medication(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      category: serializer.fromJson<String>(json['category']),
      dosage: serializer.fromJson<String>(json['dosage']),
      scheduleType: serializer.fromJson<String>(json['scheduleType']),
      intervalDays: serializer.fromJson<int>(json['intervalDays']),
      reminderTime: serializer.fromJson<String>(json['reminderTime']),
      trackInjectionSite: serializer.fromJson<bool>(json['trackInjectionSite']),
      isActive: serializer.fromJson<bool>(json['isActive']),
      nextDueAt: serializer.fromJson<DateTime?>(json['nextDueAt']),
      remainingAmount: serializer.fromJson<int?>(json['remainingAmount']),
      refillThreshold: serializer.fromJson<int?>(json['refillThreshold']),
      notes: serializer.fromJson<String>(json['notes']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'category': serializer.toJson<String>(category),
      'dosage': serializer.toJson<String>(dosage),
      'scheduleType': serializer.toJson<String>(scheduleType),
      'intervalDays': serializer.toJson<int>(intervalDays),
      'reminderTime': serializer.toJson<String>(reminderTime),
      'trackInjectionSite': serializer.toJson<bool>(trackInjectionSite),
      'isActive': serializer.toJson<bool>(isActive),
      'nextDueAt': serializer.toJson<DateTime?>(nextDueAt),
      'remainingAmount': serializer.toJson<int?>(remainingAmount),
      'refillThreshold': serializer.toJson<int?>(refillThreshold),
      'notes': serializer.toJson<String>(notes),
    };
  }

  Medication copyWith({
    int? id,
    String? name,
    String? category,
    String? dosage,
    String? scheduleType,
    int? intervalDays,
    String? reminderTime,
    bool? trackInjectionSite,
    bool? isActive,
    Value<DateTime?> nextDueAt = const Value.absent(),
    Value<int?> remainingAmount = const Value.absent(),
    Value<int?> refillThreshold = const Value.absent(),
    String? notes,
  }) => Medication(
    id: id ?? this.id,
    name: name ?? this.name,
    category: category ?? this.category,
    dosage: dosage ?? this.dosage,
    scheduleType: scheduleType ?? this.scheduleType,
    intervalDays: intervalDays ?? this.intervalDays,
    reminderTime: reminderTime ?? this.reminderTime,
    trackInjectionSite: trackInjectionSite ?? this.trackInjectionSite,
    isActive: isActive ?? this.isActive,
    nextDueAt: nextDueAt.present ? nextDueAt.value : this.nextDueAt,
    remainingAmount: remainingAmount.present
        ? remainingAmount.value
        : this.remainingAmount,
    refillThreshold: refillThreshold.present
        ? refillThreshold.value
        : this.refillThreshold,
    notes: notes ?? this.notes,
  );
  Medication copyWithCompanion(MedicationsCompanion data) {
    return Medication(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      category: data.category.present ? data.category.value : this.category,
      dosage: data.dosage.present ? data.dosage.value : this.dosage,
      scheduleType: data.scheduleType.present
          ? data.scheduleType.value
          : this.scheduleType,
      intervalDays: data.intervalDays.present
          ? data.intervalDays.value
          : this.intervalDays,
      reminderTime: data.reminderTime.present
          ? data.reminderTime.value
          : this.reminderTime,
      trackInjectionSite: data.trackInjectionSite.present
          ? data.trackInjectionSite.value
          : this.trackInjectionSite,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
      nextDueAt: data.nextDueAt.present ? data.nextDueAt.value : this.nextDueAt,
      remainingAmount: data.remainingAmount.present
          ? data.remainingAmount.value
          : this.remainingAmount,
      refillThreshold: data.refillThreshold.present
          ? data.refillThreshold.value
          : this.refillThreshold,
      notes: data.notes.present ? data.notes.value : this.notes,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Medication(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('category: $category, ')
          ..write('dosage: $dosage, ')
          ..write('scheduleType: $scheduleType, ')
          ..write('intervalDays: $intervalDays, ')
          ..write('reminderTime: $reminderTime, ')
          ..write('trackInjectionSite: $trackInjectionSite, ')
          ..write('isActive: $isActive, ')
          ..write('nextDueAt: $nextDueAt, ')
          ..write('remainingAmount: $remainingAmount, ')
          ..write('refillThreshold: $refillThreshold, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    category,
    dosage,
    scheduleType,
    intervalDays,
    reminderTime,
    trackInjectionSite,
    isActive,
    nextDueAt,
    remainingAmount,
    refillThreshold,
    notes,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Medication &&
          other.id == this.id &&
          other.name == this.name &&
          other.category == this.category &&
          other.dosage == this.dosage &&
          other.scheduleType == this.scheduleType &&
          other.intervalDays == this.intervalDays &&
          other.reminderTime == this.reminderTime &&
          other.trackInjectionSite == this.trackInjectionSite &&
          other.isActive == this.isActive &&
          other.nextDueAt == this.nextDueAt &&
          other.remainingAmount == this.remainingAmount &&
          other.refillThreshold == this.refillThreshold &&
          other.notes == this.notes);
}

class MedicationsCompanion extends UpdateCompanion<Medication> {
  final Value<int> id;
  final Value<String> name;
  final Value<String> category;
  final Value<String> dosage;
  final Value<String> scheduleType;
  final Value<int> intervalDays;
  final Value<String> reminderTime;
  final Value<bool> trackInjectionSite;
  final Value<bool> isActive;
  final Value<DateTime?> nextDueAt;
  final Value<int?> remainingAmount;
  final Value<int?> refillThreshold;
  final Value<String> notes;
  const MedicationsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.category = const Value.absent(),
    this.dosage = const Value.absent(),
    this.scheduleType = const Value.absent(),
    this.intervalDays = const Value.absent(),
    this.reminderTime = const Value.absent(),
    this.trackInjectionSite = const Value.absent(),
    this.isActive = const Value.absent(),
    this.nextDueAt = const Value.absent(),
    this.remainingAmount = const Value.absent(),
    this.refillThreshold = const Value.absent(),
    this.notes = const Value.absent(),
  });
  MedicationsCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required String category,
    required String dosage,
    required String scheduleType,
    this.intervalDays = const Value.absent(),
    this.reminderTime = const Value.absent(),
    this.trackInjectionSite = const Value.absent(),
    this.isActive = const Value.absent(),
    this.nextDueAt = const Value.absent(),
    this.remainingAmount = const Value.absent(),
    this.refillThreshold = const Value.absent(),
    this.notes = const Value.absent(),
  }) : name = Value(name),
       category = Value(category),
       dosage = Value(dosage),
       scheduleType = Value(scheduleType);
  static Insertable<Medication> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? category,
    Expression<String>? dosage,
    Expression<String>? scheduleType,
    Expression<int>? intervalDays,
    Expression<String>? reminderTime,
    Expression<bool>? trackInjectionSite,
    Expression<bool>? isActive,
    Expression<DateTime>? nextDueAt,
    Expression<int>? remainingAmount,
    Expression<int>? refillThreshold,
    Expression<String>? notes,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (category != null) 'category': category,
      if (dosage != null) 'dosage': dosage,
      if (scheduleType != null) 'schedule_type': scheduleType,
      if (intervalDays != null) 'interval_days': intervalDays,
      if (reminderTime != null) 'reminder_time': reminderTime,
      if (trackInjectionSite != null)
        'track_injection_site': trackInjectionSite,
      if (isActive != null) 'is_active': isActive,
      if (nextDueAt != null) 'next_due_at': nextDueAt,
      if (remainingAmount != null) 'remaining_amount': remainingAmount,
      if (refillThreshold != null) 'refill_threshold': refillThreshold,
      if (notes != null) 'notes': notes,
    });
  }

  MedicationsCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<String>? category,
    Value<String>? dosage,
    Value<String>? scheduleType,
    Value<int>? intervalDays,
    Value<String>? reminderTime,
    Value<bool>? trackInjectionSite,
    Value<bool>? isActive,
    Value<DateTime?>? nextDueAt,
    Value<int?>? remainingAmount,
    Value<int?>? refillThreshold,
    Value<String>? notes,
  }) {
    return MedicationsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      category: category ?? this.category,
      dosage: dosage ?? this.dosage,
      scheduleType: scheduleType ?? this.scheduleType,
      intervalDays: intervalDays ?? this.intervalDays,
      reminderTime: reminderTime ?? this.reminderTime,
      trackInjectionSite: trackInjectionSite ?? this.trackInjectionSite,
      isActive: isActive ?? this.isActive,
      nextDueAt: nextDueAt ?? this.nextDueAt,
      remainingAmount: remainingAmount ?? this.remainingAmount,
      refillThreshold: refillThreshold ?? this.refillThreshold,
      notes: notes ?? this.notes,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (dosage.present) {
      map['dosage'] = Variable<String>(dosage.value);
    }
    if (scheduleType.present) {
      map['schedule_type'] = Variable<String>(scheduleType.value);
    }
    if (intervalDays.present) {
      map['interval_days'] = Variable<int>(intervalDays.value);
    }
    if (reminderTime.present) {
      map['reminder_time'] = Variable<String>(reminderTime.value);
    }
    if (trackInjectionSite.present) {
      map['track_injection_site'] = Variable<bool>(trackInjectionSite.value);
    }
    if (isActive.present) {
      map['is_active'] = Variable<bool>(isActive.value);
    }
    if (nextDueAt.present) {
      map['next_due_at'] = Variable<DateTime>(nextDueAt.value);
    }
    if (remainingAmount.present) {
      map['remaining_amount'] = Variable<int>(remainingAmount.value);
    }
    if (refillThreshold.present) {
      map['refill_threshold'] = Variable<int>(refillThreshold.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MedicationsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('category: $category, ')
          ..write('dosage: $dosage, ')
          ..write('scheduleType: $scheduleType, ')
          ..write('intervalDays: $intervalDays, ')
          ..write('reminderTime: $reminderTime, ')
          ..write('trackInjectionSite: $trackInjectionSite, ')
          ..write('isActive: $isActive, ')
          ..write('nextDueAt: $nextDueAt, ')
          ..write('remainingAmount: $remainingAmount, ')
          ..write('refillThreshold: $refillThreshold, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }
}

class $MedicationLogsTable extends MedicationLogs
    with TableInfo<$MedicationLogsTable, MedicationLog> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MedicationLogsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _medicationIdMeta = const VerificationMeta(
    'medicationId',
  );
  @override
  late final GeneratedColumn<int> medicationId = GeneratedColumn<int>(
    'medication_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES medications (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _loggedAtMeta = const VerificationMeta(
    'loggedAt',
  );
  @override
  late final GeneratedColumn<DateTime> loggedAt = GeneratedColumn<DateTime>(
    'logged_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _injectionSiteMeta = const VerificationMeta(
    'injectionSite',
  );
  @override
  late final GeneratedColumn<String> injectionSite = GeneratedColumn<String>(
    'injection_site',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    medicationId,
    loggedAt,
    status,
    injectionSite,
    notes,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'medication_logs';
  @override
  VerificationContext validateIntegrity(
    Insertable<MedicationLog> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('medication_id')) {
      context.handle(
        _medicationIdMeta,
        medicationId.isAcceptableOrUnknown(
          data['medication_id']!,
          _medicationIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_medicationIdMeta);
    }
    if (data.containsKey('logged_at')) {
      context.handle(
        _loggedAtMeta,
        loggedAt.isAcceptableOrUnknown(data['logged_at']!, _loggedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_loggedAtMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('injection_site')) {
      context.handle(
        _injectionSiteMeta,
        injectionSite.isAcceptableOrUnknown(
          data['injection_site']!,
          _injectionSiteMeta,
        ),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MedicationLog map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MedicationLog(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      medicationId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}medication_id'],
      )!,
      loggedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}logged_at'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      injectionSite: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}injection_site'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      )!,
    );
  }

  @override
  $MedicationLogsTable createAlias(String alias) {
    return $MedicationLogsTable(attachedDatabase, alias);
  }
}

class MedicationLog extends DataClass implements Insertable<MedicationLog> {
  final int id;
  final int medicationId;
  final DateTime loggedAt;
  final String status;
  final String? injectionSite;
  final String notes;
  const MedicationLog({
    required this.id,
    required this.medicationId,
    required this.loggedAt,
    required this.status,
    this.injectionSite,
    required this.notes,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['medication_id'] = Variable<int>(medicationId);
    map['logged_at'] = Variable<DateTime>(loggedAt);
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || injectionSite != null) {
      map['injection_site'] = Variable<String>(injectionSite);
    }
    map['notes'] = Variable<String>(notes);
    return map;
  }

  MedicationLogsCompanion toCompanion(bool nullToAbsent) {
    return MedicationLogsCompanion(
      id: Value(id),
      medicationId: Value(medicationId),
      loggedAt: Value(loggedAt),
      status: Value(status),
      injectionSite: injectionSite == null && nullToAbsent
          ? const Value.absent()
          : Value(injectionSite),
      notes: Value(notes),
    );
  }

  factory MedicationLog.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MedicationLog(
      id: serializer.fromJson<int>(json['id']),
      medicationId: serializer.fromJson<int>(json['medicationId']),
      loggedAt: serializer.fromJson<DateTime>(json['loggedAt']),
      status: serializer.fromJson<String>(json['status']),
      injectionSite: serializer.fromJson<String?>(json['injectionSite']),
      notes: serializer.fromJson<String>(json['notes']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'medicationId': serializer.toJson<int>(medicationId),
      'loggedAt': serializer.toJson<DateTime>(loggedAt),
      'status': serializer.toJson<String>(status),
      'injectionSite': serializer.toJson<String?>(injectionSite),
      'notes': serializer.toJson<String>(notes),
    };
  }

  MedicationLog copyWith({
    int? id,
    int? medicationId,
    DateTime? loggedAt,
    String? status,
    Value<String?> injectionSite = const Value.absent(),
    String? notes,
  }) => MedicationLog(
    id: id ?? this.id,
    medicationId: medicationId ?? this.medicationId,
    loggedAt: loggedAt ?? this.loggedAt,
    status: status ?? this.status,
    injectionSite: injectionSite.present
        ? injectionSite.value
        : this.injectionSite,
    notes: notes ?? this.notes,
  );
  MedicationLog copyWithCompanion(MedicationLogsCompanion data) {
    return MedicationLog(
      id: data.id.present ? data.id.value : this.id,
      medicationId: data.medicationId.present
          ? data.medicationId.value
          : this.medicationId,
      loggedAt: data.loggedAt.present ? data.loggedAt.value : this.loggedAt,
      status: data.status.present ? data.status.value : this.status,
      injectionSite: data.injectionSite.present
          ? data.injectionSite.value
          : this.injectionSite,
      notes: data.notes.present ? data.notes.value : this.notes,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MedicationLog(')
          ..write('id: $id, ')
          ..write('medicationId: $medicationId, ')
          ..write('loggedAt: $loggedAt, ')
          ..write('status: $status, ')
          ..write('injectionSite: $injectionSite, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, medicationId, loggedAt, status, injectionSite, notes);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MedicationLog &&
          other.id == this.id &&
          other.medicationId == this.medicationId &&
          other.loggedAt == this.loggedAt &&
          other.status == this.status &&
          other.injectionSite == this.injectionSite &&
          other.notes == this.notes);
}

class MedicationLogsCompanion extends UpdateCompanion<MedicationLog> {
  final Value<int> id;
  final Value<int> medicationId;
  final Value<DateTime> loggedAt;
  final Value<String> status;
  final Value<String?> injectionSite;
  final Value<String> notes;
  const MedicationLogsCompanion({
    this.id = const Value.absent(),
    this.medicationId = const Value.absent(),
    this.loggedAt = const Value.absent(),
    this.status = const Value.absent(),
    this.injectionSite = const Value.absent(),
    this.notes = const Value.absent(),
  });
  MedicationLogsCompanion.insert({
    this.id = const Value.absent(),
    required int medicationId,
    required DateTime loggedAt,
    required String status,
    this.injectionSite = const Value.absent(),
    this.notes = const Value.absent(),
  }) : medicationId = Value(medicationId),
       loggedAt = Value(loggedAt),
       status = Value(status);
  static Insertable<MedicationLog> custom({
    Expression<int>? id,
    Expression<int>? medicationId,
    Expression<DateTime>? loggedAt,
    Expression<String>? status,
    Expression<String>? injectionSite,
    Expression<String>? notes,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (medicationId != null) 'medication_id': medicationId,
      if (loggedAt != null) 'logged_at': loggedAt,
      if (status != null) 'status': status,
      if (injectionSite != null) 'injection_site': injectionSite,
      if (notes != null) 'notes': notes,
    });
  }

  MedicationLogsCompanion copyWith({
    Value<int>? id,
    Value<int>? medicationId,
    Value<DateTime>? loggedAt,
    Value<String>? status,
    Value<String?>? injectionSite,
    Value<String>? notes,
  }) {
    return MedicationLogsCompanion(
      id: id ?? this.id,
      medicationId: medicationId ?? this.medicationId,
      loggedAt: loggedAt ?? this.loggedAt,
      status: status ?? this.status,
      injectionSite: injectionSite ?? this.injectionSite,
      notes: notes ?? this.notes,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (medicationId.present) {
      map['medication_id'] = Variable<int>(medicationId.value);
    }
    if (loggedAt.present) {
      map['logged_at'] = Variable<DateTime>(loggedAt.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (injectionSite.present) {
      map['injection_site'] = Variable<String>(injectionSite.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MedicationLogsCompanion(')
          ..write('id: $id, ')
          ..write('medicationId: $medicationId, ')
          ..write('loggedAt: $loggedAt, ')
          ..write('status: $status, ')
          ..write('injectionSite: $injectionSite, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }
}

class $SymptomCheckInsTable extends SymptomCheckIns
    with TableInfo<$SymptomCheckInsTable, SymptomCheckIn> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SymptomCheckInsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _dateMeta = const VerificationMeta('date');
  @override
  late final GeneratedColumn<DateTime> date = GeneratedColumn<DateTime>(
    'date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fatigueMeta = const VerificationMeta(
    'fatigue',
  );
  @override
  late final GeneratedColumn<int> fatigue = GeneratedColumn<int>(
    'fatigue',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _brainFogMeta = const VerificationMeta(
    'brainFog',
  );
  @override
  late final GeneratedColumn<int> brainFog = GeneratedColumn<int>(
    'brain_fog',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _spasticityPainMeta = const VerificationMeta(
    'spasticityPain',
  );
  @override
  late final GeneratedColumn<int> spasticityPain = GeneratedColumn<int>(
    'spasticity_pain',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _mobilityMeta = const VerificationMeta(
    'mobility',
  );
  @override
  late final GeneratedColumn<int> mobility = GeneratedColumn<int>(
    'mobility',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _moodMeta = const VerificationMeta('mood');
  @override
  late final GeneratedColumn<int> mood = GeneratedColumn<int>(
    'mood',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(3),
  );
  static const VerificationMeta _triggersJsonMeta = const VerificationMeta(
    'triggersJson',
  );
  @override
  late final GeneratedColumn<String> triggersJson = GeneratedColumn<String>(
    'triggers_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    date,
    fatigue,
    brainFog,
    spasticityPain,
    mobility,
    mood,
    triggersJson,
    notes,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'symptom_check_ins';
  @override
  VerificationContext validateIntegrity(
    Insertable<SymptomCheckIn> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('date')) {
      context.handle(
        _dateMeta,
        date.isAcceptableOrUnknown(data['date']!, _dateMeta),
      );
    } else if (isInserting) {
      context.missing(_dateMeta);
    }
    if (data.containsKey('fatigue')) {
      context.handle(
        _fatigueMeta,
        fatigue.isAcceptableOrUnknown(data['fatigue']!, _fatigueMeta),
      );
    }
    if (data.containsKey('brain_fog')) {
      context.handle(
        _brainFogMeta,
        brainFog.isAcceptableOrUnknown(data['brain_fog']!, _brainFogMeta),
      );
    }
    if (data.containsKey('spasticity_pain')) {
      context.handle(
        _spasticityPainMeta,
        spasticityPain.isAcceptableOrUnknown(
          data['spasticity_pain']!,
          _spasticityPainMeta,
        ),
      );
    }
    if (data.containsKey('mobility')) {
      context.handle(
        _mobilityMeta,
        mobility.isAcceptableOrUnknown(data['mobility']!, _mobilityMeta),
      );
    }
    if (data.containsKey('mood')) {
      context.handle(
        _moodMeta,
        mood.isAcceptableOrUnknown(data['mood']!, _moodMeta),
      );
    }
    if (data.containsKey('triggers_json')) {
      context.handle(
        _triggersJsonMeta,
        triggersJson.isAcceptableOrUnknown(
          data['triggers_json']!,
          _triggersJsonMeta,
        ),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SymptomCheckIn map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SymptomCheckIn(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      date: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}date'],
      )!,
      fatigue: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}fatigue'],
      )!,
      brainFog: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}brain_fog'],
      )!,
      spasticityPain: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}spasticity_pain'],
      )!,
      mobility: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}mobility'],
      )!,
      mood: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}mood'],
      )!,
      triggersJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}triggers_json'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      )!,
    );
  }

  @override
  $SymptomCheckInsTable createAlias(String alias) {
    return $SymptomCheckInsTable(attachedDatabase, alias);
  }
}

class SymptomCheckIn extends DataClass implements Insertable<SymptomCheckIn> {
  final int id;
  final DateTime date;
  final int fatigue;
  final int brainFog;
  final int spasticityPain;
  final int mobility;
  final int mood;
  final String triggersJson;
  final String notes;
  const SymptomCheckIn({
    required this.id,
    required this.date,
    required this.fatigue,
    required this.brainFog,
    required this.spasticityPain,
    required this.mobility,
    required this.mood,
    required this.triggersJson,
    required this.notes,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['date'] = Variable<DateTime>(date);
    map['fatigue'] = Variable<int>(fatigue);
    map['brain_fog'] = Variable<int>(brainFog);
    map['spasticity_pain'] = Variable<int>(spasticityPain);
    map['mobility'] = Variable<int>(mobility);
    map['mood'] = Variable<int>(mood);
    map['triggers_json'] = Variable<String>(triggersJson);
    map['notes'] = Variable<String>(notes);
    return map;
  }

  SymptomCheckInsCompanion toCompanion(bool nullToAbsent) {
    return SymptomCheckInsCompanion(
      id: Value(id),
      date: Value(date),
      fatigue: Value(fatigue),
      brainFog: Value(brainFog),
      spasticityPain: Value(spasticityPain),
      mobility: Value(mobility),
      mood: Value(mood),
      triggersJson: Value(triggersJson),
      notes: Value(notes),
    );
  }

  factory SymptomCheckIn.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SymptomCheckIn(
      id: serializer.fromJson<int>(json['id']),
      date: serializer.fromJson<DateTime>(json['date']),
      fatigue: serializer.fromJson<int>(json['fatigue']),
      brainFog: serializer.fromJson<int>(json['brainFog']),
      spasticityPain: serializer.fromJson<int>(json['spasticityPain']),
      mobility: serializer.fromJson<int>(json['mobility']),
      mood: serializer.fromJson<int>(json['mood']),
      triggersJson: serializer.fromJson<String>(json['triggersJson']),
      notes: serializer.fromJson<String>(json['notes']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'date': serializer.toJson<DateTime>(date),
      'fatigue': serializer.toJson<int>(fatigue),
      'brainFog': serializer.toJson<int>(brainFog),
      'spasticityPain': serializer.toJson<int>(spasticityPain),
      'mobility': serializer.toJson<int>(mobility),
      'mood': serializer.toJson<int>(mood),
      'triggersJson': serializer.toJson<String>(triggersJson),
      'notes': serializer.toJson<String>(notes),
    };
  }

  SymptomCheckIn copyWith({
    int? id,
    DateTime? date,
    int? fatigue,
    int? brainFog,
    int? spasticityPain,
    int? mobility,
    int? mood,
    String? triggersJson,
    String? notes,
  }) => SymptomCheckIn(
    id: id ?? this.id,
    date: date ?? this.date,
    fatigue: fatigue ?? this.fatigue,
    brainFog: brainFog ?? this.brainFog,
    spasticityPain: spasticityPain ?? this.spasticityPain,
    mobility: mobility ?? this.mobility,
    mood: mood ?? this.mood,
    triggersJson: triggersJson ?? this.triggersJson,
    notes: notes ?? this.notes,
  );
  SymptomCheckIn copyWithCompanion(SymptomCheckInsCompanion data) {
    return SymptomCheckIn(
      id: data.id.present ? data.id.value : this.id,
      date: data.date.present ? data.date.value : this.date,
      fatigue: data.fatigue.present ? data.fatigue.value : this.fatigue,
      brainFog: data.brainFog.present ? data.brainFog.value : this.brainFog,
      spasticityPain: data.spasticityPain.present
          ? data.spasticityPain.value
          : this.spasticityPain,
      mobility: data.mobility.present ? data.mobility.value : this.mobility,
      mood: data.mood.present ? data.mood.value : this.mood,
      triggersJson: data.triggersJson.present
          ? data.triggersJson.value
          : this.triggersJson,
      notes: data.notes.present ? data.notes.value : this.notes,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SymptomCheckIn(')
          ..write('id: $id, ')
          ..write('date: $date, ')
          ..write('fatigue: $fatigue, ')
          ..write('brainFog: $brainFog, ')
          ..write('spasticityPain: $spasticityPain, ')
          ..write('mobility: $mobility, ')
          ..write('mood: $mood, ')
          ..write('triggersJson: $triggersJson, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    date,
    fatigue,
    brainFog,
    spasticityPain,
    mobility,
    mood,
    triggersJson,
    notes,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SymptomCheckIn &&
          other.id == this.id &&
          other.date == this.date &&
          other.fatigue == this.fatigue &&
          other.brainFog == this.brainFog &&
          other.spasticityPain == this.spasticityPain &&
          other.mobility == this.mobility &&
          other.mood == this.mood &&
          other.triggersJson == this.triggersJson &&
          other.notes == this.notes);
}

class SymptomCheckInsCompanion extends UpdateCompanion<SymptomCheckIn> {
  final Value<int> id;
  final Value<DateTime> date;
  final Value<int> fatigue;
  final Value<int> brainFog;
  final Value<int> spasticityPain;
  final Value<int> mobility;
  final Value<int> mood;
  final Value<String> triggersJson;
  final Value<String> notes;
  const SymptomCheckInsCompanion({
    this.id = const Value.absent(),
    this.date = const Value.absent(),
    this.fatigue = const Value.absent(),
    this.brainFog = const Value.absent(),
    this.spasticityPain = const Value.absent(),
    this.mobility = const Value.absent(),
    this.mood = const Value.absent(),
    this.triggersJson = const Value.absent(),
    this.notes = const Value.absent(),
  });
  SymptomCheckInsCompanion.insert({
    this.id = const Value.absent(),
    required DateTime date,
    this.fatigue = const Value.absent(),
    this.brainFog = const Value.absent(),
    this.spasticityPain = const Value.absent(),
    this.mobility = const Value.absent(),
    this.mood = const Value.absent(),
    this.triggersJson = const Value.absent(),
    this.notes = const Value.absent(),
  }) : date = Value(date);
  static Insertable<SymptomCheckIn> custom({
    Expression<int>? id,
    Expression<DateTime>? date,
    Expression<int>? fatigue,
    Expression<int>? brainFog,
    Expression<int>? spasticityPain,
    Expression<int>? mobility,
    Expression<int>? mood,
    Expression<String>? triggersJson,
    Expression<String>? notes,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (date != null) 'date': date,
      if (fatigue != null) 'fatigue': fatigue,
      if (brainFog != null) 'brain_fog': brainFog,
      if (spasticityPain != null) 'spasticity_pain': spasticityPain,
      if (mobility != null) 'mobility': mobility,
      if (mood != null) 'mood': mood,
      if (triggersJson != null) 'triggers_json': triggersJson,
      if (notes != null) 'notes': notes,
    });
  }

  SymptomCheckInsCompanion copyWith({
    Value<int>? id,
    Value<DateTime>? date,
    Value<int>? fatigue,
    Value<int>? brainFog,
    Value<int>? spasticityPain,
    Value<int>? mobility,
    Value<int>? mood,
    Value<String>? triggersJson,
    Value<String>? notes,
  }) {
    return SymptomCheckInsCompanion(
      id: id ?? this.id,
      date: date ?? this.date,
      fatigue: fatigue ?? this.fatigue,
      brainFog: brainFog ?? this.brainFog,
      spasticityPain: spasticityPain ?? this.spasticityPain,
      mobility: mobility ?? this.mobility,
      mood: mood ?? this.mood,
      triggersJson: triggersJson ?? this.triggersJson,
      notes: notes ?? this.notes,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (date.present) {
      map['date'] = Variable<DateTime>(date.value);
    }
    if (fatigue.present) {
      map['fatigue'] = Variable<int>(fatigue.value);
    }
    if (brainFog.present) {
      map['brain_fog'] = Variable<int>(brainFog.value);
    }
    if (spasticityPain.present) {
      map['spasticity_pain'] = Variable<int>(spasticityPain.value);
    }
    if (mobility.present) {
      map['mobility'] = Variable<int>(mobility.value);
    }
    if (mood.present) {
      map['mood'] = Variable<int>(mood.value);
    }
    if (triggersJson.present) {
      map['triggers_json'] = Variable<String>(triggersJson.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SymptomCheckInsCompanion(')
          ..write('id: $id, ')
          ..write('date: $date, ')
          ..write('fatigue: $fatigue, ')
          ..write('brainFog: $brainFog, ')
          ..write('spasticityPain: $spasticityPain, ')
          ..write('mobility: $mobility, ')
          ..write('mood: $mood, ')
          ..write('triggersJson: $triggersJson, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }
}

class $FlareLogsTable extends FlareLogs
    with TableInfo<$FlareLogsTable, FlareLog> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FlareLogsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _startDateMeta = const VerificationMeta(
    'startDate',
  );
  @override
  late final GeneratedColumn<DateTime> startDate = GeneratedColumn<DateTime>(
    'start_date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endDateMeta = const VerificationMeta(
    'endDate',
  );
  @override
  late final GeneratedColumn<DateTime> endDate = GeneratedColumn<DateTime>(
    'end_date',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _symptomsMeta = const VerificationMeta(
    'symptoms',
  );
  @override
  late final GeneratedColumn<String> symptoms = GeneratedColumn<String>(
    'symptoms',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _severityMeta = const VerificationMeta(
    'severity',
  );
  @override
  late final GeneratedColumn<int> severity = GeneratedColumn<int>(
    'severity',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(3),
  );
  static const VerificationMeta _treatmentNotesMeta = const VerificationMeta(
    'treatmentNotes',
  );
  @override
  late final GeneratedColumn<String> treatmentNotes = GeneratedColumn<String>(
    'treatment_notes',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    startDate,
    endDate,
    symptoms,
    severity,
    treatmentNotes,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'flare_logs';
  @override
  VerificationContext validateIntegrity(
    Insertable<FlareLog> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('start_date')) {
      context.handle(
        _startDateMeta,
        startDate.isAcceptableOrUnknown(data['start_date']!, _startDateMeta),
      );
    } else if (isInserting) {
      context.missing(_startDateMeta);
    }
    if (data.containsKey('end_date')) {
      context.handle(
        _endDateMeta,
        endDate.isAcceptableOrUnknown(data['end_date']!, _endDateMeta),
      );
    }
    if (data.containsKey('symptoms')) {
      context.handle(
        _symptomsMeta,
        symptoms.isAcceptableOrUnknown(data['symptoms']!, _symptomsMeta),
      );
    } else if (isInserting) {
      context.missing(_symptomsMeta);
    }
    if (data.containsKey('severity')) {
      context.handle(
        _severityMeta,
        severity.isAcceptableOrUnknown(data['severity']!, _severityMeta),
      );
    }
    if (data.containsKey('treatment_notes')) {
      context.handle(
        _treatmentNotesMeta,
        treatmentNotes.isAcceptableOrUnknown(
          data['treatment_notes']!,
          _treatmentNotesMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FlareLog map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FlareLog(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      startDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}start_date'],
      )!,
      endDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}end_date'],
      ),
      symptoms: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}symptoms'],
      )!,
      severity: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}severity'],
      )!,
      treatmentNotes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}treatment_notes'],
      )!,
    );
  }

  @override
  $FlareLogsTable createAlias(String alias) {
    return $FlareLogsTable(attachedDatabase, alias);
  }
}

class FlareLog extends DataClass implements Insertable<FlareLog> {
  final int id;
  final DateTime startDate;
  final DateTime? endDate;
  final String symptoms;
  final int severity;
  final String treatmentNotes;
  const FlareLog({
    required this.id,
    required this.startDate,
    this.endDate,
    required this.symptoms,
    required this.severity,
    required this.treatmentNotes,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['start_date'] = Variable<DateTime>(startDate);
    if (!nullToAbsent || endDate != null) {
      map['end_date'] = Variable<DateTime>(endDate);
    }
    map['symptoms'] = Variable<String>(symptoms);
    map['severity'] = Variable<int>(severity);
    map['treatment_notes'] = Variable<String>(treatmentNotes);
    return map;
  }

  FlareLogsCompanion toCompanion(bool nullToAbsent) {
    return FlareLogsCompanion(
      id: Value(id),
      startDate: Value(startDate),
      endDate: endDate == null && nullToAbsent
          ? const Value.absent()
          : Value(endDate),
      symptoms: Value(symptoms),
      severity: Value(severity),
      treatmentNotes: Value(treatmentNotes),
    );
  }

  factory FlareLog.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FlareLog(
      id: serializer.fromJson<int>(json['id']),
      startDate: serializer.fromJson<DateTime>(json['startDate']),
      endDate: serializer.fromJson<DateTime?>(json['endDate']),
      symptoms: serializer.fromJson<String>(json['symptoms']),
      severity: serializer.fromJson<int>(json['severity']),
      treatmentNotes: serializer.fromJson<String>(json['treatmentNotes']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'startDate': serializer.toJson<DateTime>(startDate),
      'endDate': serializer.toJson<DateTime?>(endDate),
      'symptoms': serializer.toJson<String>(symptoms),
      'severity': serializer.toJson<int>(severity),
      'treatmentNotes': serializer.toJson<String>(treatmentNotes),
    };
  }

  FlareLog copyWith({
    int? id,
    DateTime? startDate,
    Value<DateTime?> endDate = const Value.absent(),
    String? symptoms,
    int? severity,
    String? treatmentNotes,
  }) => FlareLog(
    id: id ?? this.id,
    startDate: startDate ?? this.startDate,
    endDate: endDate.present ? endDate.value : this.endDate,
    symptoms: symptoms ?? this.symptoms,
    severity: severity ?? this.severity,
    treatmentNotes: treatmentNotes ?? this.treatmentNotes,
  );
  FlareLog copyWithCompanion(FlareLogsCompanion data) {
    return FlareLog(
      id: data.id.present ? data.id.value : this.id,
      startDate: data.startDate.present ? data.startDate.value : this.startDate,
      endDate: data.endDate.present ? data.endDate.value : this.endDate,
      symptoms: data.symptoms.present ? data.symptoms.value : this.symptoms,
      severity: data.severity.present ? data.severity.value : this.severity,
      treatmentNotes: data.treatmentNotes.present
          ? data.treatmentNotes.value
          : this.treatmentNotes,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FlareLog(')
          ..write('id: $id, ')
          ..write('startDate: $startDate, ')
          ..write('endDate: $endDate, ')
          ..write('symptoms: $symptoms, ')
          ..write('severity: $severity, ')
          ..write('treatmentNotes: $treatmentNotes')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, startDate, endDate, symptoms, severity, treatmentNotes);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FlareLog &&
          other.id == this.id &&
          other.startDate == this.startDate &&
          other.endDate == this.endDate &&
          other.symptoms == this.symptoms &&
          other.severity == this.severity &&
          other.treatmentNotes == this.treatmentNotes);
}

class FlareLogsCompanion extends UpdateCompanion<FlareLog> {
  final Value<int> id;
  final Value<DateTime> startDate;
  final Value<DateTime?> endDate;
  final Value<String> symptoms;
  final Value<int> severity;
  final Value<String> treatmentNotes;
  const FlareLogsCompanion({
    this.id = const Value.absent(),
    this.startDate = const Value.absent(),
    this.endDate = const Value.absent(),
    this.symptoms = const Value.absent(),
    this.severity = const Value.absent(),
    this.treatmentNotes = const Value.absent(),
  });
  FlareLogsCompanion.insert({
    this.id = const Value.absent(),
    required DateTime startDate,
    this.endDate = const Value.absent(),
    required String symptoms,
    this.severity = const Value.absent(),
    this.treatmentNotes = const Value.absent(),
  }) : startDate = Value(startDate),
       symptoms = Value(symptoms);
  static Insertable<FlareLog> custom({
    Expression<int>? id,
    Expression<DateTime>? startDate,
    Expression<DateTime>? endDate,
    Expression<String>? symptoms,
    Expression<int>? severity,
    Expression<String>? treatmentNotes,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (startDate != null) 'start_date': startDate,
      if (endDate != null) 'end_date': endDate,
      if (symptoms != null) 'symptoms': symptoms,
      if (severity != null) 'severity': severity,
      if (treatmentNotes != null) 'treatment_notes': treatmentNotes,
    });
  }

  FlareLogsCompanion copyWith({
    Value<int>? id,
    Value<DateTime>? startDate,
    Value<DateTime?>? endDate,
    Value<String>? symptoms,
    Value<int>? severity,
    Value<String>? treatmentNotes,
  }) {
    return FlareLogsCompanion(
      id: id ?? this.id,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      symptoms: symptoms ?? this.symptoms,
      severity: severity ?? this.severity,
      treatmentNotes: treatmentNotes ?? this.treatmentNotes,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (startDate.present) {
      map['start_date'] = Variable<DateTime>(startDate.value);
    }
    if (endDate.present) {
      map['end_date'] = Variable<DateTime>(endDate.value);
    }
    if (symptoms.present) {
      map['symptoms'] = Variable<String>(symptoms.value);
    }
    if (severity.present) {
      map['severity'] = Variable<int>(severity.value);
    }
    if (treatmentNotes.present) {
      map['treatment_notes'] = Variable<String>(treatmentNotes.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FlareLogsCompanion(')
          ..write('id: $id, ')
          ..write('startDate: $startDate, ')
          ..write('endDate: $endDate, ')
          ..write('symptoms: $symptoms, ')
          ..write('severity: $severity, ')
          ..write('treatmentNotes: $treatmentNotes')
          ..write(')'))
        .toString();
  }
}

class $PacingLogsTable extends PacingLogs
    with TableInfo<$PacingLogsTable, PacingLog> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PacingLogsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _dateMeta = const VerificationMeta('date');
  @override
  late final GeneratedColumn<DateTime> date = GeneratedColumn<DateTime>(
    'date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _spoonsUsedMeta = const VerificationMeta(
    'spoonsUsed',
  );
  @override
  late final GeneratedColumn<int> spoonsUsed = GeneratedColumn<int>(
    'spoons_used',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _hydrationMlMeta = const VerificationMeta(
    'hydrationMl',
  );
  @override
  late final GeneratedColumn<int> hydrationMl = GeneratedColumn<int>(
    'hydration_ml',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  @override
  List<GeneratedColumn> get $columns => [id, date, spoonsUsed, hydrationMl];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'pacing_logs';
  @override
  VerificationContext validateIntegrity(
    Insertable<PacingLog> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('date')) {
      context.handle(
        _dateMeta,
        date.isAcceptableOrUnknown(data['date']!, _dateMeta),
      );
    } else if (isInserting) {
      context.missing(_dateMeta);
    }
    if (data.containsKey('spoons_used')) {
      context.handle(
        _spoonsUsedMeta,
        spoonsUsed.isAcceptableOrUnknown(data['spoons_used']!, _spoonsUsedMeta),
      );
    }
    if (data.containsKey('hydration_ml')) {
      context.handle(
        _hydrationMlMeta,
        hydrationMl.isAcceptableOrUnknown(
          data['hydration_ml']!,
          _hydrationMlMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PacingLog map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PacingLog(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      date: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}date'],
      )!,
      spoonsUsed: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}spoons_used'],
      )!,
      hydrationMl: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}hydration_ml'],
      )!,
    );
  }

  @override
  $PacingLogsTable createAlias(String alias) {
    return $PacingLogsTable(attachedDatabase, alias);
  }
}

class PacingLog extends DataClass implements Insertable<PacingLog> {
  final int id;
  final DateTime date;
  final int spoonsUsed;
  final int hydrationMl;
  const PacingLog({
    required this.id,
    required this.date,
    required this.spoonsUsed,
    required this.hydrationMl,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['date'] = Variable<DateTime>(date);
    map['spoons_used'] = Variable<int>(spoonsUsed);
    map['hydration_ml'] = Variable<int>(hydrationMl);
    return map;
  }

  PacingLogsCompanion toCompanion(bool nullToAbsent) {
    return PacingLogsCompanion(
      id: Value(id),
      date: Value(date),
      spoonsUsed: Value(spoonsUsed),
      hydrationMl: Value(hydrationMl),
    );
  }

  factory PacingLog.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PacingLog(
      id: serializer.fromJson<int>(json['id']),
      date: serializer.fromJson<DateTime>(json['date']),
      spoonsUsed: serializer.fromJson<int>(json['spoonsUsed']),
      hydrationMl: serializer.fromJson<int>(json['hydrationMl']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'date': serializer.toJson<DateTime>(date),
      'spoonsUsed': serializer.toJson<int>(spoonsUsed),
      'hydrationMl': serializer.toJson<int>(hydrationMl),
    };
  }

  PacingLog copyWith({
    int? id,
    DateTime? date,
    int? spoonsUsed,
    int? hydrationMl,
  }) => PacingLog(
    id: id ?? this.id,
    date: date ?? this.date,
    spoonsUsed: spoonsUsed ?? this.spoonsUsed,
    hydrationMl: hydrationMl ?? this.hydrationMl,
  );
  PacingLog copyWithCompanion(PacingLogsCompanion data) {
    return PacingLog(
      id: data.id.present ? data.id.value : this.id,
      date: data.date.present ? data.date.value : this.date,
      spoonsUsed: data.spoonsUsed.present
          ? data.spoonsUsed.value
          : this.spoonsUsed,
      hydrationMl: data.hydrationMl.present
          ? data.hydrationMl.value
          : this.hydrationMl,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PacingLog(')
          ..write('id: $id, ')
          ..write('date: $date, ')
          ..write('spoonsUsed: $spoonsUsed, ')
          ..write('hydrationMl: $hydrationMl')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, date, spoonsUsed, hydrationMl);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PacingLog &&
          other.id == this.id &&
          other.date == this.date &&
          other.spoonsUsed == this.spoonsUsed &&
          other.hydrationMl == this.hydrationMl);
}

class PacingLogsCompanion extends UpdateCompanion<PacingLog> {
  final Value<int> id;
  final Value<DateTime> date;
  final Value<int> spoonsUsed;
  final Value<int> hydrationMl;
  const PacingLogsCompanion({
    this.id = const Value.absent(),
    this.date = const Value.absent(),
    this.spoonsUsed = const Value.absent(),
    this.hydrationMl = const Value.absent(),
  });
  PacingLogsCompanion.insert({
    this.id = const Value.absent(),
    required DateTime date,
    this.spoonsUsed = const Value.absent(),
    this.hydrationMl = const Value.absent(),
  }) : date = Value(date);
  static Insertable<PacingLog> custom({
    Expression<int>? id,
    Expression<DateTime>? date,
    Expression<int>? spoonsUsed,
    Expression<int>? hydrationMl,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (date != null) 'date': date,
      if (spoonsUsed != null) 'spoons_used': spoonsUsed,
      if (hydrationMl != null) 'hydration_ml': hydrationMl,
    });
  }

  PacingLogsCompanion copyWith({
    Value<int>? id,
    Value<DateTime>? date,
    Value<int>? spoonsUsed,
    Value<int>? hydrationMl,
  }) {
    return PacingLogsCompanion(
      id: id ?? this.id,
      date: date ?? this.date,
      spoonsUsed: spoonsUsed ?? this.spoonsUsed,
      hydrationMl: hydrationMl ?? this.hydrationMl,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (date.present) {
      map['date'] = Variable<DateTime>(date.value);
    }
    if (spoonsUsed.present) {
      map['spoons_used'] = Variable<int>(spoonsUsed.value);
    }
    if (hydrationMl.present) {
      map['hydration_ml'] = Variable<int>(hydrationMl.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PacingLogsCompanion(')
          ..write('id: $id, ')
          ..write('date: $date, ')
          ..write('spoonsUsed: $spoonsUsed, ')
          ..write('hydrationMl: $hydrationMl')
          ..write(')'))
        .toString();
  }
}

class $HeatSettingsTable extends HeatSettings
    with TableInfo<$HeatSettingsTable, HeatSetting> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $HeatSettingsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _tempThresholdCMeta = const VerificationMeta(
    'tempThresholdC',
  );
  @override
  late final GeneratedColumn<double> tempThresholdC = GeneratedColumn<double>(
    'temp_threshold_c',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(26.0),
  );
  static const VerificationMeta _apparentTempThresholdCMeta =
      const VerificationMeta('apparentTempThresholdC');
  @override
  late final GeneratedColumn<double> apparentTempThresholdC =
      GeneratedColumn<double>(
        'apparent_temp_threshold_c',
        aliasedName,
        false,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
        defaultValue: const Constant(28.0),
      );
  static const VerificationMeta _useGpsMeta = const VerificationMeta('useGps');
  @override
  late final GeneratedColumn<bool> useGps = GeneratedColumn<bool>(
    'use_gps',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("use_gps" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _savedCityNameMeta = const VerificationMeta(
    'savedCityName',
  );
  @override
  late final GeneratedColumn<String> savedCityName = GeneratedColumn<String>(
    'saved_city_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('Melbourne'),
  );
  static const VerificationMeta _savedLatMeta = const VerificationMeta(
    'savedLat',
  );
  @override
  late final GeneratedColumn<double> savedLat = GeneratedColumn<double>(
    'saved_lat',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(-37.8136),
  );
  static const VerificationMeta _savedLonMeta = const VerificationMeta(
    'savedLon',
  );
  @override
  late final GeneratedColumn<double> savedLon = GeneratedColumn<double>(
    'saved_lon',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(144.9631),
  );
  static const VerificationMeta _alertsEnabledMeta = const VerificationMeta(
    'alertsEnabled',
  );
  @override
  late final GeneratedColumn<bool> alertsEnabled = GeneratedColumn<bool>(
    'alerts_enabled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("alerts_enabled" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    tempThresholdC,
    apparentTempThresholdC,
    useGps,
    savedCityName,
    savedLat,
    savedLon,
    alertsEnabled,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'heat_settings';
  @override
  VerificationContext validateIntegrity(
    Insertable<HeatSetting> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('temp_threshold_c')) {
      context.handle(
        _tempThresholdCMeta,
        tempThresholdC.isAcceptableOrUnknown(
          data['temp_threshold_c']!,
          _tempThresholdCMeta,
        ),
      );
    }
    if (data.containsKey('apparent_temp_threshold_c')) {
      context.handle(
        _apparentTempThresholdCMeta,
        apparentTempThresholdC.isAcceptableOrUnknown(
          data['apparent_temp_threshold_c']!,
          _apparentTempThresholdCMeta,
        ),
      );
    }
    if (data.containsKey('use_gps')) {
      context.handle(
        _useGpsMeta,
        useGps.isAcceptableOrUnknown(data['use_gps']!, _useGpsMeta),
      );
    }
    if (data.containsKey('saved_city_name')) {
      context.handle(
        _savedCityNameMeta,
        savedCityName.isAcceptableOrUnknown(
          data['saved_city_name']!,
          _savedCityNameMeta,
        ),
      );
    }
    if (data.containsKey('saved_lat')) {
      context.handle(
        _savedLatMeta,
        savedLat.isAcceptableOrUnknown(data['saved_lat']!, _savedLatMeta),
      );
    }
    if (data.containsKey('saved_lon')) {
      context.handle(
        _savedLonMeta,
        savedLon.isAcceptableOrUnknown(data['saved_lon']!, _savedLonMeta),
      );
    }
    if (data.containsKey('alerts_enabled')) {
      context.handle(
        _alertsEnabledMeta,
        alertsEnabled.isAcceptableOrUnknown(
          data['alerts_enabled']!,
          _alertsEnabledMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  HeatSetting map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return HeatSetting(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      tempThresholdC: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}temp_threshold_c'],
      )!,
      apparentTempThresholdC: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}apparent_temp_threshold_c'],
      )!,
      useGps: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}use_gps'],
      )!,
      savedCityName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}saved_city_name'],
      )!,
      savedLat: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}saved_lat'],
      )!,
      savedLon: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}saved_lon'],
      )!,
      alertsEnabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}alerts_enabled'],
      )!,
    );
  }

  @override
  $HeatSettingsTable createAlias(String alias) {
    return $HeatSettingsTable(attachedDatabase, alias);
  }
}

class HeatSetting extends DataClass implements Insertable<HeatSetting> {
  final int id;
  final double tempThresholdC;
  final double apparentTempThresholdC;
  final bool useGps;
  final String savedCityName;
  final double savedLat;
  final double savedLon;
  final bool alertsEnabled;
  const HeatSetting({
    required this.id,
    required this.tempThresholdC,
    required this.apparentTempThresholdC,
    required this.useGps,
    required this.savedCityName,
    required this.savedLat,
    required this.savedLon,
    required this.alertsEnabled,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['temp_threshold_c'] = Variable<double>(tempThresholdC);
    map['apparent_temp_threshold_c'] = Variable<double>(apparentTempThresholdC);
    map['use_gps'] = Variable<bool>(useGps);
    map['saved_city_name'] = Variable<String>(savedCityName);
    map['saved_lat'] = Variable<double>(savedLat);
    map['saved_lon'] = Variable<double>(savedLon);
    map['alerts_enabled'] = Variable<bool>(alertsEnabled);
    return map;
  }

  HeatSettingsCompanion toCompanion(bool nullToAbsent) {
    return HeatSettingsCompanion(
      id: Value(id),
      tempThresholdC: Value(tempThresholdC),
      apparentTempThresholdC: Value(apparentTempThresholdC),
      useGps: Value(useGps),
      savedCityName: Value(savedCityName),
      savedLat: Value(savedLat),
      savedLon: Value(savedLon),
      alertsEnabled: Value(alertsEnabled),
    );
  }

  factory HeatSetting.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return HeatSetting(
      id: serializer.fromJson<int>(json['id']),
      tempThresholdC: serializer.fromJson<double>(json['tempThresholdC']),
      apparentTempThresholdC: serializer.fromJson<double>(
        json['apparentTempThresholdC'],
      ),
      useGps: serializer.fromJson<bool>(json['useGps']),
      savedCityName: serializer.fromJson<String>(json['savedCityName']),
      savedLat: serializer.fromJson<double>(json['savedLat']),
      savedLon: serializer.fromJson<double>(json['savedLon']),
      alertsEnabled: serializer.fromJson<bool>(json['alertsEnabled']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'tempThresholdC': serializer.toJson<double>(tempThresholdC),
      'apparentTempThresholdC': serializer.toJson<double>(
        apparentTempThresholdC,
      ),
      'useGps': serializer.toJson<bool>(useGps),
      'savedCityName': serializer.toJson<String>(savedCityName),
      'savedLat': serializer.toJson<double>(savedLat),
      'savedLon': serializer.toJson<double>(savedLon),
      'alertsEnabled': serializer.toJson<bool>(alertsEnabled),
    };
  }

  HeatSetting copyWith({
    int? id,
    double? tempThresholdC,
    double? apparentTempThresholdC,
    bool? useGps,
    String? savedCityName,
    double? savedLat,
    double? savedLon,
    bool? alertsEnabled,
  }) => HeatSetting(
    id: id ?? this.id,
    tempThresholdC: tempThresholdC ?? this.tempThresholdC,
    apparentTempThresholdC:
        apparentTempThresholdC ?? this.apparentTempThresholdC,
    useGps: useGps ?? this.useGps,
    savedCityName: savedCityName ?? this.savedCityName,
    savedLat: savedLat ?? this.savedLat,
    savedLon: savedLon ?? this.savedLon,
    alertsEnabled: alertsEnabled ?? this.alertsEnabled,
  );
  HeatSetting copyWithCompanion(HeatSettingsCompanion data) {
    return HeatSetting(
      id: data.id.present ? data.id.value : this.id,
      tempThresholdC: data.tempThresholdC.present
          ? data.tempThresholdC.value
          : this.tempThresholdC,
      apparentTempThresholdC: data.apparentTempThresholdC.present
          ? data.apparentTempThresholdC.value
          : this.apparentTempThresholdC,
      useGps: data.useGps.present ? data.useGps.value : this.useGps,
      savedCityName: data.savedCityName.present
          ? data.savedCityName.value
          : this.savedCityName,
      savedLat: data.savedLat.present ? data.savedLat.value : this.savedLat,
      savedLon: data.savedLon.present ? data.savedLon.value : this.savedLon,
      alertsEnabled: data.alertsEnabled.present
          ? data.alertsEnabled.value
          : this.alertsEnabled,
    );
  }

  @override
  String toString() {
    return (StringBuffer('HeatSetting(')
          ..write('id: $id, ')
          ..write('tempThresholdC: $tempThresholdC, ')
          ..write('apparentTempThresholdC: $apparentTempThresholdC, ')
          ..write('useGps: $useGps, ')
          ..write('savedCityName: $savedCityName, ')
          ..write('savedLat: $savedLat, ')
          ..write('savedLon: $savedLon, ')
          ..write('alertsEnabled: $alertsEnabled')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    tempThresholdC,
    apparentTempThresholdC,
    useGps,
    savedCityName,
    savedLat,
    savedLon,
    alertsEnabled,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is HeatSetting &&
          other.id == this.id &&
          other.tempThresholdC == this.tempThresholdC &&
          other.apparentTempThresholdC == this.apparentTempThresholdC &&
          other.useGps == this.useGps &&
          other.savedCityName == this.savedCityName &&
          other.savedLat == this.savedLat &&
          other.savedLon == this.savedLon &&
          other.alertsEnabled == this.alertsEnabled);
}

class HeatSettingsCompanion extends UpdateCompanion<HeatSetting> {
  final Value<int> id;
  final Value<double> tempThresholdC;
  final Value<double> apparentTempThresholdC;
  final Value<bool> useGps;
  final Value<String> savedCityName;
  final Value<double> savedLat;
  final Value<double> savedLon;
  final Value<bool> alertsEnabled;
  const HeatSettingsCompanion({
    this.id = const Value.absent(),
    this.tempThresholdC = const Value.absent(),
    this.apparentTempThresholdC = const Value.absent(),
    this.useGps = const Value.absent(),
    this.savedCityName = const Value.absent(),
    this.savedLat = const Value.absent(),
    this.savedLon = const Value.absent(),
    this.alertsEnabled = const Value.absent(),
  });
  HeatSettingsCompanion.insert({
    this.id = const Value.absent(),
    this.tempThresholdC = const Value.absent(),
    this.apparentTempThresholdC = const Value.absent(),
    this.useGps = const Value.absent(),
    this.savedCityName = const Value.absent(),
    this.savedLat = const Value.absent(),
    this.savedLon = const Value.absent(),
    this.alertsEnabled = const Value.absent(),
  });
  static Insertable<HeatSetting> custom({
    Expression<int>? id,
    Expression<double>? tempThresholdC,
    Expression<double>? apparentTempThresholdC,
    Expression<bool>? useGps,
    Expression<String>? savedCityName,
    Expression<double>? savedLat,
    Expression<double>? savedLon,
    Expression<bool>? alertsEnabled,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (tempThresholdC != null) 'temp_threshold_c': tempThresholdC,
      if (apparentTempThresholdC != null)
        'apparent_temp_threshold_c': apparentTempThresholdC,
      if (useGps != null) 'use_gps': useGps,
      if (savedCityName != null) 'saved_city_name': savedCityName,
      if (savedLat != null) 'saved_lat': savedLat,
      if (savedLon != null) 'saved_lon': savedLon,
      if (alertsEnabled != null) 'alerts_enabled': alertsEnabled,
    });
  }

  HeatSettingsCompanion copyWith({
    Value<int>? id,
    Value<double>? tempThresholdC,
    Value<double>? apparentTempThresholdC,
    Value<bool>? useGps,
    Value<String>? savedCityName,
    Value<double>? savedLat,
    Value<double>? savedLon,
    Value<bool>? alertsEnabled,
  }) {
    return HeatSettingsCompanion(
      id: id ?? this.id,
      tempThresholdC: tempThresholdC ?? this.tempThresholdC,
      apparentTempThresholdC:
          apparentTempThresholdC ?? this.apparentTempThresholdC,
      useGps: useGps ?? this.useGps,
      savedCityName: savedCityName ?? this.savedCityName,
      savedLat: savedLat ?? this.savedLat,
      savedLon: savedLon ?? this.savedLon,
      alertsEnabled: alertsEnabled ?? this.alertsEnabled,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (tempThresholdC.present) {
      map['temp_threshold_c'] = Variable<double>(tempThresholdC.value);
    }
    if (apparentTempThresholdC.present) {
      map['apparent_temp_threshold_c'] = Variable<double>(
        apparentTempThresholdC.value,
      );
    }
    if (useGps.present) {
      map['use_gps'] = Variable<bool>(useGps.value);
    }
    if (savedCityName.present) {
      map['saved_city_name'] = Variable<String>(savedCityName.value);
    }
    if (savedLat.present) {
      map['saved_lat'] = Variable<double>(savedLat.value);
    }
    if (savedLon.present) {
      map['saved_lon'] = Variable<double>(savedLon.value);
    }
    if (alertsEnabled.present) {
      map['alerts_enabled'] = Variable<bool>(alertsEnabled.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('HeatSettingsCompanion(')
          ..write('id: $id, ')
          ..write('tempThresholdC: $tempThresholdC, ')
          ..write('apparentTempThresholdC: $apparentTempThresholdC, ')
          ..write('useGps: $useGps, ')
          ..write('savedCityName: $savedCityName, ')
          ..write('savedLat: $savedLat, ')
          ..write('savedLon: $savedLon, ')
          ..write('alertsEnabled: $alertsEnabled')
          ..write(')'))
        .toString();
  }
}

class $VaultDocumentsTable extends VaultDocuments
    with TableInfo<$VaultDocumentsTable, VaultDocument> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $VaultDocumentsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _categoryMeta = const VerificationMeta(
    'category',
  );
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
    'category',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _localPathMeta = const VerificationMeta(
    'localPath',
  );
  @override
  late final GeneratedColumn<String> localPath = GeneratedColumn<String>(
    'local_path',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _documentDateMeta = const VerificationMeta(
    'documentDate',
  );
  @override
  late final GeneratedColumn<DateTime> documentDate = GeneratedColumn<DateTime>(
    'document_date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    title,
    category,
    localPath,
    documentDate,
    notes,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'vault_documents';
  @override
  VerificationContext validateIntegrity(
    Insertable<VaultDocument> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryMeta);
    }
    if (data.containsKey('local_path')) {
      context.handle(
        _localPathMeta,
        localPath.isAcceptableOrUnknown(data['local_path']!, _localPathMeta),
      );
    } else if (isInserting) {
      context.missing(_localPathMeta);
    }
    if (data.containsKey('document_date')) {
      context.handle(
        _documentDateMeta,
        documentDate.isAcceptableOrUnknown(
          data['document_date']!,
          _documentDateMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_documentDateMeta);
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  VaultDocument map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return VaultDocument(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      category: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category'],
      )!,
      localPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}local_path'],
      )!,
      documentDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}document_date'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      )!,
    );
  }

  @override
  $VaultDocumentsTable createAlias(String alias) {
    return $VaultDocumentsTable(attachedDatabase, alias);
  }
}

class VaultDocument extends DataClass implements Insertable<VaultDocument> {
  final int id;
  final String title;
  final String category;
  final String localPath;
  final DateTime documentDate;
  final String notes;
  const VaultDocument({
    required this.id,
    required this.title,
    required this.category,
    required this.localPath,
    required this.documentDate,
    required this.notes,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['title'] = Variable<String>(title);
    map['category'] = Variable<String>(category);
    map['local_path'] = Variable<String>(localPath);
    map['document_date'] = Variable<DateTime>(documentDate);
    map['notes'] = Variable<String>(notes);
    return map;
  }

  VaultDocumentsCompanion toCompanion(bool nullToAbsent) {
    return VaultDocumentsCompanion(
      id: Value(id),
      title: Value(title),
      category: Value(category),
      localPath: Value(localPath),
      documentDate: Value(documentDate),
      notes: Value(notes),
    );
  }

  factory VaultDocument.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return VaultDocument(
      id: serializer.fromJson<int>(json['id']),
      title: serializer.fromJson<String>(json['title']),
      category: serializer.fromJson<String>(json['category']),
      localPath: serializer.fromJson<String>(json['localPath']),
      documentDate: serializer.fromJson<DateTime>(json['documentDate']),
      notes: serializer.fromJson<String>(json['notes']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'title': serializer.toJson<String>(title),
      'category': serializer.toJson<String>(category),
      'localPath': serializer.toJson<String>(localPath),
      'documentDate': serializer.toJson<DateTime>(documentDate),
      'notes': serializer.toJson<String>(notes),
    };
  }

  VaultDocument copyWith({
    int? id,
    String? title,
    String? category,
    String? localPath,
    DateTime? documentDate,
    String? notes,
  }) => VaultDocument(
    id: id ?? this.id,
    title: title ?? this.title,
    category: category ?? this.category,
    localPath: localPath ?? this.localPath,
    documentDate: documentDate ?? this.documentDate,
    notes: notes ?? this.notes,
  );
  VaultDocument copyWithCompanion(VaultDocumentsCompanion data) {
    return VaultDocument(
      id: data.id.present ? data.id.value : this.id,
      title: data.title.present ? data.title.value : this.title,
      category: data.category.present ? data.category.value : this.category,
      localPath: data.localPath.present ? data.localPath.value : this.localPath,
      documentDate: data.documentDate.present
          ? data.documentDate.value
          : this.documentDate,
      notes: data.notes.present ? data.notes.value : this.notes,
    );
  }

  @override
  String toString() {
    return (StringBuffer('VaultDocument(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('category: $category, ')
          ..write('localPath: $localPath, ')
          ..write('documentDate: $documentDate, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, title, category, localPath, documentDate, notes);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is VaultDocument &&
          other.id == this.id &&
          other.title == this.title &&
          other.category == this.category &&
          other.localPath == this.localPath &&
          other.documentDate == this.documentDate &&
          other.notes == this.notes);
}

class VaultDocumentsCompanion extends UpdateCompanion<VaultDocument> {
  final Value<int> id;
  final Value<String> title;
  final Value<String> category;
  final Value<String> localPath;
  final Value<DateTime> documentDate;
  final Value<String> notes;
  const VaultDocumentsCompanion({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.category = const Value.absent(),
    this.localPath = const Value.absent(),
    this.documentDate = const Value.absent(),
    this.notes = const Value.absent(),
  });
  VaultDocumentsCompanion.insert({
    this.id = const Value.absent(),
    required String title,
    required String category,
    required String localPath,
    required DateTime documentDate,
    this.notes = const Value.absent(),
  }) : title = Value(title),
       category = Value(category),
       localPath = Value(localPath),
       documentDate = Value(documentDate);
  static Insertable<VaultDocument> custom({
    Expression<int>? id,
    Expression<String>? title,
    Expression<String>? category,
    Expression<String>? localPath,
    Expression<DateTime>? documentDate,
    Expression<String>? notes,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (title != null) 'title': title,
      if (category != null) 'category': category,
      if (localPath != null) 'local_path': localPath,
      if (documentDate != null) 'document_date': documentDate,
      if (notes != null) 'notes': notes,
    });
  }

  VaultDocumentsCompanion copyWith({
    Value<int>? id,
    Value<String>? title,
    Value<String>? category,
    Value<String>? localPath,
    Value<DateTime>? documentDate,
    Value<String>? notes,
  }) {
    return VaultDocumentsCompanion(
      id: id ?? this.id,
      title: title ?? this.title,
      category: category ?? this.category,
      localPath: localPath ?? this.localPath,
      documentDate: documentDate ?? this.documentDate,
      notes: notes ?? this.notes,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (localPath.present) {
      map['local_path'] = Variable<String>(localPath.value);
    }
    if (documentDate.present) {
      map['document_date'] = Variable<DateTime>(documentDate.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('VaultDocumentsCompanion(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('category: $category, ')
          ..write('localPath: $localPath, ')
          ..write('documentDate: $documentDate, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }
}

class $AppointmentsTable extends Appointments
    with TableInfo<$AppointmentsTable, Appointment> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AppointmentsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<String> type = GeneratedColumn<String>(
    'type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dateTimeAtMeta = const VerificationMeta(
    'dateTimeAt',
  );
  @override
  late final GeneratedColumn<DateTime> dateTimeAt = GeneratedColumn<DateTime>(
    'date_time_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _locationMeta = const VerificationMeta(
    'location',
  );
  @override
  late final GeneratedColumn<String> location = GeneratedColumn<String>(
    'location',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _reminderHoursBeforeMeta =
      const VerificationMeta('reminderHoursBefore');
  @override
  late final GeneratedColumn<int> reminderHoursBefore = GeneratedColumn<int>(
    'reminder_hours_before',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(24),
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    title,
    type,
    dateTimeAt,
    location,
    reminderHoursBefore,
    notes,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'appointments';
  @override
  VerificationContext validateIntegrity(
    Insertable<Appointment> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('type')) {
      context.handle(
        _typeMeta,
        type.isAcceptableOrUnknown(data['type']!, _typeMeta),
      );
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    if (data.containsKey('date_time_at')) {
      context.handle(
        _dateTimeAtMeta,
        dateTimeAt.isAcceptableOrUnknown(
          data['date_time_at']!,
          _dateTimeAtMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_dateTimeAtMeta);
    }
    if (data.containsKey('location')) {
      context.handle(
        _locationMeta,
        location.isAcceptableOrUnknown(data['location']!, _locationMeta),
      );
    }
    if (data.containsKey('reminder_hours_before')) {
      context.handle(
        _reminderHoursBeforeMeta,
        reminderHoursBefore.isAcceptableOrUnknown(
          data['reminder_hours_before']!,
          _reminderHoursBeforeMeta,
        ),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Appointment map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Appointment(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      type: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}type'],
      )!,
      dateTimeAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}date_time_at'],
      )!,
      location: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}location'],
      )!,
      reminderHoursBefore: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}reminder_hours_before'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      )!,
    );
  }

  @override
  $AppointmentsTable createAlias(String alias) {
    return $AppointmentsTable(attachedDatabase, alias);
  }
}

class Appointment extends DataClass implements Insertable<Appointment> {
  final int id;
  final String title;
  final String type;
  final DateTime dateTimeAt;
  final String location;
  final int reminderHoursBefore;
  final String notes;
  const Appointment({
    required this.id,
    required this.title,
    required this.type,
    required this.dateTimeAt,
    required this.location,
    required this.reminderHoursBefore,
    required this.notes,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['title'] = Variable<String>(title);
    map['type'] = Variable<String>(type);
    map['date_time_at'] = Variable<DateTime>(dateTimeAt);
    map['location'] = Variable<String>(location);
    map['reminder_hours_before'] = Variable<int>(reminderHoursBefore);
    map['notes'] = Variable<String>(notes);
    return map;
  }

  AppointmentsCompanion toCompanion(bool nullToAbsent) {
    return AppointmentsCompanion(
      id: Value(id),
      title: Value(title),
      type: Value(type),
      dateTimeAt: Value(dateTimeAt),
      location: Value(location),
      reminderHoursBefore: Value(reminderHoursBefore),
      notes: Value(notes),
    );
  }

  factory Appointment.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Appointment(
      id: serializer.fromJson<int>(json['id']),
      title: serializer.fromJson<String>(json['title']),
      type: serializer.fromJson<String>(json['type']),
      dateTimeAt: serializer.fromJson<DateTime>(json['dateTimeAt']),
      location: serializer.fromJson<String>(json['location']),
      reminderHoursBefore: serializer.fromJson<int>(
        json['reminderHoursBefore'],
      ),
      notes: serializer.fromJson<String>(json['notes']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'title': serializer.toJson<String>(title),
      'type': serializer.toJson<String>(type),
      'dateTimeAt': serializer.toJson<DateTime>(dateTimeAt),
      'location': serializer.toJson<String>(location),
      'reminderHoursBefore': serializer.toJson<int>(reminderHoursBefore),
      'notes': serializer.toJson<String>(notes),
    };
  }

  Appointment copyWith({
    int? id,
    String? title,
    String? type,
    DateTime? dateTimeAt,
    String? location,
    int? reminderHoursBefore,
    String? notes,
  }) => Appointment(
    id: id ?? this.id,
    title: title ?? this.title,
    type: type ?? this.type,
    dateTimeAt: dateTimeAt ?? this.dateTimeAt,
    location: location ?? this.location,
    reminderHoursBefore: reminderHoursBefore ?? this.reminderHoursBefore,
    notes: notes ?? this.notes,
  );
  Appointment copyWithCompanion(AppointmentsCompanion data) {
    return Appointment(
      id: data.id.present ? data.id.value : this.id,
      title: data.title.present ? data.title.value : this.title,
      type: data.type.present ? data.type.value : this.type,
      dateTimeAt: data.dateTimeAt.present
          ? data.dateTimeAt.value
          : this.dateTimeAt,
      location: data.location.present ? data.location.value : this.location,
      reminderHoursBefore: data.reminderHoursBefore.present
          ? data.reminderHoursBefore.value
          : this.reminderHoursBefore,
      notes: data.notes.present ? data.notes.value : this.notes,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Appointment(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('type: $type, ')
          ..write('dateTimeAt: $dateTimeAt, ')
          ..write('location: $location, ')
          ..write('reminderHoursBefore: $reminderHoursBefore, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    title,
    type,
    dateTimeAt,
    location,
    reminderHoursBefore,
    notes,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Appointment &&
          other.id == this.id &&
          other.title == this.title &&
          other.type == this.type &&
          other.dateTimeAt == this.dateTimeAt &&
          other.location == this.location &&
          other.reminderHoursBefore == this.reminderHoursBefore &&
          other.notes == this.notes);
}

class AppointmentsCompanion extends UpdateCompanion<Appointment> {
  final Value<int> id;
  final Value<String> title;
  final Value<String> type;
  final Value<DateTime> dateTimeAt;
  final Value<String> location;
  final Value<int> reminderHoursBefore;
  final Value<String> notes;
  const AppointmentsCompanion({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.type = const Value.absent(),
    this.dateTimeAt = const Value.absent(),
    this.location = const Value.absent(),
    this.reminderHoursBefore = const Value.absent(),
    this.notes = const Value.absent(),
  });
  AppointmentsCompanion.insert({
    this.id = const Value.absent(),
    required String title,
    required String type,
    required DateTime dateTimeAt,
    this.location = const Value.absent(),
    this.reminderHoursBefore = const Value.absent(),
    this.notes = const Value.absent(),
  }) : title = Value(title),
       type = Value(type),
       dateTimeAt = Value(dateTimeAt);
  static Insertable<Appointment> custom({
    Expression<int>? id,
    Expression<String>? title,
    Expression<String>? type,
    Expression<DateTime>? dateTimeAt,
    Expression<String>? location,
    Expression<int>? reminderHoursBefore,
    Expression<String>? notes,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (title != null) 'title': title,
      if (type != null) 'type': type,
      if (dateTimeAt != null) 'date_time_at': dateTimeAt,
      if (location != null) 'location': location,
      if (reminderHoursBefore != null)
        'reminder_hours_before': reminderHoursBefore,
      if (notes != null) 'notes': notes,
    });
  }

  AppointmentsCompanion copyWith({
    Value<int>? id,
    Value<String>? title,
    Value<String>? type,
    Value<DateTime>? dateTimeAt,
    Value<String>? location,
    Value<int>? reminderHoursBefore,
    Value<String>? notes,
  }) {
    return AppointmentsCompanion(
      id: id ?? this.id,
      title: title ?? this.title,
      type: type ?? this.type,
      dateTimeAt: dateTimeAt ?? this.dateTimeAt,
      location: location ?? this.location,
      reminderHoursBefore: reminderHoursBefore ?? this.reminderHoursBefore,
      notes: notes ?? this.notes,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (dateTimeAt.present) {
      map['date_time_at'] = Variable<DateTime>(dateTimeAt.value);
    }
    if (location.present) {
      map['location'] = Variable<String>(location.value);
    }
    if (reminderHoursBefore.present) {
      map['reminder_hours_before'] = Variable<int>(reminderHoursBefore.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AppointmentsCompanion(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('type: $type, ')
          ..write('dateTimeAt: $dateTimeAt, ')
          ..write('location: $location, ')
          ..write('reminderHoursBefore: $reminderHoursBefore, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }
}

class $PersonalResourcesTable extends PersonalResources
    with TableInfo<$PersonalResourcesTable, PersonalResource> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PersonalResourcesTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _categoryMeta = const VerificationMeta(
    'category',
  );
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
    'category',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('other'),
  );
  static const VerificationMeta _urlMeta = const VerificationMeta('url');
  @override
  late final GeneratedColumn<String> url = GeneratedColumn<String>(
    'url',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _phoneMeta = const VerificationMeta('phone');
  @override
  late final GeneratedColumn<String> phone = GeneratedColumn<String>(
    'phone',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    title,
    category,
    url,
    phone,
    notes,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'personal_resources';
  @override
  VerificationContext validateIntegrity(
    Insertable<PersonalResource> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    }
    if (data.containsKey('url')) {
      context.handle(
        _urlMeta,
        url.isAcceptableOrUnknown(data['url']!, _urlMeta),
      );
    }
    if (data.containsKey('phone')) {
      context.handle(
        _phoneMeta,
        phone.isAcceptableOrUnknown(data['phone']!, _phoneMeta),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PersonalResource map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PersonalResource(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      category: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category'],
      )!,
      url: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}url'],
      )!,
      phone: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}phone'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      )!,
    );
  }

  @override
  $PersonalResourcesTable createAlias(String alias) {
    return $PersonalResourcesTable(attachedDatabase, alias);
  }
}

class PersonalResource extends DataClass
    implements Insertable<PersonalResource> {
  final int id;
  final String title;
  final String category;
  final String url;
  final String phone;
  final String notes;
  const PersonalResource({
    required this.id,
    required this.title,
    required this.category,
    required this.url,
    required this.phone,
    required this.notes,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['title'] = Variable<String>(title);
    map['category'] = Variable<String>(category);
    map['url'] = Variable<String>(url);
    map['phone'] = Variable<String>(phone);
    map['notes'] = Variable<String>(notes);
    return map;
  }

  PersonalResourcesCompanion toCompanion(bool nullToAbsent) {
    return PersonalResourcesCompanion(
      id: Value(id),
      title: Value(title),
      category: Value(category),
      url: Value(url),
      phone: Value(phone),
      notes: Value(notes),
    );
  }

  factory PersonalResource.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PersonalResource(
      id: serializer.fromJson<int>(json['id']),
      title: serializer.fromJson<String>(json['title']),
      category: serializer.fromJson<String>(json['category']),
      url: serializer.fromJson<String>(json['url']),
      phone: serializer.fromJson<String>(json['phone']),
      notes: serializer.fromJson<String>(json['notes']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'title': serializer.toJson<String>(title),
      'category': serializer.toJson<String>(category),
      'url': serializer.toJson<String>(url),
      'phone': serializer.toJson<String>(phone),
      'notes': serializer.toJson<String>(notes),
    };
  }

  PersonalResource copyWith({
    int? id,
    String? title,
    String? category,
    String? url,
    String? phone,
    String? notes,
  }) => PersonalResource(
    id: id ?? this.id,
    title: title ?? this.title,
    category: category ?? this.category,
    url: url ?? this.url,
    phone: phone ?? this.phone,
    notes: notes ?? this.notes,
  );
  PersonalResource copyWithCompanion(PersonalResourcesCompanion data) {
    return PersonalResource(
      id: data.id.present ? data.id.value : this.id,
      title: data.title.present ? data.title.value : this.title,
      category: data.category.present ? data.category.value : this.category,
      url: data.url.present ? data.url.value : this.url,
      phone: data.phone.present ? data.phone.value : this.phone,
      notes: data.notes.present ? data.notes.value : this.notes,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PersonalResource(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('category: $category, ')
          ..write('url: $url, ')
          ..write('phone: $phone, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, title, category, url, phone, notes);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PersonalResource &&
          other.id == this.id &&
          other.title == this.title &&
          other.category == this.category &&
          other.url == this.url &&
          other.phone == this.phone &&
          other.notes == this.notes);
}

class PersonalResourcesCompanion extends UpdateCompanion<PersonalResource> {
  final Value<int> id;
  final Value<String> title;
  final Value<String> category;
  final Value<String> url;
  final Value<String> phone;
  final Value<String> notes;
  const PersonalResourcesCompanion({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.category = const Value.absent(),
    this.url = const Value.absent(),
    this.phone = const Value.absent(),
    this.notes = const Value.absent(),
  });
  PersonalResourcesCompanion.insert({
    this.id = const Value.absent(),
    required String title,
    this.category = const Value.absent(),
    this.url = const Value.absent(),
    this.phone = const Value.absent(),
    this.notes = const Value.absent(),
  }) : title = Value(title);
  static Insertable<PersonalResource> custom({
    Expression<int>? id,
    Expression<String>? title,
    Expression<String>? category,
    Expression<String>? url,
    Expression<String>? phone,
    Expression<String>? notes,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (title != null) 'title': title,
      if (category != null) 'category': category,
      if (url != null) 'url': url,
      if (phone != null) 'phone': phone,
      if (notes != null) 'notes': notes,
    });
  }

  PersonalResourcesCompanion copyWith({
    Value<int>? id,
    Value<String>? title,
    Value<String>? category,
    Value<String>? url,
    Value<String>? phone,
    Value<String>? notes,
  }) {
    return PersonalResourcesCompanion(
      id: id ?? this.id,
      title: title ?? this.title,
      category: category ?? this.category,
      url: url ?? this.url,
      phone: phone ?? this.phone,
      notes: notes ?? this.notes,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (url.present) {
      map['url'] = Variable<String>(url.value);
    }
    if (phone.present) {
      map['phone'] = Variable<String>(phone.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PersonalResourcesCompanion(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('category: $category, ')
          ..write('url: $url, ')
          ..write('phone: $phone, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }
}

class $ExerciseLogsTable extends ExerciseLogs
    with TableInfo<$ExerciseLogsTable, ExerciseLog> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ExerciseLogsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _completedAtMeta = const VerificationMeta(
    'completedAt',
  );
  @override
  late final GeneratedColumn<DateTime> completedAt = GeneratedColumn<DateTime>(
    'completed_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _categoryMeta = const VerificationMeta(
    'category',
  );
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
    'category',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('general'),
  );
  static const VerificationMeta _durationMinutesMeta = const VerificationMeta(
    'durationMinutes',
  );
  @override
  late final GeneratedColumn<int> durationMinutes = GeneratedColumn<int>(
    'duration_minutes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _effortLevelMeta = const VerificationMeta(
    'effortLevel',
  );
  @override
  late final GeneratedColumn<int> effortLevel = GeneratedColumn<int>(
    'effort_level',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(2),
  );
  static const VerificationMeta _spoonsUsedMeta = const VerificationMeta(
    'spoonsUsed',
  );
  @override
  late final GeneratedColumn<int> spoonsUsed = GeneratedColumn<int>(
    'spoons_used',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    completedAt,
    title,
    category,
    durationMinutes,
    effortLevel,
    spoonsUsed,
    notes,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'exercise_logs';
  @override
  VerificationContext validateIntegrity(
    Insertable<ExerciseLog> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('completed_at')) {
      context.handle(
        _completedAtMeta,
        completedAt.isAcceptableOrUnknown(
          data['completed_at']!,
          _completedAtMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_completedAtMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    }
    if (data.containsKey('duration_minutes')) {
      context.handle(
        _durationMinutesMeta,
        durationMinutes.isAcceptableOrUnknown(
          data['duration_minutes']!,
          _durationMinutesMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_durationMinutesMeta);
    }
    if (data.containsKey('effort_level')) {
      context.handle(
        _effortLevelMeta,
        effortLevel.isAcceptableOrUnknown(
          data['effort_level']!,
          _effortLevelMeta,
        ),
      );
    }
    if (data.containsKey('spoons_used')) {
      context.handle(
        _spoonsUsedMeta,
        spoonsUsed.isAcceptableOrUnknown(data['spoons_used']!, _spoonsUsedMeta),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ExerciseLog map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ExerciseLog(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      completedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}completed_at'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      category: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category'],
      )!,
      durationMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}duration_minutes'],
      )!,
      effortLevel: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}effort_level'],
      )!,
      spoonsUsed: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}spoons_used'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      )!,
    );
  }

  @override
  $ExerciseLogsTable createAlias(String alias) {
    return $ExerciseLogsTable(attachedDatabase, alias);
  }
}

class ExerciseLog extends DataClass implements Insertable<ExerciseLog> {
  final int id;
  final DateTime completedAt;
  final String title;
  final String category;
  final int durationMinutes;
  final int effortLevel;
  final int spoonsUsed;
  final String notes;
  const ExerciseLog({
    required this.id,
    required this.completedAt,
    required this.title,
    required this.category,
    required this.durationMinutes,
    required this.effortLevel,
    required this.spoonsUsed,
    required this.notes,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['completed_at'] = Variable<DateTime>(completedAt);
    map['title'] = Variable<String>(title);
    map['category'] = Variable<String>(category);
    map['duration_minutes'] = Variable<int>(durationMinutes);
    map['effort_level'] = Variable<int>(effortLevel);
    map['spoons_used'] = Variable<int>(spoonsUsed);
    map['notes'] = Variable<String>(notes);
    return map;
  }

  ExerciseLogsCompanion toCompanion(bool nullToAbsent) {
    return ExerciseLogsCompanion(
      id: Value(id),
      completedAt: Value(completedAt),
      title: Value(title),
      category: Value(category),
      durationMinutes: Value(durationMinutes),
      effortLevel: Value(effortLevel),
      spoonsUsed: Value(spoonsUsed),
      notes: Value(notes),
    );
  }

  factory ExerciseLog.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ExerciseLog(
      id: serializer.fromJson<int>(json['id']),
      completedAt: serializer.fromJson<DateTime>(json['completedAt']),
      title: serializer.fromJson<String>(json['title']),
      category: serializer.fromJson<String>(json['category']),
      durationMinutes: serializer.fromJson<int>(json['durationMinutes']),
      effortLevel: serializer.fromJson<int>(json['effortLevel']),
      spoonsUsed: serializer.fromJson<int>(json['spoonsUsed']),
      notes: serializer.fromJson<String>(json['notes']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'completedAt': serializer.toJson<DateTime>(completedAt),
      'title': serializer.toJson<String>(title),
      'category': serializer.toJson<String>(category),
      'durationMinutes': serializer.toJson<int>(durationMinutes),
      'effortLevel': serializer.toJson<int>(effortLevel),
      'spoonsUsed': serializer.toJson<int>(spoonsUsed),
      'notes': serializer.toJson<String>(notes),
    };
  }

  ExerciseLog copyWith({
    int? id,
    DateTime? completedAt,
    String? title,
    String? category,
    int? durationMinutes,
    int? effortLevel,
    int? spoonsUsed,
    String? notes,
  }) => ExerciseLog(
    id: id ?? this.id,
    completedAt: completedAt ?? this.completedAt,
    title: title ?? this.title,
    category: category ?? this.category,
    durationMinutes: durationMinutes ?? this.durationMinutes,
    effortLevel: effortLevel ?? this.effortLevel,
    spoonsUsed: spoonsUsed ?? this.spoonsUsed,
    notes: notes ?? this.notes,
  );
  ExerciseLog copyWithCompanion(ExerciseLogsCompanion data) {
    return ExerciseLog(
      id: data.id.present ? data.id.value : this.id,
      completedAt: data.completedAt.present
          ? data.completedAt.value
          : this.completedAt,
      title: data.title.present ? data.title.value : this.title,
      category: data.category.present ? data.category.value : this.category,
      durationMinutes: data.durationMinutes.present
          ? data.durationMinutes.value
          : this.durationMinutes,
      effortLevel: data.effortLevel.present
          ? data.effortLevel.value
          : this.effortLevel,
      spoonsUsed: data.spoonsUsed.present
          ? data.spoonsUsed.value
          : this.spoonsUsed,
      notes: data.notes.present ? data.notes.value : this.notes,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ExerciseLog(')
          ..write('id: $id, ')
          ..write('completedAt: $completedAt, ')
          ..write('title: $title, ')
          ..write('category: $category, ')
          ..write('durationMinutes: $durationMinutes, ')
          ..write('effortLevel: $effortLevel, ')
          ..write('spoonsUsed: $spoonsUsed, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    completedAt,
    title,
    category,
    durationMinutes,
    effortLevel,
    spoonsUsed,
    notes,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ExerciseLog &&
          other.id == this.id &&
          other.completedAt == this.completedAt &&
          other.title == this.title &&
          other.category == this.category &&
          other.durationMinutes == this.durationMinutes &&
          other.effortLevel == this.effortLevel &&
          other.spoonsUsed == this.spoonsUsed &&
          other.notes == this.notes);
}

class ExerciseLogsCompanion extends UpdateCompanion<ExerciseLog> {
  final Value<int> id;
  final Value<DateTime> completedAt;
  final Value<String> title;
  final Value<String> category;
  final Value<int> durationMinutes;
  final Value<int> effortLevel;
  final Value<int> spoonsUsed;
  final Value<String> notes;
  const ExerciseLogsCompanion({
    this.id = const Value.absent(),
    this.completedAt = const Value.absent(),
    this.title = const Value.absent(),
    this.category = const Value.absent(),
    this.durationMinutes = const Value.absent(),
    this.effortLevel = const Value.absent(),
    this.spoonsUsed = const Value.absent(),
    this.notes = const Value.absent(),
  });
  ExerciseLogsCompanion.insert({
    this.id = const Value.absent(),
    required DateTime completedAt,
    required String title,
    this.category = const Value.absent(),
    required int durationMinutes,
    this.effortLevel = const Value.absent(),
    this.spoonsUsed = const Value.absent(),
    this.notes = const Value.absent(),
  }) : completedAt = Value(completedAt),
       title = Value(title),
       durationMinutes = Value(durationMinutes);
  static Insertable<ExerciseLog> custom({
    Expression<int>? id,
    Expression<DateTime>? completedAt,
    Expression<String>? title,
    Expression<String>? category,
    Expression<int>? durationMinutes,
    Expression<int>? effortLevel,
    Expression<int>? spoonsUsed,
    Expression<String>? notes,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (completedAt != null) 'completed_at': completedAt,
      if (title != null) 'title': title,
      if (category != null) 'category': category,
      if (durationMinutes != null) 'duration_minutes': durationMinutes,
      if (effortLevel != null) 'effort_level': effortLevel,
      if (spoonsUsed != null) 'spoons_used': spoonsUsed,
      if (notes != null) 'notes': notes,
    });
  }

  ExerciseLogsCompanion copyWith({
    Value<int>? id,
    Value<DateTime>? completedAt,
    Value<String>? title,
    Value<String>? category,
    Value<int>? durationMinutes,
    Value<int>? effortLevel,
    Value<int>? spoonsUsed,
    Value<String>? notes,
  }) {
    return ExerciseLogsCompanion(
      id: id ?? this.id,
      completedAt: completedAt ?? this.completedAt,
      title: title ?? this.title,
      category: category ?? this.category,
      durationMinutes: durationMinutes ?? this.durationMinutes,
      effortLevel: effortLevel ?? this.effortLevel,
      spoonsUsed: spoonsUsed ?? this.spoonsUsed,
      notes: notes ?? this.notes,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (completedAt.present) {
      map['completed_at'] = Variable<DateTime>(completedAt.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (durationMinutes.present) {
      map['duration_minutes'] = Variable<int>(durationMinutes.value);
    }
    if (effortLevel.present) {
      map['effort_level'] = Variable<int>(effortLevel.value);
    }
    if (spoonsUsed.present) {
      map['spoons_used'] = Variable<int>(spoonsUsed.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ExerciseLogsCompanion(')
          ..write('id: $id, ')
          ..write('completedAt: $completedAt, ')
          ..write('title: $title, ')
          ..write('category: $category, ')
          ..write('durationMinutes: $durationMinutes, ')
          ..write('effortLevel: $effortLevel, ')
          ..write('spoonsUsed: $spoonsUsed, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }
}

class $CognitiveTestsTable extends CognitiveTests
    with TableInfo<$CognitiveTestsTable, CognitiveTest> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CognitiveTestsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _completedAtMeta = const VerificationMeta(
    'completedAt',
  );
  @override
  late final GeneratedColumn<DateTime> completedAt = GeneratedColumn<DateTime>(
    'completed_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _testTypeMeta = const VerificationMeta(
    'testType',
  );
  @override
  late final GeneratedColumn<String> testType = GeneratedColumn<String>(
    'test_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('symbol_match'),
  );
  static const VerificationMeta _scoreMeta = const VerificationMeta('score');
  @override
  late final GeneratedColumn<int> score = GeneratedColumn<int>(
    'score',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _totalAttemptsMeta = const VerificationMeta(
    'totalAttempts',
  );
  @override
  late final GeneratedColumn<int> totalAttempts = GeneratedColumn<int>(
    'total_attempts',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _durationSecondsMeta = const VerificationMeta(
    'durationSeconds',
  );
  @override
  late final GeneratedColumn<int> durationSeconds = GeneratedColumn<int>(
    'duration_seconds',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _avgReactionMsMeta = const VerificationMeta(
    'avgReactionMs',
  );
  @override
  late final GeneratedColumn<int> avgReactionMs = GeneratedColumn<int>(
    'avg_reaction_ms',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _pdqScoreMeta = const VerificationMeta(
    'pdqScore',
  );
  @override
  late final GeneratedColumn<int> pdqScore = GeneratedColumn<int>(
    'pdq_score',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isBaselineMeta = const VerificationMeta(
    'isBaseline',
  );
  @override
  late final GeneratedColumn<bool> isBaseline = GeneratedColumn<bool>(
    'is_baseline',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_baseline" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    completedAt,
    testType,
    score,
    totalAttempts,
    durationSeconds,
    avgReactionMs,
    pdqScore,
    isBaseline,
    notes,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'cognitive_tests';
  @override
  VerificationContext validateIntegrity(
    Insertable<CognitiveTest> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('completed_at')) {
      context.handle(
        _completedAtMeta,
        completedAt.isAcceptableOrUnknown(
          data['completed_at']!,
          _completedAtMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_completedAtMeta);
    }
    if (data.containsKey('test_type')) {
      context.handle(
        _testTypeMeta,
        testType.isAcceptableOrUnknown(data['test_type']!, _testTypeMeta),
      );
    }
    if (data.containsKey('score')) {
      context.handle(
        _scoreMeta,
        score.isAcceptableOrUnknown(data['score']!, _scoreMeta),
      );
    } else if (isInserting) {
      context.missing(_scoreMeta);
    }
    if (data.containsKey('total_attempts')) {
      context.handle(
        _totalAttemptsMeta,
        totalAttempts.isAcceptableOrUnknown(
          data['total_attempts']!,
          _totalAttemptsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_totalAttemptsMeta);
    }
    if (data.containsKey('duration_seconds')) {
      context.handle(
        _durationSecondsMeta,
        durationSeconds.isAcceptableOrUnknown(
          data['duration_seconds']!,
          _durationSecondsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_durationSecondsMeta);
    }
    if (data.containsKey('avg_reaction_ms')) {
      context.handle(
        _avgReactionMsMeta,
        avgReactionMs.isAcceptableOrUnknown(
          data['avg_reaction_ms']!,
          _avgReactionMsMeta,
        ),
      );
    }
    if (data.containsKey('pdq_score')) {
      context.handle(
        _pdqScoreMeta,
        pdqScore.isAcceptableOrUnknown(data['pdq_score']!, _pdqScoreMeta),
      );
    }
    if (data.containsKey('is_baseline')) {
      context.handle(
        _isBaselineMeta,
        isBaseline.isAcceptableOrUnknown(data['is_baseline']!, _isBaselineMeta),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CognitiveTest map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CognitiveTest(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      completedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}completed_at'],
      )!,
      testType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}test_type'],
      )!,
      score: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}score'],
      )!,
      totalAttempts: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}total_attempts'],
      )!,
      durationSeconds: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}duration_seconds'],
      )!,
      avgReactionMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}avg_reaction_ms'],
      )!,
      pdqScore: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}pdq_score'],
      ),
      isBaseline: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_baseline'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      )!,
    );
  }

  @override
  $CognitiveTestsTable createAlias(String alias) {
    return $CognitiveTestsTable(attachedDatabase, alias);
  }
}

class CognitiveTest extends DataClass implements Insertable<CognitiveTest> {
  final int id;
  final DateTime completedAt;
  final String testType;
  final int score;
  final int totalAttempts;
  final int durationSeconds;
  final int avgReactionMs;
  final int? pdqScore;
  final bool isBaseline;
  final String notes;
  const CognitiveTest({
    required this.id,
    required this.completedAt,
    required this.testType,
    required this.score,
    required this.totalAttempts,
    required this.durationSeconds,
    required this.avgReactionMs,
    this.pdqScore,
    required this.isBaseline,
    required this.notes,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['completed_at'] = Variable<DateTime>(completedAt);
    map['test_type'] = Variable<String>(testType);
    map['score'] = Variable<int>(score);
    map['total_attempts'] = Variable<int>(totalAttempts);
    map['duration_seconds'] = Variable<int>(durationSeconds);
    map['avg_reaction_ms'] = Variable<int>(avgReactionMs);
    if (!nullToAbsent || pdqScore != null) {
      map['pdq_score'] = Variable<int>(pdqScore);
    }
    map['is_baseline'] = Variable<bool>(isBaseline);
    map['notes'] = Variable<String>(notes);
    return map;
  }

  CognitiveTestsCompanion toCompanion(bool nullToAbsent) {
    return CognitiveTestsCompanion(
      id: Value(id),
      completedAt: Value(completedAt),
      testType: Value(testType),
      score: Value(score),
      totalAttempts: Value(totalAttempts),
      durationSeconds: Value(durationSeconds),
      avgReactionMs: Value(avgReactionMs),
      pdqScore: pdqScore == null && nullToAbsent
          ? const Value.absent()
          : Value(pdqScore),
      isBaseline: Value(isBaseline),
      notes: Value(notes),
    );
  }

  factory CognitiveTest.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CognitiveTest(
      id: serializer.fromJson<int>(json['id']),
      completedAt: serializer.fromJson<DateTime>(json['completedAt']),
      testType: serializer.fromJson<String>(json['testType']),
      score: serializer.fromJson<int>(json['score']),
      totalAttempts: serializer.fromJson<int>(json['totalAttempts']),
      durationSeconds: serializer.fromJson<int>(json['durationSeconds']),
      avgReactionMs: serializer.fromJson<int>(json['avgReactionMs']),
      pdqScore: serializer.fromJson<int?>(json['pdqScore']),
      isBaseline: serializer.fromJson<bool>(json['isBaseline']),
      notes: serializer.fromJson<String>(json['notes']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'completedAt': serializer.toJson<DateTime>(completedAt),
      'testType': serializer.toJson<String>(testType),
      'score': serializer.toJson<int>(score),
      'totalAttempts': serializer.toJson<int>(totalAttempts),
      'durationSeconds': serializer.toJson<int>(durationSeconds),
      'avgReactionMs': serializer.toJson<int>(avgReactionMs),
      'pdqScore': serializer.toJson<int?>(pdqScore),
      'isBaseline': serializer.toJson<bool>(isBaseline),
      'notes': serializer.toJson<String>(notes),
    };
  }

  CognitiveTest copyWith({
    int? id,
    DateTime? completedAt,
    String? testType,
    int? score,
    int? totalAttempts,
    int? durationSeconds,
    int? avgReactionMs,
    Value<int?> pdqScore = const Value.absent(),
    bool? isBaseline,
    String? notes,
  }) => CognitiveTest(
    id: id ?? this.id,
    completedAt: completedAt ?? this.completedAt,
    testType: testType ?? this.testType,
    score: score ?? this.score,
    totalAttempts: totalAttempts ?? this.totalAttempts,
    durationSeconds: durationSeconds ?? this.durationSeconds,
    avgReactionMs: avgReactionMs ?? this.avgReactionMs,
    pdqScore: pdqScore.present ? pdqScore.value : this.pdqScore,
    isBaseline: isBaseline ?? this.isBaseline,
    notes: notes ?? this.notes,
  );
  CognitiveTest copyWithCompanion(CognitiveTestsCompanion data) {
    return CognitiveTest(
      id: data.id.present ? data.id.value : this.id,
      completedAt: data.completedAt.present
          ? data.completedAt.value
          : this.completedAt,
      testType: data.testType.present ? data.testType.value : this.testType,
      score: data.score.present ? data.score.value : this.score,
      totalAttempts: data.totalAttempts.present
          ? data.totalAttempts.value
          : this.totalAttempts,
      durationSeconds: data.durationSeconds.present
          ? data.durationSeconds.value
          : this.durationSeconds,
      avgReactionMs: data.avgReactionMs.present
          ? data.avgReactionMs.value
          : this.avgReactionMs,
      pdqScore: data.pdqScore.present ? data.pdqScore.value : this.pdqScore,
      isBaseline: data.isBaseline.present
          ? data.isBaseline.value
          : this.isBaseline,
      notes: data.notes.present ? data.notes.value : this.notes,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CognitiveTest(')
          ..write('id: $id, ')
          ..write('completedAt: $completedAt, ')
          ..write('testType: $testType, ')
          ..write('score: $score, ')
          ..write('totalAttempts: $totalAttempts, ')
          ..write('durationSeconds: $durationSeconds, ')
          ..write('avgReactionMs: $avgReactionMs, ')
          ..write('pdqScore: $pdqScore, ')
          ..write('isBaseline: $isBaseline, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    completedAt,
    testType,
    score,
    totalAttempts,
    durationSeconds,
    avgReactionMs,
    pdqScore,
    isBaseline,
    notes,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CognitiveTest &&
          other.id == this.id &&
          other.completedAt == this.completedAt &&
          other.testType == this.testType &&
          other.score == this.score &&
          other.totalAttempts == this.totalAttempts &&
          other.durationSeconds == this.durationSeconds &&
          other.avgReactionMs == this.avgReactionMs &&
          other.pdqScore == this.pdqScore &&
          other.isBaseline == this.isBaseline &&
          other.notes == this.notes);
}

class CognitiveTestsCompanion extends UpdateCompanion<CognitiveTest> {
  final Value<int> id;
  final Value<DateTime> completedAt;
  final Value<String> testType;
  final Value<int> score;
  final Value<int> totalAttempts;
  final Value<int> durationSeconds;
  final Value<int> avgReactionMs;
  final Value<int?> pdqScore;
  final Value<bool> isBaseline;
  final Value<String> notes;
  const CognitiveTestsCompanion({
    this.id = const Value.absent(),
    this.completedAt = const Value.absent(),
    this.testType = const Value.absent(),
    this.score = const Value.absent(),
    this.totalAttempts = const Value.absent(),
    this.durationSeconds = const Value.absent(),
    this.avgReactionMs = const Value.absent(),
    this.pdqScore = const Value.absent(),
    this.isBaseline = const Value.absent(),
    this.notes = const Value.absent(),
  });
  CognitiveTestsCompanion.insert({
    this.id = const Value.absent(),
    required DateTime completedAt,
    this.testType = const Value.absent(),
    required int score,
    required int totalAttempts,
    required int durationSeconds,
    this.avgReactionMs = const Value.absent(),
    this.pdqScore = const Value.absent(),
    this.isBaseline = const Value.absent(),
    this.notes = const Value.absent(),
  }) : completedAt = Value(completedAt),
       score = Value(score),
       totalAttempts = Value(totalAttempts),
       durationSeconds = Value(durationSeconds);
  static Insertable<CognitiveTest> custom({
    Expression<int>? id,
    Expression<DateTime>? completedAt,
    Expression<String>? testType,
    Expression<int>? score,
    Expression<int>? totalAttempts,
    Expression<int>? durationSeconds,
    Expression<int>? avgReactionMs,
    Expression<int>? pdqScore,
    Expression<bool>? isBaseline,
    Expression<String>? notes,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (completedAt != null) 'completed_at': completedAt,
      if (testType != null) 'test_type': testType,
      if (score != null) 'score': score,
      if (totalAttempts != null) 'total_attempts': totalAttempts,
      if (durationSeconds != null) 'duration_seconds': durationSeconds,
      if (avgReactionMs != null) 'avg_reaction_ms': avgReactionMs,
      if (pdqScore != null) 'pdq_score': pdqScore,
      if (isBaseline != null) 'is_baseline': isBaseline,
      if (notes != null) 'notes': notes,
    });
  }

  CognitiveTestsCompanion copyWith({
    Value<int>? id,
    Value<DateTime>? completedAt,
    Value<String>? testType,
    Value<int>? score,
    Value<int>? totalAttempts,
    Value<int>? durationSeconds,
    Value<int>? avgReactionMs,
    Value<int?>? pdqScore,
    Value<bool>? isBaseline,
    Value<String>? notes,
  }) {
    return CognitiveTestsCompanion(
      id: id ?? this.id,
      completedAt: completedAt ?? this.completedAt,
      testType: testType ?? this.testType,
      score: score ?? this.score,
      totalAttempts: totalAttempts ?? this.totalAttempts,
      durationSeconds: durationSeconds ?? this.durationSeconds,
      avgReactionMs: avgReactionMs ?? this.avgReactionMs,
      pdqScore: pdqScore ?? this.pdqScore,
      isBaseline: isBaseline ?? this.isBaseline,
      notes: notes ?? this.notes,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (completedAt.present) {
      map['completed_at'] = Variable<DateTime>(completedAt.value);
    }
    if (testType.present) {
      map['test_type'] = Variable<String>(testType.value);
    }
    if (score.present) {
      map['score'] = Variable<int>(score.value);
    }
    if (totalAttempts.present) {
      map['total_attempts'] = Variable<int>(totalAttempts.value);
    }
    if (durationSeconds.present) {
      map['duration_seconds'] = Variable<int>(durationSeconds.value);
    }
    if (avgReactionMs.present) {
      map['avg_reaction_ms'] = Variable<int>(avgReactionMs.value);
    }
    if (pdqScore.present) {
      map['pdq_score'] = Variable<int>(pdqScore.value);
    }
    if (isBaseline.present) {
      map['is_baseline'] = Variable<bool>(isBaseline.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CognitiveTestsCompanion(')
          ..write('id: $id, ')
          ..write('completedAt: $completedAt, ')
          ..write('testType: $testType, ')
          ..write('score: $score, ')
          ..write('totalAttempts: $totalAttempts, ')
          ..write('durationSeconds: $durationSeconds, ')
          ..write('avgReactionMs: $avgReactionMs, ')
          ..write('pdqScore: $pdqScore, ')
          ..write('isBaseline: $isBaseline, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $HealthProfilesTable healthProfiles = $HealthProfilesTable(this);
  late final $CareTeamMembersTable careTeamMembers = $CareTeamMembersTable(
    this,
  );
  late final $MedicationsTable medications = $MedicationsTable(this);
  late final $MedicationLogsTable medicationLogs = $MedicationLogsTable(this);
  late final $SymptomCheckInsTable symptomCheckIns = $SymptomCheckInsTable(
    this,
  );
  late final $FlareLogsTable flareLogs = $FlareLogsTable(this);
  late final $PacingLogsTable pacingLogs = $PacingLogsTable(this);
  late final $HeatSettingsTable heatSettings = $HeatSettingsTable(this);
  late final $VaultDocumentsTable vaultDocuments = $VaultDocumentsTable(this);
  late final $AppointmentsTable appointments = $AppointmentsTable(this);
  late final $PersonalResourcesTable personalResources =
      $PersonalResourcesTable(this);
  late final $ExerciseLogsTable exerciseLogs = $ExerciseLogsTable(this);
  late final $CognitiveTestsTable cognitiveTests = $CognitiveTestsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    healthProfiles,
    careTeamMembers,
    medications,
    medicationLogs,
    symptomCheckIns,
    flareLogs,
    pacingLogs,
    heatSettings,
    vaultDocuments,
    appointments,
    personalResources,
    exerciseLogs,
    cognitiveTests,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'medications',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('medication_logs', kind: UpdateKind.delete)],
    ),
  ]);
}

typedef $$HealthProfilesTableCreateCompanionBuilder =
    HealthProfilesCompanion Function({
      Value<int> id,
      Value<String> fullName,
      Value<String> msType,
      Value<DateTime?> diagnosisDate,
      Value<String> bloodType,
      Value<String> allergies,
      Value<String> emergencyNotes,
      Value<String> emergencyContactName,
      Value<String> emergencyContactPhone,
      Value<String> regionCode,
      Value<String> tempUnit,
      Value<int> dailySpoonBudget,
      Value<int> dailyHydrationGoalMl,
    });
typedef $$HealthProfilesTableUpdateCompanionBuilder =
    HealthProfilesCompanion Function({
      Value<int> id,
      Value<String> fullName,
      Value<String> msType,
      Value<DateTime?> diagnosisDate,
      Value<String> bloodType,
      Value<String> allergies,
      Value<String> emergencyNotes,
      Value<String> emergencyContactName,
      Value<String> emergencyContactPhone,
      Value<String> regionCode,
      Value<String> tempUnit,
      Value<int> dailySpoonBudget,
      Value<int> dailyHydrationGoalMl,
    });

class $$HealthProfilesTableFilterComposer
    extends Composer<_$AppDatabase, $HealthProfilesTable> {
  $$HealthProfilesTableFilterComposer({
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

  ColumnFilters<String> get fullName => $composableBuilder(
    column: $table.fullName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get msType => $composableBuilder(
    column: $table.msType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get diagnosisDate => $composableBuilder(
    column: $table.diagnosisDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get bloodType => $composableBuilder(
    column: $table.bloodType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get allergies => $composableBuilder(
    column: $table.allergies,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get emergencyNotes => $composableBuilder(
    column: $table.emergencyNotes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get emergencyContactName => $composableBuilder(
    column: $table.emergencyContactName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get emergencyContactPhone => $composableBuilder(
    column: $table.emergencyContactPhone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get regionCode => $composableBuilder(
    column: $table.regionCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tempUnit => $composableBuilder(
    column: $table.tempUnit,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get dailySpoonBudget => $composableBuilder(
    column: $table.dailySpoonBudget,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get dailyHydrationGoalMl => $composableBuilder(
    column: $table.dailyHydrationGoalMl,
    builder: (column) => ColumnFilters(column),
  );
}

class $$HealthProfilesTableOrderingComposer
    extends Composer<_$AppDatabase, $HealthProfilesTable> {
  $$HealthProfilesTableOrderingComposer({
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

  ColumnOrderings<String> get fullName => $composableBuilder(
    column: $table.fullName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get msType => $composableBuilder(
    column: $table.msType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get diagnosisDate => $composableBuilder(
    column: $table.diagnosisDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get bloodType => $composableBuilder(
    column: $table.bloodType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get allergies => $composableBuilder(
    column: $table.allergies,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get emergencyNotes => $composableBuilder(
    column: $table.emergencyNotes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get emergencyContactName => $composableBuilder(
    column: $table.emergencyContactName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get emergencyContactPhone => $composableBuilder(
    column: $table.emergencyContactPhone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get regionCode => $composableBuilder(
    column: $table.regionCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tempUnit => $composableBuilder(
    column: $table.tempUnit,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get dailySpoonBudget => $composableBuilder(
    column: $table.dailySpoonBudget,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get dailyHydrationGoalMl => $composableBuilder(
    column: $table.dailyHydrationGoalMl,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$HealthProfilesTableAnnotationComposer
    extends Composer<_$AppDatabase, $HealthProfilesTable> {
  $$HealthProfilesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get fullName =>
      $composableBuilder(column: $table.fullName, builder: (column) => column);

  GeneratedColumn<String> get msType =>
      $composableBuilder(column: $table.msType, builder: (column) => column);

  GeneratedColumn<DateTime> get diagnosisDate => $composableBuilder(
    column: $table.diagnosisDate,
    builder: (column) => column,
  );

  GeneratedColumn<String> get bloodType =>
      $composableBuilder(column: $table.bloodType, builder: (column) => column);

  GeneratedColumn<String> get allergies =>
      $composableBuilder(column: $table.allergies, builder: (column) => column);

  GeneratedColumn<String> get emergencyNotes => $composableBuilder(
    column: $table.emergencyNotes,
    builder: (column) => column,
  );

  GeneratedColumn<String> get emergencyContactName => $composableBuilder(
    column: $table.emergencyContactName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get emergencyContactPhone => $composableBuilder(
    column: $table.emergencyContactPhone,
    builder: (column) => column,
  );

  GeneratedColumn<String> get regionCode => $composableBuilder(
    column: $table.regionCode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get tempUnit =>
      $composableBuilder(column: $table.tempUnit, builder: (column) => column);

  GeneratedColumn<int> get dailySpoonBudget => $composableBuilder(
    column: $table.dailySpoonBudget,
    builder: (column) => column,
  );

  GeneratedColumn<int> get dailyHydrationGoalMl => $composableBuilder(
    column: $table.dailyHydrationGoalMl,
    builder: (column) => column,
  );
}

class $$HealthProfilesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $HealthProfilesTable,
          HealthProfile,
          $$HealthProfilesTableFilterComposer,
          $$HealthProfilesTableOrderingComposer,
          $$HealthProfilesTableAnnotationComposer,
          $$HealthProfilesTableCreateCompanionBuilder,
          $$HealthProfilesTableUpdateCompanionBuilder,
          (
            HealthProfile,
            BaseReferences<_$AppDatabase, $HealthProfilesTable, HealthProfile>,
          ),
          HealthProfile,
          PrefetchHooks Function()
        > {
  $$HealthProfilesTableTableManager(
    _$AppDatabase db,
    $HealthProfilesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$HealthProfilesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$HealthProfilesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$HealthProfilesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> fullName = const Value.absent(),
                Value<String> msType = const Value.absent(),
                Value<DateTime?> diagnosisDate = const Value.absent(),
                Value<String> bloodType = const Value.absent(),
                Value<String> allergies = const Value.absent(),
                Value<String> emergencyNotes = const Value.absent(),
                Value<String> emergencyContactName = const Value.absent(),
                Value<String> emergencyContactPhone = const Value.absent(),
                Value<String> regionCode = const Value.absent(),
                Value<String> tempUnit = const Value.absent(),
                Value<int> dailySpoonBudget = const Value.absent(),
                Value<int> dailyHydrationGoalMl = const Value.absent(),
              }) => HealthProfilesCompanion(
                id: id,
                fullName: fullName,
                msType: msType,
                diagnosisDate: diagnosisDate,
                bloodType: bloodType,
                allergies: allergies,
                emergencyNotes: emergencyNotes,
                emergencyContactName: emergencyContactName,
                emergencyContactPhone: emergencyContactPhone,
                regionCode: regionCode,
                tempUnit: tempUnit,
                dailySpoonBudget: dailySpoonBudget,
                dailyHydrationGoalMl: dailyHydrationGoalMl,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> fullName = const Value.absent(),
                Value<String> msType = const Value.absent(),
                Value<DateTime?> diagnosisDate = const Value.absent(),
                Value<String> bloodType = const Value.absent(),
                Value<String> allergies = const Value.absent(),
                Value<String> emergencyNotes = const Value.absent(),
                Value<String> emergencyContactName = const Value.absent(),
                Value<String> emergencyContactPhone = const Value.absent(),
                Value<String> regionCode = const Value.absent(),
                Value<String> tempUnit = const Value.absent(),
                Value<int> dailySpoonBudget = const Value.absent(),
                Value<int> dailyHydrationGoalMl = const Value.absent(),
              }) => HealthProfilesCompanion.insert(
                id: id,
                fullName: fullName,
                msType: msType,
                diagnosisDate: diagnosisDate,
                bloodType: bloodType,
                allergies: allergies,
                emergencyNotes: emergencyNotes,
                emergencyContactName: emergencyContactName,
                emergencyContactPhone: emergencyContactPhone,
                regionCode: regionCode,
                tempUnit: tempUnit,
                dailySpoonBudget: dailySpoonBudget,
                dailyHydrationGoalMl: dailyHydrationGoalMl,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$HealthProfilesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $HealthProfilesTable,
      HealthProfile,
      $$HealthProfilesTableFilterComposer,
      $$HealthProfilesTableOrderingComposer,
      $$HealthProfilesTableAnnotationComposer,
      $$HealthProfilesTableCreateCompanionBuilder,
      $$HealthProfilesTableUpdateCompanionBuilder,
      (
        HealthProfile,
        BaseReferences<_$AppDatabase, $HealthProfilesTable, HealthProfile>,
      ),
      HealthProfile,
      PrefetchHooks Function()
    >;
typedef $$CareTeamMembersTableCreateCompanionBuilder =
    CareTeamMembersCompanion Function({
      Value<int> id,
      required String name,
      required String role,
      Value<String> phone,
      Value<String> clinic,
      Value<String> notes,
    });
typedef $$CareTeamMembersTableUpdateCompanionBuilder =
    CareTeamMembersCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<String> role,
      Value<String> phone,
      Value<String> clinic,
      Value<String> notes,
    });

class $$CareTeamMembersTableFilterComposer
    extends Composer<_$AppDatabase, $CareTeamMembersTable> {
  $$CareTeamMembersTableFilterComposer({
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

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get role => $composableBuilder(
    column: $table.role,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get phone => $composableBuilder(
    column: $table.phone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get clinic => $composableBuilder(
    column: $table.clinic,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CareTeamMembersTableOrderingComposer
    extends Composer<_$AppDatabase, $CareTeamMembersTable> {
  $$CareTeamMembersTableOrderingComposer({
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

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get role => $composableBuilder(
    column: $table.role,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get phone => $composableBuilder(
    column: $table.phone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get clinic => $composableBuilder(
    column: $table.clinic,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CareTeamMembersTableAnnotationComposer
    extends Composer<_$AppDatabase, $CareTeamMembersTable> {
  $$CareTeamMembersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get role =>
      $composableBuilder(column: $table.role, builder: (column) => column);

  GeneratedColumn<String> get phone =>
      $composableBuilder(column: $table.phone, builder: (column) => column);

  GeneratedColumn<String> get clinic =>
      $composableBuilder(column: $table.clinic, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);
}

class $$CareTeamMembersTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CareTeamMembersTable,
          CareTeamMember,
          $$CareTeamMembersTableFilterComposer,
          $$CareTeamMembersTableOrderingComposer,
          $$CareTeamMembersTableAnnotationComposer,
          $$CareTeamMembersTableCreateCompanionBuilder,
          $$CareTeamMembersTableUpdateCompanionBuilder,
          (
            CareTeamMember,
            BaseReferences<
              _$AppDatabase,
              $CareTeamMembersTable,
              CareTeamMember
            >,
          ),
          CareTeamMember,
          PrefetchHooks Function()
        > {
  $$CareTeamMembersTableTableManager(
    _$AppDatabase db,
    $CareTeamMembersTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CareTeamMembersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CareTeamMembersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CareTeamMembersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> role = const Value.absent(),
                Value<String> phone = const Value.absent(),
                Value<String> clinic = const Value.absent(),
                Value<String> notes = const Value.absent(),
              }) => CareTeamMembersCompanion(
                id: id,
                name: name,
                role: role,
                phone: phone,
                clinic: clinic,
                notes: notes,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                required String role,
                Value<String> phone = const Value.absent(),
                Value<String> clinic = const Value.absent(),
                Value<String> notes = const Value.absent(),
              }) => CareTeamMembersCompanion.insert(
                id: id,
                name: name,
                role: role,
                phone: phone,
                clinic: clinic,
                notes: notes,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CareTeamMembersTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CareTeamMembersTable,
      CareTeamMember,
      $$CareTeamMembersTableFilterComposer,
      $$CareTeamMembersTableOrderingComposer,
      $$CareTeamMembersTableAnnotationComposer,
      $$CareTeamMembersTableCreateCompanionBuilder,
      $$CareTeamMembersTableUpdateCompanionBuilder,
      (
        CareTeamMember,
        BaseReferences<_$AppDatabase, $CareTeamMembersTable, CareTeamMember>,
      ),
      CareTeamMember,
      PrefetchHooks Function()
    >;
typedef $$MedicationsTableCreateCompanionBuilder =
    MedicationsCompanion Function({
      Value<int> id,
      required String name,
      required String category,
      required String dosage,
      required String scheduleType,
      Value<int> intervalDays,
      Value<String> reminderTime,
      Value<bool> trackInjectionSite,
      Value<bool> isActive,
      Value<DateTime?> nextDueAt,
      Value<int?> remainingAmount,
      Value<int?> refillThreshold,
      Value<String> notes,
    });
typedef $$MedicationsTableUpdateCompanionBuilder =
    MedicationsCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<String> category,
      Value<String> dosage,
      Value<String> scheduleType,
      Value<int> intervalDays,
      Value<String> reminderTime,
      Value<bool> trackInjectionSite,
      Value<bool> isActive,
      Value<DateTime?> nextDueAt,
      Value<int?> remainingAmount,
      Value<int?> refillThreshold,
      Value<String> notes,
    });

final class $$MedicationsTableReferences
    extends BaseReferences<_$AppDatabase, $MedicationsTable, Medication> {
  $$MedicationsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$MedicationLogsTable, List<MedicationLog>>
  _medicationLogsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.medicationLogs,
    aliasName: $_aliasNameGenerator(
      db.medications.id,
      db.medicationLogs.medicationId,
    ),
  );

  $$MedicationLogsTableProcessedTableManager get medicationLogsRefs {
    final manager = $$MedicationLogsTableTableManager(
      $_db,
      $_db.medicationLogs,
    ).filter((f) => f.medicationId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_medicationLogsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$MedicationsTableFilterComposer
    extends Composer<_$AppDatabase, $MedicationsTable> {
  $$MedicationsTableFilterComposer({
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

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dosage => $composableBuilder(
    column: $table.dosage,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get scheduleType => $composableBuilder(
    column: $table.scheduleType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get intervalDays => $composableBuilder(
    column: $table.intervalDays,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get reminderTime => $composableBuilder(
    column: $table.reminderTime,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get trackInjectionSite => $composableBuilder(
    column: $table.trackInjectionSite,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get nextDueAt => $composableBuilder(
    column: $table.nextDueAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get remainingAmount => $composableBuilder(
    column: $table.remainingAmount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get refillThreshold => $composableBuilder(
    column: $table.refillThreshold,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> medicationLogsRefs(
    Expression<bool> Function($$MedicationLogsTableFilterComposer f) f,
  ) {
    final $$MedicationLogsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.medicationLogs,
      getReferencedColumn: (t) => t.medicationId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MedicationLogsTableFilterComposer(
            $db: $db,
            $table: $db.medicationLogs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$MedicationsTableOrderingComposer
    extends Composer<_$AppDatabase, $MedicationsTable> {
  $$MedicationsTableOrderingComposer({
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

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dosage => $composableBuilder(
    column: $table.dosage,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get scheduleType => $composableBuilder(
    column: $table.scheduleType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get intervalDays => $composableBuilder(
    column: $table.intervalDays,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get reminderTime => $composableBuilder(
    column: $table.reminderTime,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get trackInjectionSite => $composableBuilder(
    column: $table.trackInjectionSite,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get nextDueAt => $composableBuilder(
    column: $table.nextDueAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get remainingAmount => $composableBuilder(
    column: $table.remainingAmount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get refillThreshold => $composableBuilder(
    column: $table.refillThreshold,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$MedicationsTableAnnotationComposer
    extends Composer<_$AppDatabase, $MedicationsTable> {
  $$MedicationsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<String> get dosage =>
      $composableBuilder(column: $table.dosage, builder: (column) => column);

  GeneratedColumn<String> get scheduleType => $composableBuilder(
    column: $table.scheduleType,
    builder: (column) => column,
  );

  GeneratedColumn<int> get intervalDays => $composableBuilder(
    column: $table.intervalDays,
    builder: (column) => column,
  );

  GeneratedColumn<String> get reminderTime => $composableBuilder(
    column: $table.reminderTime,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get trackInjectionSite => $composableBuilder(
    column: $table.trackInjectionSite,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);

  GeneratedColumn<DateTime> get nextDueAt =>
      $composableBuilder(column: $table.nextDueAt, builder: (column) => column);

  GeneratedColumn<int> get remainingAmount => $composableBuilder(
    column: $table.remainingAmount,
    builder: (column) => column,
  );

  GeneratedColumn<int> get refillThreshold => $composableBuilder(
    column: $table.refillThreshold,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  Expression<T> medicationLogsRefs<T extends Object>(
    Expression<T> Function($$MedicationLogsTableAnnotationComposer a) f,
  ) {
    final $$MedicationLogsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.medicationLogs,
      getReferencedColumn: (t) => t.medicationId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MedicationLogsTableAnnotationComposer(
            $db: $db,
            $table: $db.medicationLogs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$MedicationsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MedicationsTable,
          Medication,
          $$MedicationsTableFilterComposer,
          $$MedicationsTableOrderingComposer,
          $$MedicationsTableAnnotationComposer,
          $$MedicationsTableCreateCompanionBuilder,
          $$MedicationsTableUpdateCompanionBuilder,
          (Medication, $$MedicationsTableReferences),
          Medication,
          PrefetchHooks Function({bool medicationLogsRefs})
        > {
  $$MedicationsTableTableManager(_$AppDatabase db, $MedicationsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MedicationsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MedicationsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MedicationsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> category = const Value.absent(),
                Value<String> dosage = const Value.absent(),
                Value<String> scheduleType = const Value.absent(),
                Value<int> intervalDays = const Value.absent(),
                Value<String> reminderTime = const Value.absent(),
                Value<bool> trackInjectionSite = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                Value<DateTime?> nextDueAt = const Value.absent(),
                Value<int?> remainingAmount = const Value.absent(),
                Value<int?> refillThreshold = const Value.absent(),
                Value<String> notes = const Value.absent(),
              }) => MedicationsCompanion(
                id: id,
                name: name,
                category: category,
                dosage: dosage,
                scheduleType: scheduleType,
                intervalDays: intervalDays,
                reminderTime: reminderTime,
                trackInjectionSite: trackInjectionSite,
                isActive: isActive,
                nextDueAt: nextDueAt,
                remainingAmount: remainingAmount,
                refillThreshold: refillThreshold,
                notes: notes,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                required String category,
                required String dosage,
                required String scheduleType,
                Value<int> intervalDays = const Value.absent(),
                Value<String> reminderTime = const Value.absent(),
                Value<bool> trackInjectionSite = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                Value<DateTime?> nextDueAt = const Value.absent(),
                Value<int?> remainingAmount = const Value.absent(),
                Value<int?> refillThreshold = const Value.absent(),
                Value<String> notes = const Value.absent(),
              }) => MedicationsCompanion.insert(
                id: id,
                name: name,
                category: category,
                dosage: dosage,
                scheduleType: scheduleType,
                intervalDays: intervalDays,
                reminderTime: reminderTime,
                trackInjectionSite: trackInjectionSite,
                isActive: isActive,
                nextDueAt: nextDueAt,
                remainingAmount: remainingAmount,
                refillThreshold: refillThreshold,
                notes: notes,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$MedicationsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({medicationLogsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (medicationLogsRefs) db.medicationLogs,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (medicationLogsRefs)
                    await $_getPrefetchedData<
                      Medication,
                      $MedicationsTable,
                      MedicationLog
                    >(
                      currentTable: table,
                      referencedTable: $$MedicationsTableReferences
                          ._medicationLogsRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$MedicationsTableReferences(
                            db,
                            table,
                            p0,
                          ).medicationLogsRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where(
                            (e) => e.medicationId == item.id,
                          ),
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$MedicationsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MedicationsTable,
      Medication,
      $$MedicationsTableFilterComposer,
      $$MedicationsTableOrderingComposer,
      $$MedicationsTableAnnotationComposer,
      $$MedicationsTableCreateCompanionBuilder,
      $$MedicationsTableUpdateCompanionBuilder,
      (Medication, $$MedicationsTableReferences),
      Medication,
      PrefetchHooks Function({bool medicationLogsRefs})
    >;
typedef $$MedicationLogsTableCreateCompanionBuilder =
    MedicationLogsCompanion Function({
      Value<int> id,
      required int medicationId,
      required DateTime loggedAt,
      required String status,
      Value<String?> injectionSite,
      Value<String> notes,
    });
typedef $$MedicationLogsTableUpdateCompanionBuilder =
    MedicationLogsCompanion Function({
      Value<int> id,
      Value<int> medicationId,
      Value<DateTime> loggedAt,
      Value<String> status,
      Value<String?> injectionSite,
      Value<String> notes,
    });

final class $$MedicationLogsTableReferences
    extends BaseReferences<_$AppDatabase, $MedicationLogsTable, MedicationLog> {
  $$MedicationLogsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $MedicationsTable _medicationIdTable(_$AppDatabase db) =>
      db.medications.createAlias(
        $_aliasNameGenerator(db.medicationLogs.medicationId, db.medications.id),
      );

  $$MedicationsTableProcessedTableManager get medicationId {
    final $_column = $_itemColumn<int>('medication_id')!;

    final manager = $$MedicationsTableTableManager(
      $_db,
      $_db.medications,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_medicationIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$MedicationLogsTableFilterComposer
    extends Composer<_$AppDatabase, $MedicationLogsTable> {
  $$MedicationLogsTableFilterComposer({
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

  ColumnFilters<DateTime> get loggedAt => $composableBuilder(
    column: $table.loggedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get injectionSite => $composableBuilder(
    column: $table.injectionSite,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  $$MedicationsTableFilterComposer get medicationId {
    final $$MedicationsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.medicationId,
      referencedTable: $db.medications,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MedicationsTableFilterComposer(
            $db: $db,
            $table: $db.medications,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MedicationLogsTableOrderingComposer
    extends Composer<_$AppDatabase, $MedicationLogsTable> {
  $$MedicationLogsTableOrderingComposer({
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

  ColumnOrderings<DateTime> get loggedAt => $composableBuilder(
    column: $table.loggedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get injectionSite => $composableBuilder(
    column: $table.injectionSite,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  $$MedicationsTableOrderingComposer get medicationId {
    final $$MedicationsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.medicationId,
      referencedTable: $db.medications,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MedicationsTableOrderingComposer(
            $db: $db,
            $table: $db.medications,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MedicationLogsTableAnnotationComposer
    extends Composer<_$AppDatabase, $MedicationLogsTable> {
  $$MedicationLogsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get loggedAt =>
      $composableBuilder(column: $table.loggedAt, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get injectionSite => $composableBuilder(
    column: $table.injectionSite,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  $$MedicationsTableAnnotationComposer get medicationId {
    final $$MedicationsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.medicationId,
      referencedTable: $db.medications,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MedicationsTableAnnotationComposer(
            $db: $db,
            $table: $db.medications,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MedicationLogsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MedicationLogsTable,
          MedicationLog,
          $$MedicationLogsTableFilterComposer,
          $$MedicationLogsTableOrderingComposer,
          $$MedicationLogsTableAnnotationComposer,
          $$MedicationLogsTableCreateCompanionBuilder,
          $$MedicationLogsTableUpdateCompanionBuilder,
          (MedicationLog, $$MedicationLogsTableReferences),
          MedicationLog,
          PrefetchHooks Function({bool medicationId})
        > {
  $$MedicationLogsTableTableManager(
    _$AppDatabase db,
    $MedicationLogsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MedicationLogsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MedicationLogsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MedicationLogsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> medicationId = const Value.absent(),
                Value<DateTime> loggedAt = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String?> injectionSite = const Value.absent(),
                Value<String> notes = const Value.absent(),
              }) => MedicationLogsCompanion(
                id: id,
                medicationId: medicationId,
                loggedAt: loggedAt,
                status: status,
                injectionSite: injectionSite,
                notes: notes,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int medicationId,
                required DateTime loggedAt,
                required String status,
                Value<String?> injectionSite = const Value.absent(),
                Value<String> notes = const Value.absent(),
              }) => MedicationLogsCompanion.insert(
                id: id,
                medicationId: medicationId,
                loggedAt: loggedAt,
                status: status,
                injectionSite: injectionSite,
                notes: notes,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$MedicationLogsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({medicationId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (medicationId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.medicationId,
                                referencedTable: $$MedicationLogsTableReferences
                                    ._medicationIdTable(db),
                                referencedColumn:
                                    $$MedicationLogsTableReferences
                                        ._medicationIdTable(db)
                                        .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$MedicationLogsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MedicationLogsTable,
      MedicationLog,
      $$MedicationLogsTableFilterComposer,
      $$MedicationLogsTableOrderingComposer,
      $$MedicationLogsTableAnnotationComposer,
      $$MedicationLogsTableCreateCompanionBuilder,
      $$MedicationLogsTableUpdateCompanionBuilder,
      (MedicationLog, $$MedicationLogsTableReferences),
      MedicationLog,
      PrefetchHooks Function({bool medicationId})
    >;
typedef $$SymptomCheckInsTableCreateCompanionBuilder =
    SymptomCheckInsCompanion Function({
      Value<int> id,
      required DateTime date,
      Value<int> fatigue,
      Value<int> brainFog,
      Value<int> spasticityPain,
      Value<int> mobility,
      Value<int> mood,
      Value<String> triggersJson,
      Value<String> notes,
    });
typedef $$SymptomCheckInsTableUpdateCompanionBuilder =
    SymptomCheckInsCompanion Function({
      Value<int> id,
      Value<DateTime> date,
      Value<int> fatigue,
      Value<int> brainFog,
      Value<int> spasticityPain,
      Value<int> mobility,
      Value<int> mood,
      Value<String> triggersJson,
      Value<String> notes,
    });

class $$SymptomCheckInsTableFilterComposer
    extends Composer<_$AppDatabase, $SymptomCheckInsTable> {
  $$SymptomCheckInsTableFilterComposer({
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

  ColumnFilters<DateTime> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get fatigue => $composableBuilder(
    column: $table.fatigue,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get brainFog => $composableBuilder(
    column: $table.brainFog,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get spasticityPain => $composableBuilder(
    column: $table.spasticityPain,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get mobility => $composableBuilder(
    column: $table.mobility,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get mood => $composableBuilder(
    column: $table.mood,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get triggersJson => $composableBuilder(
    column: $table.triggersJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SymptomCheckInsTableOrderingComposer
    extends Composer<_$AppDatabase, $SymptomCheckInsTable> {
  $$SymptomCheckInsTableOrderingComposer({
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

  ColumnOrderings<DateTime> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get fatigue => $composableBuilder(
    column: $table.fatigue,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get brainFog => $composableBuilder(
    column: $table.brainFog,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get spasticityPain => $composableBuilder(
    column: $table.spasticityPain,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get mobility => $composableBuilder(
    column: $table.mobility,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get mood => $composableBuilder(
    column: $table.mood,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get triggersJson => $composableBuilder(
    column: $table.triggersJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SymptomCheckInsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SymptomCheckInsTable> {
  $$SymptomCheckInsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get date =>
      $composableBuilder(column: $table.date, builder: (column) => column);

  GeneratedColumn<int> get fatigue =>
      $composableBuilder(column: $table.fatigue, builder: (column) => column);

  GeneratedColumn<int> get brainFog =>
      $composableBuilder(column: $table.brainFog, builder: (column) => column);

  GeneratedColumn<int> get spasticityPain => $composableBuilder(
    column: $table.spasticityPain,
    builder: (column) => column,
  );

  GeneratedColumn<int> get mobility =>
      $composableBuilder(column: $table.mobility, builder: (column) => column);

  GeneratedColumn<int> get mood =>
      $composableBuilder(column: $table.mood, builder: (column) => column);

  GeneratedColumn<String> get triggersJson => $composableBuilder(
    column: $table.triggersJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);
}

class $$SymptomCheckInsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SymptomCheckInsTable,
          SymptomCheckIn,
          $$SymptomCheckInsTableFilterComposer,
          $$SymptomCheckInsTableOrderingComposer,
          $$SymptomCheckInsTableAnnotationComposer,
          $$SymptomCheckInsTableCreateCompanionBuilder,
          $$SymptomCheckInsTableUpdateCompanionBuilder,
          (
            SymptomCheckIn,
            BaseReferences<
              _$AppDatabase,
              $SymptomCheckInsTable,
              SymptomCheckIn
            >,
          ),
          SymptomCheckIn,
          PrefetchHooks Function()
        > {
  $$SymptomCheckInsTableTableManager(
    _$AppDatabase db,
    $SymptomCheckInsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SymptomCheckInsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SymptomCheckInsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SymptomCheckInsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<DateTime> date = const Value.absent(),
                Value<int> fatigue = const Value.absent(),
                Value<int> brainFog = const Value.absent(),
                Value<int> spasticityPain = const Value.absent(),
                Value<int> mobility = const Value.absent(),
                Value<int> mood = const Value.absent(),
                Value<String> triggersJson = const Value.absent(),
                Value<String> notes = const Value.absent(),
              }) => SymptomCheckInsCompanion(
                id: id,
                date: date,
                fatigue: fatigue,
                brainFog: brainFog,
                spasticityPain: spasticityPain,
                mobility: mobility,
                mood: mood,
                triggersJson: triggersJson,
                notes: notes,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required DateTime date,
                Value<int> fatigue = const Value.absent(),
                Value<int> brainFog = const Value.absent(),
                Value<int> spasticityPain = const Value.absent(),
                Value<int> mobility = const Value.absent(),
                Value<int> mood = const Value.absent(),
                Value<String> triggersJson = const Value.absent(),
                Value<String> notes = const Value.absent(),
              }) => SymptomCheckInsCompanion.insert(
                id: id,
                date: date,
                fatigue: fatigue,
                brainFog: brainFog,
                spasticityPain: spasticityPain,
                mobility: mobility,
                mood: mood,
                triggersJson: triggersJson,
                notes: notes,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SymptomCheckInsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SymptomCheckInsTable,
      SymptomCheckIn,
      $$SymptomCheckInsTableFilterComposer,
      $$SymptomCheckInsTableOrderingComposer,
      $$SymptomCheckInsTableAnnotationComposer,
      $$SymptomCheckInsTableCreateCompanionBuilder,
      $$SymptomCheckInsTableUpdateCompanionBuilder,
      (
        SymptomCheckIn,
        BaseReferences<_$AppDatabase, $SymptomCheckInsTable, SymptomCheckIn>,
      ),
      SymptomCheckIn,
      PrefetchHooks Function()
    >;
typedef $$FlareLogsTableCreateCompanionBuilder =
    FlareLogsCompanion Function({
      Value<int> id,
      required DateTime startDate,
      Value<DateTime?> endDate,
      required String symptoms,
      Value<int> severity,
      Value<String> treatmentNotes,
    });
typedef $$FlareLogsTableUpdateCompanionBuilder =
    FlareLogsCompanion Function({
      Value<int> id,
      Value<DateTime> startDate,
      Value<DateTime?> endDate,
      Value<String> symptoms,
      Value<int> severity,
      Value<String> treatmentNotes,
    });

class $$FlareLogsTableFilterComposer
    extends Composer<_$AppDatabase, $FlareLogsTable> {
  $$FlareLogsTableFilterComposer({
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

  ColumnFilters<DateTime> get startDate => $composableBuilder(
    column: $table.startDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get endDate => $composableBuilder(
    column: $table.endDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get symptoms => $composableBuilder(
    column: $table.symptoms,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get severity => $composableBuilder(
    column: $table.severity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get treatmentNotes => $composableBuilder(
    column: $table.treatmentNotes,
    builder: (column) => ColumnFilters(column),
  );
}

class $$FlareLogsTableOrderingComposer
    extends Composer<_$AppDatabase, $FlareLogsTable> {
  $$FlareLogsTableOrderingComposer({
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

  ColumnOrderings<DateTime> get startDate => $composableBuilder(
    column: $table.startDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get endDate => $composableBuilder(
    column: $table.endDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get symptoms => $composableBuilder(
    column: $table.symptoms,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get severity => $composableBuilder(
    column: $table.severity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get treatmentNotes => $composableBuilder(
    column: $table.treatmentNotes,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$FlareLogsTableAnnotationComposer
    extends Composer<_$AppDatabase, $FlareLogsTable> {
  $$FlareLogsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get startDate =>
      $composableBuilder(column: $table.startDate, builder: (column) => column);

  GeneratedColumn<DateTime> get endDate =>
      $composableBuilder(column: $table.endDate, builder: (column) => column);

  GeneratedColumn<String> get symptoms =>
      $composableBuilder(column: $table.symptoms, builder: (column) => column);

  GeneratedColumn<int> get severity =>
      $composableBuilder(column: $table.severity, builder: (column) => column);

  GeneratedColumn<String> get treatmentNotes => $composableBuilder(
    column: $table.treatmentNotes,
    builder: (column) => column,
  );
}

class $$FlareLogsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $FlareLogsTable,
          FlareLog,
          $$FlareLogsTableFilterComposer,
          $$FlareLogsTableOrderingComposer,
          $$FlareLogsTableAnnotationComposer,
          $$FlareLogsTableCreateCompanionBuilder,
          $$FlareLogsTableUpdateCompanionBuilder,
          (FlareLog, BaseReferences<_$AppDatabase, $FlareLogsTable, FlareLog>),
          FlareLog,
          PrefetchHooks Function()
        > {
  $$FlareLogsTableTableManager(_$AppDatabase db, $FlareLogsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FlareLogsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FlareLogsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FlareLogsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<DateTime> startDate = const Value.absent(),
                Value<DateTime?> endDate = const Value.absent(),
                Value<String> symptoms = const Value.absent(),
                Value<int> severity = const Value.absent(),
                Value<String> treatmentNotes = const Value.absent(),
              }) => FlareLogsCompanion(
                id: id,
                startDate: startDate,
                endDate: endDate,
                symptoms: symptoms,
                severity: severity,
                treatmentNotes: treatmentNotes,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required DateTime startDate,
                Value<DateTime?> endDate = const Value.absent(),
                required String symptoms,
                Value<int> severity = const Value.absent(),
                Value<String> treatmentNotes = const Value.absent(),
              }) => FlareLogsCompanion.insert(
                id: id,
                startDate: startDate,
                endDate: endDate,
                symptoms: symptoms,
                severity: severity,
                treatmentNotes: treatmentNotes,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$FlareLogsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $FlareLogsTable,
      FlareLog,
      $$FlareLogsTableFilterComposer,
      $$FlareLogsTableOrderingComposer,
      $$FlareLogsTableAnnotationComposer,
      $$FlareLogsTableCreateCompanionBuilder,
      $$FlareLogsTableUpdateCompanionBuilder,
      (FlareLog, BaseReferences<_$AppDatabase, $FlareLogsTable, FlareLog>),
      FlareLog,
      PrefetchHooks Function()
    >;
typedef $$PacingLogsTableCreateCompanionBuilder =
    PacingLogsCompanion Function({
      Value<int> id,
      required DateTime date,
      Value<int> spoonsUsed,
      Value<int> hydrationMl,
    });
typedef $$PacingLogsTableUpdateCompanionBuilder =
    PacingLogsCompanion Function({
      Value<int> id,
      Value<DateTime> date,
      Value<int> spoonsUsed,
      Value<int> hydrationMl,
    });

class $$PacingLogsTableFilterComposer
    extends Composer<_$AppDatabase, $PacingLogsTable> {
  $$PacingLogsTableFilterComposer({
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

  ColumnFilters<DateTime> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get spoonsUsed => $composableBuilder(
    column: $table.spoonsUsed,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get hydrationMl => $composableBuilder(
    column: $table.hydrationMl,
    builder: (column) => ColumnFilters(column),
  );
}

class $$PacingLogsTableOrderingComposer
    extends Composer<_$AppDatabase, $PacingLogsTable> {
  $$PacingLogsTableOrderingComposer({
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

  ColumnOrderings<DateTime> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get spoonsUsed => $composableBuilder(
    column: $table.spoonsUsed,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get hydrationMl => $composableBuilder(
    column: $table.hydrationMl,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PacingLogsTableAnnotationComposer
    extends Composer<_$AppDatabase, $PacingLogsTable> {
  $$PacingLogsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get date =>
      $composableBuilder(column: $table.date, builder: (column) => column);

  GeneratedColumn<int> get spoonsUsed => $composableBuilder(
    column: $table.spoonsUsed,
    builder: (column) => column,
  );

  GeneratedColumn<int> get hydrationMl => $composableBuilder(
    column: $table.hydrationMl,
    builder: (column) => column,
  );
}

class $$PacingLogsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PacingLogsTable,
          PacingLog,
          $$PacingLogsTableFilterComposer,
          $$PacingLogsTableOrderingComposer,
          $$PacingLogsTableAnnotationComposer,
          $$PacingLogsTableCreateCompanionBuilder,
          $$PacingLogsTableUpdateCompanionBuilder,
          (
            PacingLog,
            BaseReferences<_$AppDatabase, $PacingLogsTable, PacingLog>,
          ),
          PacingLog,
          PrefetchHooks Function()
        > {
  $$PacingLogsTableTableManager(_$AppDatabase db, $PacingLogsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PacingLogsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PacingLogsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PacingLogsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<DateTime> date = const Value.absent(),
                Value<int> spoonsUsed = const Value.absent(),
                Value<int> hydrationMl = const Value.absent(),
              }) => PacingLogsCompanion(
                id: id,
                date: date,
                spoonsUsed: spoonsUsed,
                hydrationMl: hydrationMl,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required DateTime date,
                Value<int> spoonsUsed = const Value.absent(),
                Value<int> hydrationMl = const Value.absent(),
              }) => PacingLogsCompanion.insert(
                id: id,
                date: date,
                spoonsUsed: spoonsUsed,
                hydrationMl: hydrationMl,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$PacingLogsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PacingLogsTable,
      PacingLog,
      $$PacingLogsTableFilterComposer,
      $$PacingLogsTableOrderingComposer,
      $$PacingLogsTableAnnotationComposer,
      $$PacingLogsTableCreateCompanionBuilder,
      $$PacingLogsTableUpdateCompanionBuilder,
      (PacingLog, BaseReferences<_$AppDatabase, $PacingLogsTable, PacingLog>),
      PacingLog,
      PrefetchHooks Function()
    >;
typedef $$HeatSettingsTableCreateCompanionBuilder =
    HeatSettingsCompanion Function({
      Value<int> id,
      Value<double> tempThresholdC,
      Value<double> apparentTempThresholdC,
      Value<bool> useGps,
      Value<String> savedCityName,
      Value<double> savedLat,
      Value<double> savedLon,
      Value<bool> alertsEnabled,
    });
typedef $$HeatSettingsTableUpdateCompanionBuilder =
    HeatSettingsCompanion Function({
      Value<int> id,
      Value<double> tempThresholdC,
      Value<double> apparentTempThresholdC,
      Value<bool> useGps,
      Value<String> savedCityName,
      Value<double> savedLat,
      Value<double> savedLon,
      Value<bool> alertsEnabled,
    });

class $$HeatSettingsTableFilterComposer
    extends Composer<_$AppDatabase, $HeatSettingsTable> {
  $$HeatSettingsTableFilterComposer({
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

  ColumnFilters<double> get tempThresholdC => $composableBuilder(
    column: $table.tempThresholdC,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get apparentTempThresholdC => $composableBuilder(
    column: $table.apparentTempThresholdC,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get useGps => $composableBuilder(
    column: $table.useGps,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get savedCityName => $composableBuilder(
    column: $table.savedCityName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get savedLat => $composableBuilder(
    column: $table.savedLat,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get savedLon => $composableBuilder(
    column: $table.savedLon,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get alertsEnabled => $composableBuilder(
    column: $table.alertsEnabled,
    builder: (column) => ColumnFilters(column),
  );
}

class $$HeatSettingsTableOrderingComposer
    extends Composer<_$AppDatabase, $HeatSettingsTable> {
  $$HeatSettingsTableOrderingComposer({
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

  ColumnOrderings<double> get tempThresholdC => $composableBuilder(
    column: $table.tempThresholdC,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get apparentTempThresholdC => $composableBuilder(
    column: $table.apparentTempThresholdC,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get useGps => $composableBuilder(
    column: $table.useGps,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get savedCityName => $composableBuilder(
    column: $table.savedCityName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get savedLat => $composableBuilder(
    column: $table.savedLat,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get savedLon => $composableBuilder(
    column: $table.savedLon,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get alertsEnabled => $composableBuilder(
    column: $table.alertsEnabled,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$HeatSettingsTableAnnotationComposer
    extends Composer<_$AppDatabase, $HeatSettingsTable> {
  $$HeatSettingsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<double> get tempThresholdC => $composableBuilder(
    column: $table.tempThresholdC,
    builder: (column) => column,
  );

  GeneratedColumn<double> get apparentTempThresholdC => $composableBuilder(
    column: $table.apparentTempThresholdC,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get useGps =>
      $composableBuilder(column: $table.useGps, builder: (column) => column);

  GeneratedColumn<String> get savedCityName => $composableBuilder(
    column: $table.savedCityName,
    builder: (column) => column,
  );

  GeneratedColumn<double> get savedLat =>
      $composableBuilder(column: $table.savedLat, builder: (column) => column);

  GeneratedColumn<double> get savedLon =>
      $composableBuilder(column: $table.savedLon, builder: (column) => column);

  GeneratedColumn<bool> get alertsEnabled => $composableBuilder(
    column: $table.alertsEnabled,
    builder: (column) => column,
  );
}

class $$HeatSettingsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $HeatSettingsTable,
          HeatSetting,
          $$HeatSettingsTableFilterComposer,
          $$HeatSettingsTableOrderingComposer,
          $$HeatSettingsTableAnnotationComposer,
          $$HeatSettingsTableCreateCompanionBuilder,
          $$HeatSettingsTableUpdateCompanionBuilder,
          (
            HeatSetting,
            BaseReferences<_$AppDatabase, $HeatSettingsTable, HeatSetting>,
          ),
          HeatSetting,
          PrefetchHooks Function()
        > {
  $$HeatSettingsTableTableManager(_$AppDatabase db, $HeatSettingsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$HeatSettingsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$HeatSettingsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$HeatSettingsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<double> tempThresholdC = const Value.absent(),
                Value<double> apparentTempThresholdC = const Value.absent(),
                Value<bool> useGps = const Value.absent(),
                Value<String> savedCityName = const Value.absent(),
                Value<double> savedLat = const Value.absent(),
                Value<double> savedLon = const Value.absent(),
                Value<bool> alertsEnabled = const Value.absent(),
              }) => HeatSettingsCompanion(
                id: id,
                tempThresholdC: tempThresholdC,
                apparentTempThresholdC: apparentTempThresholdC,
                useGps: useGps,
                savedCityName: savedCityName,
                savedLat: savedLat,
                savedLon: savedLon,
                alertsEnabled: alertsEnabled,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<double> tempThresholdC = const Value.absent(),
                Value<double> apparentTempThresholdC = const Value.absent(),
                Value<bool> useGps = const Value.absent(),
                Value<String> savedCityName = const Value.absent(),
                Value<double> savedLat = const Value.absent(),
                Value<double> savedLon = const Value.absent(),
                Value<bool> alertsEnabled = const Value.absent(),
              }) => HeatSettingsCompanion.insert(
                id: id,
                tempThresholdC: tempThresholdC,
                apparentTempThresholdC: apparentTempThresholdC,
                useGps: useGps,
                savedCityName: savedCityName,
                savedLat: savedLat,
                savedLon: savedLon,
                alertsEnabled: alertsEnabled,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$HeatSettingsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $HeatSettingsTable,
      HeatSetting,
      $$HeatSettingsTableFilterComposer,
      $$HeatSettingsTableOrderingComposer,
      $$HeatSettingsTableAnnotationComposer,
      $$HeatSettingsTableCreateCompanionBuilder,
      $$HeatSettingsTableUpdateCompanionBuilder,
      (
        HeatSetting,
        BaseReferences<_$AppDatabase, $HeatSettingsTable, HeatSetting>,
      ),
      HeatSetting,
      PrefetchHooks Function()
    >;
typedef $$VaultDocumentsTableCreateCompanionBuilder =
    VaultDocumentsCompanion Function({
      Value<int> id,
      required String title,
      required String category,
      required String localPath,
      required DateTime documentDate,
      Value<String> notes,
    });
typedef $$VaultDocumentsTableUpdateCompanionBuilder =
    VaultDocumentsCompanion Function({
      Value<int> id,
      Value<String> title,
      Value<String> category,
      Value<String> localPath,
      Value<DateTime> documentDate,
      Value<String> notes,
    });

class $$VaultDocumentsTableFilterComposer
    extends Composer<_$AppDatabase, $VaultDocumentsTable> {
  $$VaultDocumentsTableFilterComposer({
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

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get localPath => $composableBuilder(
    column: $table.localPath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get documentDate => $composableBuilder(
    column: $table.documentDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );
}

class $$VaultDocumentsTableOrderingComposer
    extends Composer<_$AppDatabase, $VaultDocumentsTable> {
  $$VaultDocumentsTableOrderingComposer({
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

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get localPath => $composableBuilder(
    column: $table.localPath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get documentDate => $composableBuilder(
    column: $table.documentDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$VaultDocumentsTableAnnotationComposer
    extends Composer<_$AppDatabase, $VaultDocumentsTable> {
  $$VaultDocumentsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<String> get localPath =>
      $composableBuilder(column: $table.localPath, builder: (column) => column);

  GeneratedColumn<DateTime> get documentDate => $composableBuilder(
    column: $table.documentDate,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);
}

class $$VaultDocumentsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $VaultDocumentsTable,
          VaultDocument,
          $$VaultDocumentsTableFilterComposer,
          $$VaultDocumentsTableOrderingComposer,
          $$VaultDocumentsTableAnnotationComposer,
          $$VaultDocumentsTableCreateCompanionBuilder,
          $$VaultDocumentsTableUpdateCompanionBuilder,
          (
            VaultDocument,
            BaseReferences<_$AppDatabase, $VaultDocumentsTable, VaultDocument>,
          ),
          VaultDocument,
          PrefetchHooks Function()
        > {
  $$VaultDocumentsTableTableManager(
    _$AppDatabase db,
    $VaultDocumentsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$VaultDocumentsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$VaultDocumentsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$VaultDocumentsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> category = const Value.absent(),
                Value<String> localPath = const Value.absent(),
                Value<DateTime> documentDate = const Value.absent(),
                Value<String> notes = const Value.absent(),
              }) => VaultDocumentsCompanion(
                id: id,
                title: title,
                category: category,
                localPath: localPath,
                documentDate: documentDate,
                notes: notes,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String title,
                required String category,
                required String localPath,
                required DateTime documentDate,
                Value<String> notes = const Value.absent(),
              }) => VaultDocumentsCompanion.insert(
                id: id,
                title: title,
                category: category,
                localPath: localPath,
                documentDate: documentDate,
                notes: notes,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$VaultDocumentsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $VaultDocumentsTable,
      VaultDocument,
      $$VaultDocumentsTableFilterComposer,
      $$VaultDocumentsTableOrderingComposer,
      $$VaultDocumentsTableAnnotationComposer,
      $$VaultDocumentsTableCreateCompanionBuilder,
      $$VaultDocumentsTableUpdateCompanionBuilder,
      (
        VaultDocument,
        BaseReferences<_$AppDatabase, $VaultDocumentsTable, VaultDocument>,
      ),
      VaultDocument,
      PrefetchHooks Function()
    >;
typedef $$AppointmentsTableCreateCompanionBuilder =
    AppointmentsCompanion Function({
      Value<int> id,
      required String title,
      required String type,
      required DateTime dateTimeAt,
      Value<String> location,
      Value<int> reminderHoursBefore,
      Value<String> notes,
    });
typedef $$AppointmentsTableUpdateCompanionBuilder =
    AppointmentsCompanion Function({
      Value<int> id,
      Value<String> title,
      Value<String> type,
      Value<DateTime> dateTimeAt,
      Value<String> location,
      Value<int> reminderHoursBefore,
      Value<String> notes,
    });

class $$AppointmentsTableFilterComposer
    extends Composer<_$AppDatabase, $AppointmentsTable> {
  $$AppointmentsTableFilterComposer({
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

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get dateTimeAt => $composableBuilder(
    column: $table.dateTimeAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get location => $composableBuilder(
    column: $table.location,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get reminderHoursBefore => $composableBuilder(
    column: $table.reminderHoursBefore,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AppointmentsTableOrderingComposer
    extends Composer<_$AppDatabase, $AppointmentsTable> {
  $$AppointmentsTableOrderingComposer({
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

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get dateTimeAt => $composableBuilder(
    column: $table.dateTimeAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get location => $composableBuilder(
    column: $table.location,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get reminderHoursBefore => $composableBuilder(
    column: $table.reminderHoursBefore,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AppointmentsTableAnnotationComposer
    extends Composer<_$AppDatabase, $AppointmentsTable> {
  $$AppointmentsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<DateTime> get dateTimeAt => $composableBuilder(
    column: $table.dateTimeAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get location =>
      $composableBuilder(column: $table.location, builder: (column) => column);

  GeneratedColumn<int> get reminderHoursBefore => $composableBuilder(
    column: $table.reminderHoursBefore,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);
}

class $$AppointmentsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AppointmentsTable,
          Appointment,
          $$AppointmentsTableFilterComposer,
          $$AppointmentsTableOrderingComposer,
          $$AppointmentsTableAnnotationComposer,
          $$AppointmentsTableCreateCompanionBuilder,
          $$AppointmentsTableUpdateCompanionBuilder,
          (
            Appointment,
            BaseReferences<_$AppDatabase, $AppointmentsTable, Appointment>,
          ),
          Appointment,
          PrefetchHooks Function()
        > {
  $$AppointmentsTableTableManager(_$AppDatabase db, $AppointmentsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AppointmentsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AppointmentsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AppointmentsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> type = const Value.absent(),
                Value<DateTime> dateTimeAt = const Value.absent(),
                Value<String> location = const Value.absent(),
                Value<int> reminderHoursBefore = const Value.absent(),
                Value<String> notes = const Value.absent(),
              }) => AppointmentsCompanion(
                id: id,
                title: title,
                type: type,
                dateTimeAt: dateTimeAt,
                location: location,
                reminderHoursBefore: reminderHoursBefore,
                notes: notes,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String title,
                required String type,
                required DateTime dateTimeAt,
                Value<String> location = const Value.absent(),
                Value<int> reminderHoursBefore = const Value.absent(),
                Value<String> notes = const Value.absent(),
              }) => AppointmentsCompanion.insert(
                id: id,
                title: title,
                type: type,
                dateTimeAt: dateTimeAt,
                location: location,
                reminderHoursBefore: reminderHoursBefore,
                notes: notes,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AppointmentsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AppointmentsTable,
      Appointment,
      $$AppointmentsTableFilterComposer,
      $$AppointmentsTableOrderingComposer,
      $$AppointmentsTableAnnotationComposer,
      $$AppointmentsTableCreateCompanionBuilder,
      $$AppointmentsTableUpdateCompanionBuilder,
      (
        Appointment,
        BaseReferences<_$AppDatabase, $AppointmentsTable, Appointment>,
      ),
      Appointment,
      PrefetchHooks Function()
    >;
typedef $$PersonalResourcesTableCreateCompanionBuilder =
    PersonalResourcesCompanion Function({
      Value<int> id,
      required String title,
      Value<String> category,
      Value<String> url,
      Value<String> phone,
      Value<String> notes,
    });
typedef $$PersonalResourcesTableUpdateCompanionBuilder =
    PersonalResourcesCompanion Function({
      Value<int> id,
      Value<String> title,
      Value<String> category,
      Value<String> url,
      Value<String> phone,
      Value<String> notes,
    });

class $$PersonalResourcesTableFilterComposer
    extends Composer<_$AppDatabase, $PersonalResourcesTable> {
  $$PersonalResourcesTableFilterComposer({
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

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get url => $composableBuilder(
    column: $table.url,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get phone => $composableBuilder(
    column: $table.phone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );
}

class $$PersonalResourcesTableOrderingComposer
    extends Composer<_$AppDatabase, $PersonalResourcesTable> {
  $$PersonalResourcesTableOrderingComposer({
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

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get url => $composableBuilder(
    column: $table.url,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get phone => $composableBuilder(
    column: $table.phone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PersonalResourcesTableAnnotationComposer
    extends Composer<_$AppDatabase, $PersonalResourcesTable> {
  $$PersonalResourcesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<String> get url =>
      $composableBuilder(column: $table.url, builder: (column) => column);

  GeneratedColumn<String> get phone =>
      $composableBuilder(column: $table.phone, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);
}

class $$PersonalResourcesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PersonalResourcesTable,
          PersonalResource,
          $$PersonalResourcesTableFilterComposer,
          $$PersonalResourcesTableOrderingComposer,
          $$PersonalResourcesTableAnnotationComposer,
          $$PersonalResourcesTableCreateCompanionBuilder,
          $$PersonalResourcesTableUpdateCompanionBuilder,
          (
            PersonalResource,
            BaseReferences<
              _$AppDatabase,
              $PersonalResourcesTable,
              PersonalResource
            >,
          ),
          PersonalResource,
          PrefetchHooks Function()
        > {
  $$PersonalResourcesTableTableManager(
    _$AppDatabase db,
    $PersonalResourcesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PersonalResourcesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PersonalResourcesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PersonalResourcesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> category = const Value.absent(),
                Value<String> url = const Value.absent(),
                Value<String> phone = const Value.absent(),
                Value<String> notes = const Value.absent(),
              }) => PersonalResourcesCompanion(
                id: id,
                title: title,
                category: category,
                url: url,
                phone: phone,
                notes: notes,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String title,
                Value<String> category = const Value.absent(),
                Value<String> url = const Value.absent(),
                Value<String> phone = const Value.absent(),
                Value<String> notes = const Value.absent(),
              }) => PersonalResourcesCompanion.insert(
                id: id,
                title: title,
                category: category,
                url: url,
                phone: phone,
                notes: notes,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$PersonalResourcesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PersonalResourcesTable,
      PersonalResource,
      $$PersonalResourcesTableFilterComposer,
      $$PersonalResourcesTableOrderingComposer,
      $$PersonalResourcesTableAnnotationComposer,
      $$PersonalResourcesTableCreateCompanionBuilder,
      $$PersonalResourcesTableUpdateCompanionBuilder,
      (
        PersonalResource,
        BaseReferences<
          _$AppDatabase,
          $PersonalResourcesTable,
          PersonalResource
        >,
      ),
      PersonalResource,
      PrefetchHooks Function()
    >;
typedef $$ExerciseLogsTableCreateCompanionBuilder =
    ExerciseLogsCompanion Function({
      Value<int> id,
      required DateTime completedAt,
      required String title,
      Value<String> category,
      required int durationMinutes,
      Value<int> effortLevel,
      Value<int> spoonsUsed,
      Value<String> notes,
    });
typedef $$ExerciseLogsTableUpdateCompanionBuilder =
    ExerciseLogsCompanion Function({
      Value<int> id,
      Value<DateTime> completedAt,
      Value<String> title,
      Value<String> category,
      Value<int> durationMinutes,
      Value<int> effortLevel,
      Value<int> spoonsUsed,
      Value<String> notes,
    });

class $$ExerciseLogsTableFilterComposer
    extends Composer<_$AppDatabase, $ExerciseLogsTable> {
  $$ExerciseLogsTableFilterComposer({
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

  ColumnFilters<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get durationMinutes => $composableBuilder(
    column: $table.durationMinutes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get effortLevel => $composableBuilder(
    column: $table.effortLevel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get spoonsUsed => $composableBuilder(
    column: $table.spoonsUsed,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ExerciseLogsTableOrderingComposer
    extends Composer<_$AppDatabase, $ExerciseLogsTable> {
  $$ExerciseLogsTableOrderingComposer({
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

  ColumnOrderings<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get durationMinutes => $composableBuilder(
    column: $table.durationMinutes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get effortLevel => $composableBuilder(
    column: $table.effortLevel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get spoonsUsed => $composableBuilder(
    column: $table.spoonsUsed,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ExerciseLogsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ExerciseLogsTable> {
  $$ExerciseLogsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<int> get durationMinutes => $composableBuilder(
    column: $table.durationMinutes,
    builder: (column) => column,
  );

  GeneratedColumn<int> get effortLevel => $composableBuilder(
    column: $table.effortLevel,
    builder: (column) => column,
  );

  GeneratedColumn<int> get spoonsUsed => $composableBuilder(
    column: $table.spoonsUsed,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);
}

class $$ExerciseLogsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ExerciseLogsTable,
          ExerciseLog,
          $$ExerciseLogsTableFilterComposer,
          $$ExerciseLogsTableOrderingComposer,
          $$ExerciseLogsTableAnnotationComposer,
          $$ExerciseLogsTableCreateCompanionBuilder,
          $$ExerciseLogsTableUpdateCompanionBuilder,
          (
            ExerciseLog,
            BaseReferences<_$AppDatabase, $ExerciseLogsTable, ExerciseLog>,
          ),
          ExerciseLog,
          PrefetchHooks Function()
        > {
  $$ExerciseLogsTableTableManager(_$AppDatabase db, $ExerciseLogsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ExerciseLogsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ExerciseLogsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ExerciseLogsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<DateTime> completedAt = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> category = const Value.absent(),
                Value<int> durationMinutes = const Value.absent(),
                Value<int> effortLevel = const Value.absent(),
                Value<int> spoonsUsed = const Value.absent(),
                Value<String> notes = const Value.absent(),
              }) => ExerciseLogsCompanion(
                id: id,
                completedAt: completedAt,
                title: title,
                category: category,
                durationMinutes: durationMinutes,
                effortLevel: effortLevel,
                spoonsUsed: spoonsUsed,
                notes: notes,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required DateTime completedAt,
                required String title,
                Value<String> category = const Value.absent(),
                required int durationMinutes,
                Value<int> effortLevel = const Value.absent(),
                Value<int> spoonsUsed = const Value.absent(),
                Value<String> notes = const Value.absent(),
              }) => ExerciseLogsCompanion.insert(
                id: id,
                completedAt: completedAt,
                title: title,
                category: category,
                durationMinutes: durationMinutes,
                effortLevel: effortLevel,
                spoonsUsed: spoonsUsed,
                notes: notes,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ExerciseLogsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ExerciseLogsTable,
      ExerciseLog,
      $$ExerciseLogsTableFilterComposer,
      $$ExerciseLogsTableOrderingComposer,
      $$ExerciseLogsTableAnnotationComposer,
      $$ExerciseLogsTableCreateCompanionBuilder,
      $$ExerciseLogsTableUpdateCompanionBuilder,
      (
        ExerciseLog,
        BaseReferences<_$AppDatabase, $ExerciseLogsTable, ExerciseLog>,
      ),
      ExerciseLog,
      PrefetchHooks Function()
    >;
typedef $$CognitiveTestsTableCreateCompanionBuilder =
    CognitiveTestsCompanion Function({
      Value<int> id,
      required DateTime completedAt,
      Value<String> testType,
      required int score,
      required int totalAttempts,
      required int durationSeconds,
      Value<int> avgReactionMs,
      Value<int?> pdqScore,
      Value<bool> isBaseline,
      Value<String> notes,
    });
typedef $$CognitiveTestsTableUpdateCompanionBuilder =
    CognitiveTestsCompanion Function({
      Value<int> id,
      Value<DateTime> completedAt,
      Value<String> testType,
      Value<int> score,
      Value<int> totalAttempts,
      Value<int> durationSeconds,
      Value<int> avgReactionMs,
      Value<int?> pdqScore,
      Value<bool> isBaseline,
      Value<String> notes,
    });

class $$CognitiveTestsTableFilterComposer
    extends Composer<_$AppDatabase, $CognitiveTestsTable> {
  $$CognitiveTestsTableFilterComposer({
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

  ColumnFilters<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get testType => $composableBuilder(
    column: $table.testType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get score => $composableBuilder(
    column: $table.score,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get totalAttempts => $composableBuilder(
    column: $table.totalAttempts,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get durationSeconds => $composableBuilder(
    column: $table.durationSeconds,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get avgReactionMs => $composableBuilder(
    column: $table.avgReactionMs,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get pdqScore => $composableBuilder(
    column: $table.pdqScore,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isBaseline => $composableBuilder(
    column: $table.isBaseline,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CognitiveTestsTableOrderingComposer
    extends Composer<_$AppDatabase, $CognitiveTestsTable> {
  $$CognitiveTestsTableOrderingComposer({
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

  ColumnOrderings<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get testType => $composableBuilder(
    column: $table.testType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get score => $composableBuilder(
    column: $table.score,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get totalAttempts => $composableBuilder(
    column: $table.totalAttempts,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get durationSeconds => $composableBuilder(
    column: $table.durationSeconds,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get avgReactionMs => $composableBuilder(
    column: $table.avgReactionMs,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get pdqScore => $composableBuilder(
    column: $table.pdqScore,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isBaseline => $composableBuilder(
    column: $table.isBaseline,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CognitiveTestsTableAnnotationComposer
    extends Composer<_$AppDatabase, $CognitiveTestsTable> {
  $$CognitiveTestsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get testType =>
      $composableBuilder(column: $table.testType, builder: (column) => column);

  GeneratedColumn<int> get score =>
      $composableBuilder(column: $table.score, builder: (column) => column);

  GeneratedColumn<int> get totalAttempts => $composableBuilder(
    column: $table.totalAttempts,
    builder: (column) => column,
  );

  GeneratedColumn<int> get durationSeconds => $composableBuilder(
    column: $table.durationSeconds,
    builder: (column) => column,
  );

  GeneratedColumn<int> get avgReactionMs => $composableBuilder(
    column: $table.avgReactionMs,
    builder: (column) => column,
  );

  GeneratedColumn<int> get pdqScore =>
      $composableBuilder(column: $table.pdqScore, builder: (column) => column);

  GeneratedColumn<bool> get isBaseline => $composableBuilder(
    column: $table.isBaseline,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);
}

class $$CognitiveTestsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CognitiveTestsTable,
          CognitiveTest,
          $$CognitiveTestsTableFilterComposer,
          $$CognitiveTestsTableOrderingComposer,
          $$CognitiveTestsTableAnnotationComposer,
          $$CognitiveTestsTableCreateCompanionBuilder,
          $$CognitiveTestsTableUpdateCompanionBuilder,
          (
            CognitiveTest,
            BaseReferences<_$AppDatabase, $CognitiveTestsTable, CognitiveTest>,
          ),
          CognitiveTest,
          PrefetchHooks Function()
        > {
  $$CognitiveTestsTableTableManager(
    _$AppDatabase db,
    $CognitiveTestsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CognitiveTestsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CognitiveTestsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CognitiveTestsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<DateTime> completedAt = const Value.absent(),
                Value<String> testType = const Value.absent(),
                Value<int> score = const Value.absent(),
                Value<int> totalAttempts = const Value.absent(),
                Value<int> durationSeconds = const Value.absent(),
                Value<int> avgReactionMs = const Value.absent(),
                Value<int?> pdqScore = const Value.absent(),
                Value<bool> isBaseline = const Value.absent(),
                Value<String> notes = const Value.absent(),
              }) => CognitiveTestsCompanion(
                id: id,
                completedAt: completedAt,
                testType: testType,
                score: score,
                totalAttempts: totalAttempts,
                durationSeconds: durationSeconds,
                avgReactionMs: avgReactionMs,
                pdqScore: pdqScore,
                isBaseline: isBaseline,
                notes: notes,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required DateTime completedAt,
                Value<String> testType = const Value.absent(),
                required int score,
                required int totalAttempts,
                required int durationSeconds,
                Value<int> avgReactionMs = const Value.absent(),
                Value<int?> pdqScore = const Value.absent(),
                Value<bool> isBaseline = const Value.absent(),
                Value<String> notes = const Value.absent(),
              }) => CognitiveTestsCompanion.insert(
                id: id,
                completedAt: completedAt,
                testType: testType,
                score: score,
                totalAttempts: totalAttempts,
                durationSeconds: durationSeconds,
                avgReactionMs: avgReactionMs,
                pdqScore: pdqScore,
                isBaseline: isBaseline,
                notes: notes,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CognitiveTestsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CognitiveTestsTable,
      CognitiveTest,
      $$CognitiveTestsTableFilterComposer,
      $$CognitiveTestsTableOrderingComposer,
      $$CognitiveTestsTableAnnotationComposer,
      $$CognitiveTestsTableCreateCompanionBuilder,
      $$CognitiveTestsTableUpdateCompanionBuilder,
      (
        CognitiveTest,
        BaseReferences<_$AppDatabase, $CognitiveTestsTable, CognitiveTest>,
      ),
      CognitiveTest,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$HealthProfilesTableTableManager get healthProfiles =>
      $$HealthProfilesTableTableManager(_db, _db.healthProfiles);
  $$CareTeamMembersTableTableManager get careTeamMembers =>
      $$CareTeamMembersTableTableManager(_db, _db.careTeamMembers);
  $$MedicationsTableTableManager get medications =>
      $$MedicationsTableTableManager(_db, _db.medications);
  $$MedicationLogsTableTableManager get medicationLogs =>
      $$MedicationLogsTableTableManager(_db, _db.medicationLogs);
  $$SymptomCheckInsTableTableManager get symptomCheckIns =>
      $$SymptomCheckInsTableTableManager(_db, _db.symptomCheckIns);
  $$FlareLogsTableTableManager get flareLogs =>
      $$FlareLogsTableTableManager(_db, _db.flareLogs);
  $$PacingLogsTableTableManager get pacingLogs =>
      $$PacingLogsTableTableManager(_db, _db.pacingLogs);
  $$HeatSettingsTableTableManager get heatSettings =>
      $$HeatSettingsTableTableManager(_db, _db.heatSettings);
  $$VaultDocumentsTableTableManager get vaultDocuments =>
      $$VaultDocumentsTableTableManager(_db, _db.vaultDocuments);
  $$AppointmentsTableTableManager get appointments =>
      $$AppointmentsTableTableManager(_db, _db.appointments);
  $$PersonalResourcesTableTableManager get personalResources =>
      $$PersonalResourcesTableTableManager(_db, _db.personalResources);
  $$ExerciseLogsTableTableManager get exerciseLogs =>
      $$ExerciseLogsTableTableManager(_db, _db.exerciseLogs);
  $$CognitiveTestsTableTableManager get cognitiveTests =>
      $$CognitiveTestsTableTableManager(_db, _db.cognitiveTests);
}
