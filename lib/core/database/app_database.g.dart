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
  static const VerificationMeta _helpersJsonMeta = const VerificationMeta(
    'helpersJson',
  );
  @override
  late final GeneratedColumn<String> helpersJson = GeneratedColumn<String>(
    'helpers_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  static const VerificationMeta _barriersJsonMeta = const VerificationMeta(
    'barriersJson',
  );
  @override
  late final GeneratedColumn<String> barriersJson = GeneratedColumn<String>(
    'barriers_json',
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
    helpersJson,
    barriersJson,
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
    if (data.containsKey('helpers_json')) {
      context.handle(
        _helpersJsonMeta,
        helpersJson.isAcceptableOrUnknown(
          data['helpers_json']!,
          _helpersJsonMeta,
        ),
      );
    }
    if (data.containsKey('barriers_json')) {
      context.handle(
        _barriersJsonMeta,
        barriersJson.isAcceptableOrUnknown(
          data['barriers_json']!,
          _barriersJsonMeta,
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
      helpersJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}helpers_json'],
      )!,
      barriersJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}barriers_json'],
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
  final String helpersJson;
  final String barriersJson;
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
    required this.helpersJson,
    required this.barriersJson,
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
    map['helpers_json'] = Variable<String>(helpersJson);
    map['barriers_json'] = Variable<String>(barriersJson);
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
      helpersJson: Value(helpersJson),
      barriersJson: Value(barriersJson),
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
      helpersJson: serializer.fromJson<String>(json['helpersJson']),
      barriersJson: serializer.fromJson<String>(json['barriersJson']),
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
      'helpersJson': serializer.toJson<String>(helpersJson),
      'barriersJson': serializer.toJson<String>(barriersJson),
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
    String? helpersJson,
    String? barriersJson,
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
    helpersJson: helpersJson ?? this.helpersJson,
    barriersJson: barriersJson ?? this.barriersJson,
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
      helpersJson: data.helpersJson.present
          ? data.helpersJson.value
          : this.helpersJson,
      barriersJson: data.barriersJson.present
          ? data.barriersJson.value
          : this.barriersJson,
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
          ..write('helpersJson: $helpersJson, ')
          ..write('barriersJson: $barriersJson, ')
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
    helpersJson,
    barriersJson,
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
          other.helpersJson == this.helpersJson &&
          other.barriersJson == this.barriersJson &&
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
  final Value<String> helpersJson;
  final Value<String> barriersJson;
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
    this.helpersJson = const Value.absent(),
    this.barriersJson = const Value.absent(),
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
    this.helpersJson = const Value.absent(),
    this.barriersJson = const Value.absent(),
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
    Expression<String>? helpersJson,
    Expression<String>? barriersJson,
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
      if (helpersJson != null) 'helpers_json': helpersJson,
      if (barriersJson != null) 'barriers_json': barriersJson,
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
    Value<String>? helpersJson,
    Value<String>? barriersJson,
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
      helpersJson: helpersJson ?? this.helpersJson,
      barriersJson: barriersJson ?? this.barriersJson,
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
    if (helpersJson.present) {
      map['helpers_json'] = Variable<String>(helpersJson.value);
    }
    if (barriersJson.present) {
      map['barriers_json'] = Variable<String>(barriersJson.value);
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
          ..write('helpersJson: $helpersJson, ')
          ..write('barriersJson: $barriersJson, ')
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

class $CompanionProfilesTable extends CompanionProfiles
    with TableInfo<$CompanionProfilesTable, CompanionProfile> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CompanionProfilesTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _petNameMeta = const VerificationMeta(
    'petName',
  );
  @override
  late final GeneratedColumn<String> petName = GeneratedColumn<String>(
    'pet_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('Mochi'),
  );
  static const VerificationMeta _petSpeciesMeta = const VerificationMeta(
    'petSpecies',
  );
  @override
  late final GeneratedColumn<String> petSpecies = GeneratedColumn<String>(
    'pet_species',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('fox'),
  );
  static const VerificationMeta _petColorMeta = const VerificationMeta(
    'petColor',
  );
  @override
  late final GeneratedColumn<String> petColor = GeneratedColumn<String>(
    'pet_color',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('classic'),
  );
  static const VerificationMeta _petHatMeta = const VerificationMeta('petHat');
  @override
  late final GeneratedColumn<String> petHat = GeneratedColumn<String>(
    'pet_hat',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('none'),
  );
  static const VerificationMeta _petGlassesMeta = const VerificationMeta(
    'petGlasses',
  );
  @override
  late final GeneratedColumn<String> petGlasses = GeneratedColumn<String>(
    'pet_glasses',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('none'),
  );
  static const VerificationMeta _petAccessoryMeta = const VerificationMeta(
    'petAccessory',
  );
  @override
  late final GeneratedColumn<String> petAccessory = GeneratedColumn<String>(
    'pet_accessory',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('none'),
  );
  static const VerificationMeta _petBackdropMeta = const VerificationMeta(
    'petBackdrop',
  );
  @override
  late final GeneratedColumn<String> petBackdrop = GeneratedColumn<String>(
    'pet_backdrop',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('meadow'),
  );
  static const VerificationMeta _xpMeta = const VerificationMeta('xp');
  @override
  late final GeneratedColumn<int> xp = GeneratedColumn<int>(
    'xp',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _treatsMeta = const VerificationMeta('treats');
  @override
  late final GeneratedColumn<int> treats = GeneratedColumn<int>(
    'treats',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(3),
  );
  static const VerificationMeta _happinessMeta = const VerificationMeta(
    'happiness',
  );
  @override
  late final GeneratedColumn<int> happiness = GeneratedColumn<int>(
    'happiness',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(75),
  );
  static const VerificationMeta _calmEnergyMeta = const VerificationMeta(
    'calmEnergy',
  );
  @override
  late final GeneratedColumn<int> calmEnergy = GeneratedColumn<int>(
    'calm_energy',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(80),
  );
  static const VerificationMeta _flareShieldsMeta = const VerificationMeta(
    'flareShields',
  );
  @override
  late final GeneratedColumn<int> flareShields = GeneratedColumn<int>(
    'flare_shields',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(2),
  );
  static const VerificationMeta _flareCareActiveMeta = const VerificationMeta(
    'flareCareActive',
  );
  @override
  late final GeneratedColumn<bool> flareCareActive = GeneratedColumn<bool>(
    'flare_care_active',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("flare_care_active" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _dailyPetXpEarnedMeta = const VerificationMeta(
    'dailyPetXpEarned',
  );
  @override
  late final GeneratedColumn<int> dailyPetXpEarned = GeneratedColumn<int>(
    'daily_pet_xp_earned',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _lastPetXpDateMeta = const VerificationMeta(
    'lastPetXpDate',
  );
  @override
  late final GeneratedColumn<String> lastPetXpDate = GeneratedColumn<String>(
    'last_pet_xp_date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _dailyCozySleepCountMeta =
      const VerificationMeta('dailyCozySleepCount');
  @override
  late final GeneratedColumn<int> dailyCozySleepCount = GeneratedColumn<int>(
    'daily_cozy_sleep_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _lastCozySleepDateMeta = const VerificationMeta(
    'lastCozySleepDate',
  );
  @override
  late final GeneratedColumn<String> lastCozySleepDate =
      GeneratedColumn<String>(
        'last_cozy_sleep_date',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant(''),
      );
  static const VerificationMeta _lastCozySleepAtMeta = const VerificationMeta(
    'lastCozySleepAt',
  );
  @override
  late final GeneratedColumn<DateTime> lastCozySleepAt =
      GeneratedColumn<DateTime>(
        'last_cozy_sleep_at',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _dailySideQuestXpEarnedMeta =
      const VerificationMeta('dailySideQuestXpEarned');
  @override
  late final GeneratedColumn<int> dailySideQuestXpEarned = GeneratedColumn<int>(
    'daily_side_quest_xp_earned',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _dailySideQuestTreatsEarnedMeta =
      const VerificationMeta('dailySideQuestTreatsEarned');
  @override
  late final GeneratedColumn<int> dailySideQuestTreatsEarned =
      GeneratedColumn<int>(
        'daily_side_quest_treats_earned',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: false,
        defaultValue: const Constant(0),
      );
  static const VerificationMeta _lastSideQuestDateMeta = const VerificationMeta(
    'lastSideQuestDate',
  );
  @override
  late final GeneratedColumn<String> lastSideQuestDate =
      GeneratedColumn<String>(
        'last_side_quest_date',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant(''),
      );
  static const VerificationMeta _weeklyMissionRerollsUsedMeta =
      const VerificationMeta('weeklyMissionRerollsUsed');
  @override
  late final GeneratedColumn<int> weeklyMissionRerollsUsed =
      GeneratedColumn<int>(
        'weekly_mission_rerolls_used',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: false,
        defaultValue: const Constant(0),
      );
  static const VerificationMeta _lastMissionRerollWeekMeta =
      const VerificationMeta('lastMissionRerollWeek');
  @override
  late final GeneratedColumn<String> lastMissionRerollWeek =
      GeneratedColumn<String>(
        'last_mission_reroll_week',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant(''),
      );
  static const VerificationMeta _lastInteractedAtMeta = const VerificationMeta(
    'lastInteractedAt',
  );
  @override
  late final GeneratedColumn<DateTime> lastInteractedAt =
      GeneratedColumn<DateTime>(
        'last_interacted_at',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    petName,
    petSpecies,
    petColor,
    petHat,
    petGlasses,
    petAccessory,
    petBackdrop,
    xp,
    treats,
    happiness,
    calmEnergy,
    flareShields,
    flareCareActive,
    dailyPetXpEarned,
    lastPetXpDate,
    dailyCozySleepCount,
    lastCozySleepDate,
    lastCozySleepAt,
    dailySideQuestXpEarned,
    dailySideQuestTreatsEarned,
    lastSideQuestDate,
    weeklyMissionRerollsUsed,
    lastMissionRerollWeek,
    lastInteractedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'companion_profiles';
  @override
  VerificationContext validateIntegrity(
    Insertable<CompanionProfile> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('pet_name')) {
      context.handle(
        _petNameMeta,
        petName.isAcceptableOrUnknown(data['pet_name']!, _petNameMeta),
      );
    }
    if (data.containsKey('pet_species')) {
      context.handle(
        _petSpeciesMeta,
        petSpecies.isAcceptableOrUnknown(data['pet_species']!, _petSpeciesMeta),
      );
    }
    if (data.containsKey('pet_color')) {
      context.handle(
        _petColorMeta,
        petColor.isAcceptableOrUnknown(data['pet_color']!, _petColorMeta),
      );
    }
    if (data.containsKey('pet_hat')) {
      context.handle(
        _petHatMeta,
        petHat.isAcceptableOrUnknown(data['pet_hat']!, _petHatMeta),
      );
    }
    if (data.containsKey('pet_glasses')) {
      context.handle(
        _petGlassesMeta,
        petGlasses.isAcceptableOrUnknown(data['pet_glasses']!, _petGlassesMeta),
      );
    }
    if (data.containsKey('pet_accessory')) {
      context.handle(
        _petAccessoryMeta,
        petAccessory.isAcceptableOrUnknown(
          data['pet_accessory']!,
          _petAccessoryMeta,
        ),
      );
    }
    if (data.containsKey('pet_backdrop')) {
      context.handle(
        _petBackdropMeta,
        petBackdrop.isAcceptableOrUnknown(
          data['pet_backdrop']!,
          _petBackdropMeta,
        ),
      );
    }
    if (data.containsKey('xp')) {
      context.handle(_xpMeta, xp.isAcceptableOrUnknown(data['xp']!, _xpMeta));
    }
    if (data.containsKey('treats')) {
      context.handle(
        _treatsMeta,
        treats.isAcceptableOrUnknown(data['treats']!, _treatsMeta),
      );
    }
    if (data.containsKey('happiness')) {
      context.handle(
        _happinessMeta,
        happiness.isAcceptableOrUnknown(data['happiness']!, _happinessMeta),
      );
    }
    if (data.containsKey('calm_energy')) {
      context.handle(
        _calmEnergyMeta,
        calmEnergy.isAcceptableOrUnknown(data['calm_energy']!, _calmEnergyMeta),
      );
    }
    if (data.containsKey('flare_shields')) {
      context.handle(
        _flareShieldsMeta,
        flareShields.isAcceptableOrUnknown(
          data['flare_shields']!,
          _flareShieldsMeta,
        ),
      );
    }
    if (data.containsKey('flare_care_active')) {
      context.handle(
        _flareCareActiveMeta,
        flareCareActive.isAcceptableOrUnknown(
          data['flare_care_active']!,
          _flareCareActiveMeta,
        ),
      );
    }
    if (data.containsKey('daily_pet_xp_earned')) {
      context.handle(
        _dailyPetXpEarnedMeta,
        dailyPetXpEarned.isAcceptableOrUnknown(
          data['daily_pet_xp_earned']!,
          _dailyPetXpEarnedMeta,
        ),
      );
    }
    if (data.containsKey('last_pet_xp_date')) {
      context.handle(
        _lastPetXpDateMeta,
        lastPetXpDate.isAcceptableOrUnknown(
          data['last_pet_xp_date']!,
          _lastPetXpDateMeta,
        ),
      );
    }
    if (data.containsKey('daily_cozy_sleep_count')) {
      context.handle(
        _dailyCozySleepCountMeta,
        dailyCozySleepCount.isAcceptableOrUnknown(
          data['daily_cozy_sleep_count']!,
          _dailyCozySleepCountMeta,
        ),
      );
    }
    if (data.containsKey('last_cozy_sleep_date')) {
      context.handle(
        _lastCozySleepDateMeta,
        lastCozySleepDate.isAcceptableOrUnknown(
          data['last_cozy_sleep_date']!,
          _lastCozySleepDateMeta,
        ),
      );
    }
    if (data.containsKey('last_cozy_sleep_at')) {
      context.handle(
        _lastCozySleepAtMeta,
        lastCozySleepAt.isAcceptableOrUnknown(
          data['last_cozy_sleep_at']!,
          _lastCozySleepAtMeta,
        ),
      );
    }
    if (data.containsKey('daily_side_quest_xp_earned')) {
      context.handle(
        _dailySideQuestXpEarnedMeta,
        dailySideQuestXpEarned.isAcceptableOrUnknown(
          data['daily_side_quest_xp_earned']!,
          _dailySideQuestXpEarnedMeta,
        ),
      );
    }
    if (data.containsKey('daily_side_quest_treats_earned')) {
      context.handle(
        _dailySideQuestTreatsEarnedMeta,
        dailySideQuestTreatsEarned.isAcceptableOrUnknown(
          data['daily_side_quest_treats_earned']!,
          _dailySideQuestTreatsEarnedMeta,
        ),
      );
    }
    if (data.containsKey('last_side_quest_date')) {
      context.handle(
        _lastSideQuestDateMeta,
        lastSideQuestDate.isAcceptableOrUnknown(
          data['last_side_quest_date']!,
          _lastSideQuestDateMeta,
        ),
      );
    }
    if (data.containsKey('weekly_mission_rerolls_used')) {
      context.handle(
        _weeklyMissionRerollsUsedMeta,
        weeklyMissionRerollsUsed.isAcceptableOrUnknown(
          data['weekly_mission_rerolls_used']!,
          _weeklyMissionRerollsUsedMeta,
        ),
      );
    }
    if (data.containsKey('last_mission_reroll_week')) {
      context.handle(
        _lastMissionRerollWeekMeta,
        lastMissionRerollWeek.isAcceptableOrUnknown(
          data['last_mission_reroll_week']!,
          _lastMissionRerollWeekMeta,
        ),
      );
    }
    if (data.containsKey('last_interacted_at')) {
      context.handle(
        _lastInteractedAtMeta,
        lastInteractedAt.isAcceptableOrUnknown(
          data['last_interacted_at']!,
          _lastInteractedAtMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CompanionProfile map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CompanionProfile(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      petName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}pet_name'],
      )!,
      petSpecies: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}pet_species'],
      )!,
      petColor: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}pet_color'],
      )!,
      petHat: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}pet_hat'],
      )!,
      petGlasses: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}pet_glasses'],
      )!,
      petAccessory: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}pet_accessory'],
      )!,
      petBackdrop: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}pet_backdrop'],
      )!,
      xp: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}xp'],
      )!,
      treats: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}treats'],
      )!,
      happiness: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}happiness'],
      )!,
      calmEnergy: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}calm_energy'],
      )!,
      flareShields: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}flare_shields'],
      )!,
      flareCareActive: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}flare_care_active'],
      )!,
      dailyPetXpEarned: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}daily_pet_xp_earned'],
      )!,
      lastPetXpDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}last_pet_xp_date'],
      )!,
      dailyCozySleepCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}daily_cozy_sleep_count'],
      )!,
      lastCozySleepDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}last_cozy_sleep_date'],
      )!,
      lastCozySleepAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_cozy_sleep_at'],
      ),
      dailySideQuestXpEarned: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}daily_side_quest_xp_earned'],
      )!,
      dailySideQuestTreatsEarned: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}daily_side_quest_treats_earned'],
      )!,
      lastSideQuestDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}last_side_quest_date'],
      )!,
      weeklyMissionRerollsUsed: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}weekly_mission_rerolls_used'],
      )!,
      lastMissionRerollWeek: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}last_mission_reroll_week'],
      )!,
      lastInteractedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_interacted_at'],
      ),
    );
  }

  @override
  $CompanionProfilesTable createAlias(String alias) {
    return $CompanionProfilesTable(attachedDatabase, alias);
  }
}

class CompanionProfile extends DataClass
    implements Insertable<CompanionProfile> {
  final int id;
  final String petName;
  final String petSpecies;
  final String petColor;
  final String petHat;
  final String petGlasses;
  final String petAccessory;
  final String petBackdrop;
  final int xp;
  final int treats;
  final int happiness;
  final int calmEnergy;
  final int flareShields;
  final bool flareCareActive;
  final int dailyPetXpEarned;
  final String lastPetXpDate;
  final int dailyCozySleepCount;
  final String lastCozySleepDate;
  final DateTime? lastCozySleepAt;
  final int dailySideQuestXpEarned;
  final int dailySideQuestTreatsEarned;
  final String lastSideQuestDate;
  final int weeklyMissionRerollsUsed;
  final String lastMissionRerollWeek;
  final DateTime? lastInteractedAt;
  const CompanionProfile({
    required this.id,
    required this.petName,
    required this.petSpecies,
    required this.petColor,
    required this.petHat,
    required this.petGlasses,
    required this.petAccessory,
    required this.petBackdrop,
    required this.xp,
    required this.treats,
    required this.happiness,
    required this.calmEnergy,
    required this.flareShields,
    required this.flareCareActive,
    required this.dailyPetXpEarned,
    required this.lastPetXpDate,
    required this.dailyCozySleepCount,
    required this.lastCozySleepDate,
    this.lastCozySleepAt,
    required this.dailySideQuestXpEarned,
    required this.dailySideQuestTreatsEarned,
    required this.lastSideQuestDate,
    required this.weeklyMissionRerollsUsed,
    required this.lastMissionRerollWeek,
    this.lastInteractedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['pet_name'] = Variable<String>(petName);
    map['pet_species'] = Variable<String>(petSpecies);
    map['pet_color'] = Variable<String>(petColor);
    map['pet_hat'] = Variable<String>(petHat);
    map['pet_glasses'] = Variable<String>(petGlasses);
    map['pet_accessory'] = Variable<String>(petAccessory);
    map['pet_backdrop'] = Variable<String>(petBackdrop);
    map['xp'] = Variable<int>(xp);
    map['treats'] = Variable<int>(treats);
    map['happiness'] = Variable<int>(happiness);
    map['calm_energy'] = Variable<int>(calmEnergy);
    map['flare_shields'] = Variable<int>(flareShields);
    map['flare_care_active'] = Variable<bool>(flareCareActive);
    map['daily_pet_xp_earned'] = Variable<int>(dailyPetXpEarned);
    map['last_pet_xp_date'] = Variable<String>(lastPetXpDate);
    map['daily_cozy_sleep_count'] = Variable<int>(dailyCozySleepCount);
    map['last_cozy_sleep_date'] = Variable<String>(lastCozySleepDate);
    if (!nullToAbsent || lastCozySleepAt != null) {
      map['last_cozy_sleep_at'] = Variable<DateTime>(lastCozySleepAt);
    }
    map['daily_side_quest_xp_earned'] = Variable<int>(dailySideQuestXpEarned);
    map['daily_side_quest_treats_earned'] = Variable<int>(
      dailySideQuestTreatsEarned,
    );
    map['last_side_quest_date'] = Variable<String>(lastSideQuestDate);
    map['weekly_mission_rerolls_used'] = Variable<int>(
      weeklyMissionRerollsUsed,
    );
    map['last_mission_reroll_week'] = Variable<String>(lastMissionRerollWeek);
    if (!nullToAbsent || lastInteractedAt != null) {
      map['last_interacted_at'] = Variable<DateTime>(lastInteractedAt);
    }
    return map;
  }

  CompanionProfilesCompanion toCompanion(bool nullToAbsent) {
    return CompanionProfilesCompanion(
      id: Value(id),
      petName: Value(petName),
      petSpecies: Value(petSpecies),
      petColor: Value(petColor),
      petHat: Value(petHat),
      petGlasses: Value(petGlasses),
      petAccessory: Value(petAccessory),
      petBackdrop: Value(petBackdrop),
      xp: Value(xp),
      treats: Value(treats),
      happiness: Value(happiness),
      calmEnergy: Value(calmEnergy),
      flareShields: Value(flareShields),
      flareCareActive: Value(flareCareActive),
      dailyPetXpEarned: Value(dailyPetXpEarned),
      lastPetXpDate: Value(lastPetXpDate),
      dailyCozySleepCount: Value(dailyCozySleepCount),
      lastCozySleepDate: Value(lastCozySleepDate),
      lastCozySleepAt: lastCozySleepAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastCozySleepAt),
      dailySideQuestXpEarned: Value(dailySideQuestXpEarned),
      dailySideQuestTreatsEarned: Value(dailySideQuestTreatsEarned),
      lastSideQuestDate: Value(lastSideQuestDate),
      weeklyMissionRerollsUsed: Value(weeklyMissionRerollsUsed),
      lastMissionRerollWeek: Value(lastMissionRerollWeek),
      lastInteractedAt: lastInteractedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastInteractedAt),
    );
  }

  factory CompanionProfile.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CompanionProfile(
      id: serializer.fromJson<int>(json['id']),
      petName: serializer.fromJson<String>(json['petName']),
      petSpecies: serializer.fromJson<String>(json['petSpecies']),
      petColor: serializer.fromJson<String>(json['petColor']),
      petHat: serializer.fromJson<String>(json['petHat']),
      petGlasses: serializer.fromJson<String>(json['petGlasses']),
      petAccessory: serializer.fromJson<String>(json['petAccessory']),
      petBackdrop: serializer.fromJson<String>(json['petBackdrop']),
      xp: serializer.fromJson<int>(json['xp']),
      treats: serializer.fromJson<int>(json['treats']),
      happiness: serializer.fromJson<int>(json['happiness']),
      calmEnergy: serializer.fromJson<int>(json['calmEnergy']),
      flareShields: serializer.fromJson<int>(json['flareShields']),
      flareCareActive: serializer.fromJson<bool>(json['flareCareActive']),
      dailyPetXpEarned: serializer.fromJson<int>(json['dailyPetXpEarned']),
      lastPetXpDate: serializer.fromJson<String>(json['lastPetXpDate']),
      dailyCozySleepCount: serializer.fromJson<int>(
        json['dailyCozySleepCount'],
      ),
      lastCozySleepDate: serializer.fromJson<String>(json['lastCozySleepDate']),
      lastCozySleepAt: serializer.fromJson<DateTime?>(json['lastCozySleepAt']),
      dailySideQuestXpEarned: serializer.fromJson<int>(
        json['dailySideQuestXpEarned'],
      ),
      dailySideQuestTreatsEarned: serializer.fromJson<int>(
        json['dailySideQuestTreatsEarned'],
      ),
      lastSideQuestDate: serializer.fromJson<String>(json['lastSideQuestDate']),
      weeklyMissionRerollsUsed: serializer.fromJson<int>(
        json['weeklyMissionRerollsUsed'],
      ),
      lastMissionRerollWeek: serializer.fromJson<String>(
        json['lastMissionRerollWeek'],
      ),
      lastInteractedAt: serializer.fromJson<DateTime?>(
        json['lastInteractedAt'],
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'petName': serializer.toJson<String>(petName),
      'petSpecies': serializer.toJson<String>(petSpecies),
      'petColor': serializer.toJson<String>(petColor),
      'petHat': serializer.toJson<String>(petHat),
      'petGlasses': serializer.toJson<String>(petGlasses),
      'petAccessory': serializer.toJson<String>(petAccessory),
      'petBackdrop': serializer.toJson<String>(petBackdrop),
      'xp': serializer.toJson<int>(xp),
      'treats': serializer.toJson<int>(treats),
      'happiness': serializer.toJson<int>(happiness),
      'calmEnergy': serializer.toJson<int>(calmEnergy),
      'flareShields': serializer.toJson<int>(flareShields),
      'flareCareActive': serializer.toJson<bool>(flareCareActive),
      'dailyPetXpEarned': serializer.toJson<int>(dailyPetXpEarned),
      'lastPetXpDate': serializer.toJson<String>(lastPetXpDate),
      'dailyCozySleepCount': serializer.toJson<int>(dailyCozySleepCount),
      'lastCozySleepDate': serializer.toJson<String>(lastCozySleepDate),
      'lastCozySleepAt': serializer.toJson<DateTime?>(lastCozySleepAt),
      'dailySideQuestXpEarned': serializer.toJson<int>(dailySideQuestXpEarned),
      'dailySideQuestTreatsEarned': serializer.toJson<int>(
        dailySideQuestTreatsEarned,
      ),
      'lastSideQuestDate': serializer.toJson<String>(lastSideQuestDate),
      'weeklyMissionRerollsUsed': serializer.toJson<int>(
        weeklyMissionRerollsUsed,
      ),
      'lastMissionRerollWeek': serializer.toJson<String>(lastMissionRerollWeek),
      'lastInteractedAt': serializer.toJson<DateTime?>(lastInteractedAt),
    };
  }

  CompanionProfile copyWith({
    int? id,
    String? petName,
    String? petSpecies,
    String? petColor,
    String? petHat,
    String? petGlasses,
    String? petAccessory,
    String? petBackdrop,
    int? xp,
    int? treats,
    int? happiness,
    int? calmEnergy,
    int? flareShields,
    bool? flareCareActive,
    int? dailyPetXpEarned,
    String? lastPetXpDate,
    int? dailyCozySleepCount,
    String? lastCozySleepDate,
    Value<DateTime?> lastCozySleepAt = const Value.absent(),
    int? dailySideQuestXpEarned,
    int? dailySideQuestTreatsEarned,
    String? lastSideQuestDate,
    int? weeklyMissionRerollsUsed,
    String? lastMissionRerollWeek,
    Value<DateTime?> lastInteractedAt = const Value.absent(),
  }) => CompanionProfile(
    id: id ?? this.id,
    petName: petName ?? this.petName,
    petSpecies: petSpecies ?? this.petSpecies,
    petColor: petColor ?? this.petColor,
    petHat: petHat ?? this.petHat,
    petGlasses: petGlasses ?? this.petGlasses,
    petAccessory: petAccessory ?? this.petAccessory,
    petBackdrop: petBackdrop ?? this.petBackdrop,
    xp: xp ?? this.xp,
    treats: treats ?? this.treats,
    happiness: happiness ?? this.happiness,
    calmEnergy: calmEnergy ?? this.calmEnergy,
    flareShields: flareShields ?? this.flareShields,
    flareCareActive: flareCareActive ?? this.flareCareActive,
    dailyPetXpEarned: dailyPetXpEarned ?? this.dailyPetXpEarned,
    lastPetXpDate: lastPetXpDate ?? this.lastPetXpDate,
    dailyCozySleepCount: dailyCozySleepCount ?? this.dailyCozySleepCount,
    lastCozySleepDate: lastCozySleepDate ?? this.lastCozySleepDate,
    lastCozySleepAt: lastCozySleepAt.present
        ? lastCozySleepAt.value
        : this.lastCozySleepAt,
    dailySideQuestXpEarned:
        dailySideQuestXpEarned ?? this.dailySideQuestXpEarned,
    dailySideQuestTreatsEarned:
        dailySideQuestTreatsEarned ?? this.dailySideQuestTreatsEarned,
    lastSideQuestDate: lastSideQuestDate ?? this.lastSideQuestDate,
    weeklyMissionRerollsUsed:
        weeklyMissionRerollsUsed ?? this.weeklyMissionRerollsUsed,
    lastMissionRerollWeek: lastMissionRerollWeek ?? this.lastMissionRerollWeek,
    lastInteractedAt: lastInteractedAt.present
        ? lastInteractedAt.value
        : this.lastInteractedAt,
  );
  CompanionProfile copyWithCompanion(CompanionProfilesCompanion data) {
    return CompanionProfile(
      id: data.id.present ? data.id.value : this.id,
      petName: data.petName.present ? data.petName.value : this.petName,
      petSpecies: data.petSpecies.present
          ? data.petSpecies.value
          : this.petSpecies,
      petColor: data.petColor.present ? data.petColor.value : this.petColor,
      petHat: data.petHat.present ? data.petHat.value : this.petHat,
      petGlasses: data.petGlasses.present
          ? data.petGlasses.value
          : this.petGlasses,
      petAccessory: data.petAccessory.present
          ? data.petAccessory.value
          : this.petAccessory,
      petBackdrop: data.petBackdrop.present
          ? data.petBackdrop.value
          : this.petBackdrop,
      xp: data.xp.present ? data.xp.value : this.xp,
      treats: data.treats.present ? data.treats.value : this.treats,
      happiness: data.happiness.present ? data.happiness.value : this.happiness,
      calmEnergy: data.calmEnergy.present
          ? data.calmEnergy.value
          : this.calmEnergy,
      flareShields: data.flareShields.present
          ? data.flareShields.value
          : this.flareShields,
      flareCareActive: data.flareCareActive.present
          ? data.flareCareActive.value
          : this.flareCareActive,
      dailyPetXpEarned: data.dailyPetXpEarned.present
          ? data.dailyPetXpEarned.value
          : this.dailyPetXpEarned,
      lastPetXpDate: data.lastPetXpDate.present
          ? data.lastPetXpDate.value
          : this.lastPetXpDate,
      dailyCozySleepCount: data.dailyCozySleepCount.present
          ? data.dailyCozySleepCount.value
          : this.dailyCozySleepCount,
      lastCozySleepDate: data.lastCozySleepDate.present
          ? data.lastCozySleepDate.value
          : this.lastCozySleepDate,
      lastCozySleepAt: data.lastCozySleepAt.present
          ? data.lastCozySleepAt.value
          : this.lastCozySleepAt,
      dailySideQuestXpEarned: data.dailySideQuestXpEarned.present
          ? data.dailySideQuestXpEarned.value
          : this.dailySideQuestXpEarned,
      dailySideQuestTreatsEarned: data.dailySideQuestTreatsEarned.present
          ? data.dailySideQuestTreatsEarned.value
          : this.dailySideQuestTreatsEarned,
      lastSideQuestDate: data.lastSideQuestDate.present
          ? data.lastSideQuestDate.value
          : this.lastSideQuestDate,
      weeklyMissionRerollsUsed: data.weeklyMissionRerollsUsed.present
          ? data.weeklyMissionRerollsUsed.value
          : this.weeklyMissionRerollsUsed,
      lastMissionRerollWeek: data.lastMissionRerollWeek.present
          ? data.lastMissionRerollWeek.value
          : this.lastMissionRerollWeek,
      lastInteractedAt: data.lastInteractedAt.present
          ? data.lastInteractedAt.value
          : this.lastInteractedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CompanionProfile(')
          ..write('id: $id, ')
          ..write('petName: $petName, ')
          ..write('petSpecies: $petSpecies, ')
          ..write('petColor: $petColor, ')
          ..write('petHat: $petHat, ')
          ..write('petGlasses: $petGlasses, ')
          ..write('petAccessory: $petAccessory, ')
          ..write('petBackdrop: $petBackdrop, ')
          ..write('xp: $xp, ')
          ..write('treats: $treats, ')
          ..write('happiness: $happiness, ')
          ..write('calmEnergy: $calmEnergy, ')
          ..write('flareShields: $flareShields, ')
          ..write('flareCareActive: $flareCareActive, ')
          ..write('dailyPetXpEarned: $dailyPetXpEarned, ')
          ..write('lastPetXpDate: $lastPetXpDate, ')
          ..write('dailyCozySleepCount: $dailyCozySleepCount, ')
          ..write('lastCozySleepDate: $lastCozySleepDate, ')
          ..write('lastCozySleepAt: $lastCozySleepAt, ')
          ..write('dailySideQuestXpEarned: $dailySideQuestXpEarned, ')
          ..write('dailySideQuestTreatsEarned: $dailySideQuestTreatsEarned, ')
          ..write('lastSideQuestDate: $lastSideQuestDate, ')
          ..write('weeklyMissionRerollsUsed: $weeklyMissionRerollsUsed, ')
          ..write('lastMissionRerollWeek: $lastMissionRerollWeek, ')
          ..write('lastInteractedAt: $lastInteractedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    id,
    petName,
    petSpecies,
    petColor,
    petHat,
    petGlasses,
    petAccessory,
    petBackdrop,
    xp,
    treats,
    happiness,
    calmEnergy,
    flareShields,
    flareCareActive,
    dailyPetXpEarned,
    lastPetXpDate,
    dailyCozySleepCount,
    lastCozySleepDate,
    lastCozySleepAt,
    dailySideQuestXpEarned,
    dailySideQuestTreatsEarned,
    lastSideQuestDate,
    weeklyMissionRerollsUsed,
    lastMissionRerollWeek,
    lastInteractedAt,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CompanionProfile &&
          other.id == this.id &&
          other.petName == this.petName &&
          other.petSpecies == this.petSpecies &&
          other.petColor == this.petColor &&
          other.petHat == this.petHat &&
          other.petGlasses == this.petGlasses &&
          other.petAccessory == this.petAccessory &&
          other.petBackdrop == this.petBackdrop &&
          other.xp == this.xp &&
          other.treats == this.treats &&
          other.happiness == this.happiness &&
          other.calmEnergy == this.calmEnergy &&
          other.flareShields == this.flareShields &&
          other.flareCareActive == this.flareCareActive &&
          other.dailyPetXpEarned == this.dailyPetXpEarned &&
          other.lastPetXpDate == this.lastPetXpDate &&
          other.dailyCozySleepCount == this.dailyCozySleepCount &&
          other.lastCozySleepDate == this.lastCozySleepDate &&
          other.lastCozySleepAt == this.lastCozySleepAt &&
          other.dailySideQuestXpEarned == this.dailySideQuestXpEarned &&
          other.dailySideQuestTreatsEarned == this.dailySideQuestTreatsEarned &&
          other.lastSideQuestDate == this.lastSideQuestDate &&
          other.weeklyMissionRerollsUsed == this.weeklyMissionRerollsUsed &&
          other.lastMissionRerollWeek == this.lastMissionRerollWeek &&
          other.lastInteractedAt == this.lastInteractedAt);
}

class CompanionProfilesCompanion extends UpdateCompanion<CompanionProfile> {
  final Value<int> id;
  final Value<String> petName;
  final Value<String> petSpecies;
  final Value<String> petColor;
  final Value<String> petHat;
  final Value<String> petGlasses;
  final Value<String> petAccessory;
  final Value<String> petBackdrop;
  final Value<int> xp;
  final Value<int> treats;
  final Value<int> happiness;
  final Value<int> calmEnergy;
  final Value<int> flareShields;
  final Value<bool> flareCareActive;
  final Value<int> dailyPetXpEarned;
  final Value<String> lastPetXpDate;
  final Value<int> dailyCozySleepCount;
  final Value<String> lastCozySleepDate;
  final Value<DateTime?> lastCozySleepAt;
  final Value<int> dailySideQuestXpEarned;
  final Value<int> dailySideQuestTreatsEarned;
  final Value<String> lastSideQuestDate;
  final Value<int> weeklyMissionRerollsUsed;
  final Value<String> lastMissionRerollWeek;
  final Value<DateTime?> lastInteractedAt;
  const CompanionProfilesCompanion({
    this.id = const Value.absent(),
    this.petName = const Value.absent(),
    this.petSpecies = const Value.absent(),
    this.petColor = const Value.absent(),
    this.petHat = const Value.absent(),
    this.petGlasses = const Value.absent(),
    this.petAccessory = const Value.absent(),
    this.petBackdrop = const Value.absent(),
    this.xp = const Value.absent(),
    this.treats = const Value.absent(),
    this.happiness = const Value.absent(),
    this.calmEnergy = const Value.absent(),
    this.flareShields = const Value.absent(),
    this.flareCareActive = const Value.absent(),
    this.dailyPetXpEarned = const Value.absent(),
    this.lastPetXpDate = const Value.absent(),
    this.dailyCozySleepCount = const Value.absent(),
    this.lastCozySleepDate = const Value.absent(),
    this.lastCozySleepAt = const Value.absent(),
    this.dailySideQuestXpEarned = const Value.absent(),
    this.dailySideQuestTreatsEarned = const Value.absent(),
    this.lastSideQuestDate = const Value.absent(),
    this.weeklyMissionRerollsUsed = const Value.absent(),
    this.lastMissionRerollWeek = const Value.absent(),
    this.lastInteractedAt = const Value.absent(),
  });
  CompanionProfilesCompanion.insert({
    this.id = const Value.absent(),
    this.petName = const Value.absent(),
    this.petSpecies = const Value.absent(),
    this.petColor = const Value.absent(),
    this.petHat = const Value.absent(),
    this.petGlasses = const Value.absent(),
    this.petAccessory = const Value.absent(),
    this.petBackdrop = const Value.absent(),
    this.xp = const Value.absent(),
    this.treats = const Value.absent(),
    this.happiness = const Value.absent(),
    this.calmEnergy = const Value.absent(),
    this.flareShields = const Value.absent(),
    this.flareCareActive = const Value.absent(),
    this.dailyPetXpEarned = const Value.absent(),
    this.lastPetXpDate = const Value.absent(),
    this.dailyCozySleepCount = const Value.absent(),
    this.lastCozySleepDate = const Value.absent(),
    this.lastCozySleepAt = const Value.absent(),
    this.dailySideQuestXpEarned = const Value.absent(),
    this.dailySideQuestTreatsEarned = const Value.absent(),
    this.lastSideQuestDate = const Value.absent(),
    this.weeklyMissionRerollsUsed = const Value.absent(),
    this.lastMissionRerollWeek = const Value.absent(),
    this.lastInteractedAt = const Value.absent(),
  });
  static Insertable<CompanionProfile> custom({
    Expression<int>? id,
    Expression<String>? petName,
    Expression<String>? petSpecies,
    Expression<String>? petColor,
    Expression<String>? petHat,
    Expression<String>? petGlasses,
    Expression<String>? petAccessory,
    Expression<String>? petBackdrop,
    Expression<int>? xp,
    Expression<int>? treats,
    Expression<int>? happiness,
    Expression<int>? calmEnergy,
    Expression<int>? flareShields,
    Expression<bool>? flareCareActive,
    Expression<int>? dailyPetXpEarned,
    Expression<String>? lastPetXpDate,
    Expression<int>? dailyCozySleepCount,
    Expression<String>? lastCozySleepDate,
    Expression<DateTime>? lastCozySleepAt,
    Expression<int>? dailySideQuestXpEarned,
    Expression<int>? dailySideQuestTreatsEarned,
    Expression<String>? lastSideQuestDate,
    Expression<int>? weeklyMissionRerollsUsed,
    Expression<String>? lastMissionRerollWeek,
    Expression<DateTime>? lastInteractedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (petName != null) 'pet_name': petName,
      if (petSpecies != null) 'pet_species': petSpecies,
      if (petColor != null) 'pet_color': petColor,
      if (petHat != null) 'pet_hat': petHat,
      if (petGlasses != null) 'pet_glasses': petGlasses,
      if (petAccessory != null) 'pet_accessory': petAccessory,
      if (petBackdrop != null) 'pet_backdrop': petBackdrop,
      if (xp != null) 'xp': xp,
      if (treats != null) 'treats': treats,
      if (happiness != null) 'happiness': happiness,
      if (calmEnergy != null) 'calm_energy': calmEnergy,
      if (flareShields != null) 'flare_shields': flareShields,
      if (flareCareActive != null) 'flare_care_active': flareCareActive,
      if (dailyPetXpEarned != null) 'daily_pet_xp_earned': dailyPetXpEarned,
      if (lastPetXpDate != null) 'last_pet_xp_date': lastPetXpDate,
      if (dailyCozySleepCount != null)
        'daily_cozy_sleep_count': dailyCozySleepCount,
      if (lastCozySleepDate != null) 'last_cozy_sleep_date': lastCozySleepDate,
      if (lastCozySleepAt != null) 'last_cozy_sleep_at': lastCozySleepAt,
      if (dailySideQuestXpEarned != null)
        'daily_side_quest_xp_earned': dailySideQuestXpEarned,
      if (dailySideQuestTreatsEarned != null)
        'daily_side_quest_treats_earned': dailySideQuestTreatsEarned,
      if (lastSideQuestDate != null) 'last_side_quest_date': lastSideQuestDate,
      if (weeklyMissionRerollsUsed != null)
        'weekly_mission_rerolls_used': weeklyMissionRerollsUsed,
      if (lastMissionRerollWeek != null)
        'last_mission_reroll_week': lastMissionRerollWeek,
      if (lastInteractedAt != null) 'last_interacted_at': lastInteractedAt,
    });
  }

  CompanionProfilesCompanion copyWith({
    Value<int>? id,
    Value<String>? petName,
    Value<String>? petSpecies,
    Value<String>? petColor,
    Value<String>? petHat,
    Value<String>? petGlasses,
    Value<String>? petAccessory,
    Value<String>? petBackdrop,
    Value<int>? xp,
    Value<int>? treats,
    Value<int>? happiness,
    Value<int>? calmEnergy,
    Value<int>? flareShields,
    Value<bool>? flareCareActive,
    Value<int>? dailyPetXpEarned,
    Value<String>? lastPetXpDate,
    Value<int>? dailyCozySleepCount,
    Value<String>? lastCozySleepDate,
    Value<DateTime?>? lastCozySleepAt,
    Value<int>? dailySideQuestXpEarned,
    Value<int>? dailySideQuestTreatsEarned,
    Value<String>? lastSideQuestDate,
    Value<int>? weeklyMissionRerollsUsed,
    Value<String>? lastMissionRerollWeek,
    Value<DateTime?>? lastInteractedAt,
  }) {
    return CompanionProfilesCompanion(
      id: id ?? this.id,
      petName: petName ?? this.petName,
      petSpecies: petSpecies ?? this.petSpecies,
      petColor: petColor ?? this.petColor,
      petHat: petHat ?? this.petHat,
      petGlasses: petGlasses ?? this.petGlasses,
      petAccessory: petAccessory ?? this.petAccessory,
      petBackdrop: petBackdrop ?? this.petBackdrop,
      xp: xp ?? this.xp,
      treats: treats ?? this.treats,
      happiness: happiness ?? this.happiness,
      calmEnergy: calmEnergy ?? this.calmEnergy,
      flareShields: flareShields ?? this.flareShields,
      flareCareActive: flareCareActive ?? this.flareCareActive,
      dailyPetXpEarned: dailyPetXpEarned ?? this.dailyPetXpEarned,
      lastPetXpDate: lastPetXpDate ?? this.lastPetXpDate,
      dailyCozySleepCount: dailyCozySleepCount ?? this.dailyCozySleepCount,
      lastCozySleepDate: lastCozySleepDate ?? this.lastCozySleepDate,
      lastCozySleepAt: lastCozySleepAt ?? this.lastCozySleepAt,
      dailySideQuestXpEarned:
          dailySideQuestXpEarned ?? this.dailySideQuestXpEarned,
      dailySideQuestTreatsEarned:
          dailySideQuestTreatsEarned ?? this.dailySideQuestTreatsEarned,
      lastSideQuestDate: lastSideQuestDate ?? this.lastSideQuestDate,
      weeklyMissionRerollsUsed:
          weeklyMissionRerollsUsed ?? this.weeklyMissionRerollsUsed,
      lastMissionRerollWeek:
          lastMissionRerollWeek ?? this.lastMissionRerollWeek,
      lastInteractedAt: lastInteractedAt ?? this.lastInteractedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (petName.present) {
      map['pet_name'] = Variable<String>(petName.value);
    }
    if (petSpecies.present) {
      map['pet_species'] = Variable<String>(petSpecies.value);
    }
    if (petColor.present) {
      map['pet_color'] = Variable<String>(petColor.value);
    }
    if (petHat.present) {
      map['pet_hat'] = Variable<String>(petHat.value);
    }
    if (petGlasses.present) {
      map['pet_glasses'] = Variable<String>(petGlasses.value);
    }
    if (petAccessory.present) {
      map['pet_accessory'] = Variable<String>(petAccessory.value);
    }
    if (petBackdrop.present) {
      map['pet_backdrop'] = Variable<String>(petBackdrop.value);
    }
    if (xp.present) {
      map['xp'] = Variable<int>(xp.value);
    }
    if (treats.present) {
      map['treats'] = Variable<int>(treats.value);
    }
    if (happiness.present) {
      map['happiness'] = Variable<int>(happiness.value);
    }
    if (calmEnergy.present) {
      map['calm_energy'] = Variable<int>(calmEnergy.value);
    }
    if (flareShields.present) {
      map['flare_shields'] = Variable<int>(flareShields.value);
    }
    if (flareCareActive.present) {
      map['flare_care_active'] = Variable<bool>(flareCareActive.value);
    }
    if (dailyPetXpEarned.present) {
      map['daily_pet_xp_earned'] = Variable<int>(dailyPetXpEarned.value);
    }
    if (lastPetXpDate.present) {
      map['last_pet_xp_date'] = Variable<String>(lastPetXpDate.value);
    }
    if (dailyCozySleepCount.present) {
      map['daily_cozy_sleep_count'] = Variable<int>(dailyCozySleepCount.value);
    }
    if (lastCozySleepDate.present) {
      map['last_cozy_sleep_date'] = Variable<String>(lastCozySleepDate.value);
    }
    if (lastCozySleepAt.present) {
      map['last_cozy_sleep_at'] = Variable<DateTime>(lastCozySleepAt.value);
    }
    if (dailySideQuestXpEarned.present) {
      map['daily_side_quest_xp_earned'] = Variable<int>(
        dailySideQuestXpEarned.value,
      );
    }
    if (dailySideQuestTreatsEarned.present) {
      map['daily_side_quest_treats_earned'] = Variable<int>(
        dailySideQuestTreatsEarned.value,
      );
    }
    if (lastSideQuestDate.present) {
      map['last_side_quest_date'] = Variable<String>(lastSideQuestDate.value);
    }
    if (weeklyMissionRerollsUsed.present) {
      map['weekly_mission_rerolls_used'] = Variable<int>(
        weeklyMissionRerollsUsed.value,
      );
    }
    if (lastMissionRerollWeek.present) {
      map['last_mission_reroll_week'] = Variable<String>(
        lastMissionRerollWeek.value,
      );
    }
    if (lastInteractedAt.present) {
      map['last_interacted_at'] = Variable<DateTime>(lastInteractedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CompanionProfilesCompanion(')
          ..write('id: $id, ')
          ..write('petName: $petName, ')
          ..write('petSpecies: $petSpecies, ')
          ..write('petColor: $petColor, ')
          ..write('petHat: $petHat, ')
          ..write('petGlasses: $petGlasses, ')
          ..write('petAccessory: $petAccessory, ')
          ..write('petBackdrop: $petBackdrop, ')
          ..write('xp: $xp, ')
          ..write('treats: $treats, ')
          ..write('happiness: $happiness, ')
          ..write('calmEnergy: $calmEnergy, ')
          ..write('flareShields: $flareShields, ')
          ..write('flareCareActive: $flareCareActive, ')
          ..write('dailyPetXpEarned: $dailyPetXpEarned, ')
          ..write('lastPetXpDate: $lastPetXpDate, ')
          ..write('dailyCozySleepCount: $dailyCozySleepCount, ')
          ..write('lastCozySleepDate: $lastCozySleepDate, ')
          ..write('lastCozySleepAt: $lastCozySleepAt, ')
          ..write('dailySideQuestXpEarned: $dailySideQuestXpEarned, ')
          ..write('dailySideQuestTreatsEarned: $dailySideQuestTreatsEarned, ')
          ..write('lastSideQuestDate: $lastSideQuestDate, ')
          ..write('weeklyMissionRerollsUsed: $weeklyMissionRerollsUsed, ')
          ..write('lastMissionRerollWeek: $lastMissionRerollWeek, ')
          ..write('lastInteractedAt: $lastInteractedAt')
          ..write(')'))
        .toString();
  }
}

class $PacingTasksTable extends PacingTasks
    with TableInfo<$PacingTasksTable, PacingTask> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PacingTasksTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _loadTypeMeta = const VerificationMeta(
    'loadType',
  );
  @override
  late final GeneratedColumn<String> loadType = GeneratedColumn<String>(
    'load_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('both'),
  );
  static const VerificationMeta _priorityMeta = const VerificationMeta(
    'priority',
  );
  @override
  late final GeneratedColumn<String> priority = GeneratedColumn<String>(
    'priority',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('must'),
  );
  static const VerificationMeta _estimatedSpoonsMeta = const VerificationMeta(
    'estimatedSpoons',
  );
  @override
  late final GeneratedColumn<int> estimatedSpoons = GeneratedColumn<int>(
    'estimated_spoons',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _actualSpoonsMeta = const VerificationMeta(
    'actualSpoons',
  );
  @override
  late final GeneratedColumn<int> actualSpoons = GeneratedColumn<int>(
    'actual_spoons',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isCompletedMeta = const VerificationMeta(
    'isCompleted',
  );
  @override
  late final GeneratedColumn<bool> isCompleted = GeneratedColumn<bool>(
    'is_completed',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_completed" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _heatWarningActiveMeta = const VerificationMeta(
    'heatWarningActive',
  );
  @override
  late final GeneratedColumn<bool> heatWarningActive = GeneratedColumn<bool>(
    'heat_warning_active',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("heat_warning_active" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    date,
    title,
    loadType,
    priority,
    estimatedSpoons,
    actualSpoons,
    isCompleted,
    heatWarningActive,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'pacing_tasks';
  @override
  VerificationContext validateIntegrity(
    Insertable<PacingTask> instance, {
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
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('load_type')) {
      context.handle(
        _loadTypeMeta,
        loadType.isAcceptableOrUnknown(data['load_type']!, _loadTypeMeta),
      );
    }
    if (data.containsKey('priority')) {
      context.handle(
        _priorityMeta,
        priority.isAcceptableOrUnknown(data['priority']!, _priorityMeta),
      );
    }
    if (data.containsKey('estimated_spoons')) {
      context.handle(
        _estimatedSpoonsMeta,
        estimatedSpoons.isAcceptableOrUnknown(
          data['estimated_spoons']!,
          _estimatedSpoonsMeta,
        ),
      );
    }
    if (data.containsKey('actual_spoons')) {
      context.handle(
        _actualSpoonsMeta,
        actualSpoons.isAcceptableOrUnknown(
          data['actual_spoons']!,
          _actualSpoonsMeta,
        ),
      );
    }
    if (data.containsKey('is_completed')) {
      context.handle(
        _isCompletedMeta,
        isCompleted.isAcceptableOrUnknown(
          data['is_completed']!,
          _isCompletedMeta,
        ),
      );
    }
    if (data.containsKey('heat_warning_active')) {
      context.handle(
        _heatWarningActiveMeta,
        heatWarningActive.isAcceptableOrUnknown(
          data['heat_warning_active']!,
          _heatWarningActiveMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PacingTask map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PacingTask(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      date: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}date'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      loadType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}load_type'],
      )!,
      priority: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}priority'],
      )!,
      estimatedSpoons: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}estimated_spoons'],
      )!,
      actualSpoons: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}actual_spoons'],
      ),
      isCompleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_completed'],
      )!,
      heatWarningActive: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}heat_warning_active'],
      )!,
    );
  }

  @override
  $PacingTasksTable createAlias(String alias) {
    return $PacingTasksTable(attachedDatabase, alias);
  }
}

class PacingTask extends DataClass implements Insertable<PacingTask> {
  final int id;
  final DateTime date;
  final String title;
  final String loadType;
  final String priority;
  final int estimatedSpoons;
  final int? actualSpoons;
  final bool isCompleted;
  final bool heatWarningActive;
  const PacingTask({
    required this.id,
    required this.date,
    required this.title,
    required this.loadType,
    required this.priority,
    required this.estimatedSpoons,
    this.actualSpoons,
    required this.isCompleted,
    required this.heatWarningActive,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['date'] = Variable<DateTime>(date);
    map['title'] = Variable<String>(title);
    map['load_type'] = Variable<String>(loadType);
    map['priority'] = Variable<String>(priority);
    map['estimated_spoons'] = Variable<int>(estimatedSpoons);
    if (!nullToAbsent || actualSpoons != null) {
      map['actual_spoons'] = Variable<int>(actualSpoons);
    }
    map['is_completed'] = Variable<bool>(isCompleted);
    map['heat_warning_active'] = Variable<bool>(heatWarningActive);
    return map;
  }

  PacingTasksCompanion toCompanion(bool nullToAbsent) {
    return PacingTasksCompanion(
      id: Value(id),
      date: Value(date),
      title: Value(title),
      loadType: Value(loadType),
      priority: Value(priority),
      estimatedSpoons: Value(estimatedSpoons),
      actualSpoons: actualSpoons == null && nullToAbsent
          ? const Value.absent()
          : Value(actualSpoons),
      isCompleted: Value(isCompleted),
      heatWarningActive: Value(heatWarningActive),
    );
  }

  factory PacingTask.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PacingTask(
      id: serializer.fromJson<int>(json['id']),
      date: serializer.fromJson<DateTime>(json['date']),
      title: serializer.fromJson<String>(json['title']),
      loadType: serializer.fromJson<String>(json['loadType']),
      priority: serializer.fromJson<String>(json['priority']),
      estimatedSpoons: serializer.fromJson<int>(json['estimatedSpoons']),
      actualSpoons: serializer.fromJson<int?>(json['actualSpoons']),
      isCompleted: serializer.fromJson<bool>(json['isCompleted']),
      heatWarningActive: serializer.fromJson<bool>(json['heatWarningActive']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'date': serializer.toJson<DateTime>(date),
      'title': serializer.toJson<String>(title),
      'loadType': serializer.toJson<String>(loadType),
      'priority': serializer.toJson<String>(priority),
      'estimatedSpoons': serializer.toJson<int>(estimatedSpoons),
      'actualSpoons': serializer.toJson<int?>(actualSpoons),
      'isCompleted': serializer.toJson<bool>(isCompleted),
      'heatWarningActive': serializer.toJson<bool>(heatWarningActive),
    };
  }

  PacingTask copyWith({
    int? id,
    DateTime? date,
    String? title,
    String? loadType,
    String? priority,
    int? estimatedSpoons,
    Value<int?> actualSpoons = const Value.absent(),
    bool? isCompleted,
    bool? heatWarningActive,
  }) => PacingTask(
    id: id ?? this.id,
    date: date ?? this.date,
    title: title ?? this.title,
    loadType: loadType ?? this.loadType,
    priority: priority ?? this.priority,
    estimatedSpoons: estimatedSpoons ?? this.estimatedSpoons,
    actualSpoons: actualSpoons.present ? actualSpoons.value : this.actualSpoons,
    isCompleted: isCompleted ?? this.isCompleted,
    heatWarningActive: heatWarningActive ?? this.heatWarningActive,
  );
  PacingTask copyWithCompanion(PacingTasksCompanion data) {
    return PacingTask(
      id: data.id.present ? data.id.value : this.id,
      date: data.date.present ? data.date.value : this.date,
      title: data.title.present ? data.title.value : this.title,
      loadType: data.loadType.present ? data.loadType.value : this.loadType,
      priority: data.priority.present ? data.priority.value : this.priority,
      estimatedSpoons: data.estimatedSpoons.present
          ? data.estimatedSpoons.value
          : this.estimatedSpoons,
      actualSpoons: data.actualSpoons.present
          ? data.actualSpoons.value
          : this.actualSpoons,
      isCompleted: data.isCompleted.present
          ? data.isCompleted.value
          : this.isCompleted,
      heatWarningActive: data.heatWarningActive.present
          ? data.heatWarningActive.value
          : this.heatWarningActive,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PacingTask(')
          ..write('id: $id, ')
          ..write('date: $date, ')
          ..write('title: $title, ')
          ..write('loadType: $loadType, ')
          ..write('priority: $priority, ')
          ..write('estimatedSpoons: $estimatedSpoons, ')
          ..write('actualSpoons: $actualSpoons, ')
          ..write('isCompleted: $isCompleted, ')
          ..write('heatWarningActive: $heatWarningActive')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    date,
    title,
    loadType,
    priority,
    estimatedSpoons,
    actualSpoons,
    isCompleted,
    heatWarningActive,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PacingTask &&
          other.id == this.id &&
          other.date == this.date &&
          other.title == this.title &&
          other.loadType == this.loadType &&
          other.priority == this.priority &&
          other.estimatedSpoons == this.estimatedSpoons &&
          other.actualSpoons == this.actualSpoons &&
          other.isCompleted == this.isCompleted &&
          other.heatWarningActive == this.heatWarningActive);
}

class PacingTasksCompanion extends UpdateCompanion<PacingTask> {
  final Value<int> id;
  final Value<DateTime> date;
  final Value<String> title;
  final Value<String> loadType;
  final Value<String> priority;
  final Value<int> estimatedSpoons;
  final Value<int?> actualSpoons;
  final Value<bool> isCompleted;
  final Value<bool> heatWarningActive;
  const PacingTasksCompanion({
    this.id = const Value.absent(),
    this.date = const Value.absent(),
    this.title = const Value.absent(),
    this.loadType = const Value.absent(),
    this.priority = const Value.absent(),
    this.estimatedSpoons = const Value.absent(),
    this.actualSpoons = const Value.absent(),
    this.isCompleted = const Value.absent(),
    this.heatWarningActive = const Value.absent(),
  });
  PacingTasksCompanion.insert({
    this.id = const Value.absent(),
    required DateTime date,
    required String title,
    this.loadType = const Value.absent(),
    this.priority = const Value.absent(),
    this.estimatedSpoons = const Value.absent(),
    this.actualSpoons = const Value.absent(),
    this.isCompleted = const Value.absent(),
    this.heatWarningActive = const Value.absent(),
  }) : date = Value(date),
       title = Value(title);
  static Insertable<PacingTask> custom({
    Expression<int>? id,
    Expression<DateTime>? date,
    Expression<String>? title,
    Expression<String>? loadType,
    Expression<String>? priority,
    Expression<int>? estimatedSpoons,
    Expression<int>? actualSpoons,
    Expression<bool>? isCompleted,
    Expression<bool>? heatWarningActive,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (date != null) 'date': date,
      if (title != null) 'title': title,
      if (loadType != null) 'load_type': loadType,
      if (priority != null) 'priority': priority,
      if (estimatedSpoons != null) 'estimated_spoons': estimatedSpoons,
      if (actualSpoons != null) 'actual_spoons': actualSpoons,
      if (isCompleted != null) 'is_completed': isCompleted,
      if (heatWarningActive != null) 'heat_warning_active': heatWarningActive,
    });
  }

  PacingTasksCompanion copyWith({
    Value<int>? id,
    Value<DateTime>? date,
    Value<String>? title,
    Value<String>? loadType,
    Value<String>? priority,
    Value<int>? estimatedSpoons,
    Value<int?>? actualSpoons,
    Value<bool>? isCompleted,
    Value<bool>? heatWarningActive,
  }) {
    return PacingTasksCompanion(
      id: id ?? this.id,
      date: date ?? this.date,
      title: title ?? this.title,
      loadType: loadType ?? this.loadType,
      priority: priority ?? this.priority,
      estimatedSpoons: estimatedSpoons ?? this.estimatedSpoons,
      actualSpoons: actualSpoons ?? this.actualSpoons,
      isCompleted: isCompleted ?? this.isCompleted,
      heatWarningActive: heatWarningActive ?? this.heatWarningActive,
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
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (loadType.present) {
      map['load_type'] = Variable<String>(loadType.value);
    }
    if (priority.present) {
      map['priority'] = Variable<String>(priority.value);
    }
    if (estimatedSpoons.present) {
      map['estimated_spoons'] = Variable<int>(estimatedSpoons.value);
    }
    if (actualSpoons.present) {
      map['actual_spoons'] = Variable<int>(actualSpoons.value);
    }
    if (isCompleted.present) {
      map['is_completed'] = Variable<bool>(isCompleted.value);
    }
    if (heatWarningActive.present) {
      map['heat_warning_active'] = Variable<bool>(heatWarningActive.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PacingTasksCompanion(')
          ..write('id: $id, ')
          ..write('date: $date, ')
          ..write('title: $title, ')
          ..write('loadType: $loadType, ')
          ..write('priority: $priority, ')
          ..write('estimatedSpoons: $estimatedSpoons, ')
          ..write('actualSpoons: $actualSpoons, ')
          ..write('isCompleted: $isCompleted, ')
          ..write('heatWarningActive: $heatWarningActive')
          ..write(')'))
        .toString();
  }
}

class $MfisCheckInsTable extends MfisCheckIns
    with TableInfo<$MfisCheckInsTable, MfisCheckIn> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MfisCheckInsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _totalScoreMeta = const VerificationMeta(
    'totalScore',
  );
  @override
  late final GeneratedColumn<int> totalScore = GeneratedColumn<int>(
    'total_score',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _physicalScoreMeta = const VerificationMeta(
    'physicalScore',
  );
  @override
  late final GeneratedColumn<int> physicalScore = GeneratedColumn<int>(
    'physical_score',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _cognitiveScoreMeta = const VerificationMeta(
    'cognitiveScore',
  );
  @override
  late final GeneratedColumn<int> cognitiveScore = GeneratedColumn<int>(
    'cognitive_score',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _psychosocialScoreMeta = const VerificationMeta(
    'psychosocialScore',
  );
  @override
  late final GeneratedColumn<int> psychosocialScore = GeneratedColumn<int>(
    'psychosocial_score',
    aliasedName,
    false,
    type: DriftSqlType.int,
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
    completedAt,
    totalScore,
    physicalScore,
    cognitiveScore,
    psychosocialScore,
    notes,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'mfis_check_ins';
  @override
  VerificationContext validateIntegrity(
    Insertable<MfisCheckIn> instance, {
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
    if (data.containsKey('total_score')) {
      context.handle(
        _totalScoreMeta,
        totalScore.isAcceptableOrUnknown(data['total_score']!, _totalScoreMeta),
      );
    } else if (isInserting) {
      context.missing(_totalScoreMeta);
    }
    if (data.containsKey('physical_score')) {
      context.handle(
        _physicalScoreMeta,
        physicalScore.isAcceptableOrUnknown(
          data['physical_score']!,
          _physicalScoreMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_physicalScoreMeta);
    }
    if (data.containsKey('cognitive_score')) {
      context.handle(
        _cognitiveScoreMeta,
        cognitiveScore.isAcceptableOrUnknown(
          data['cognitive_score']!,
          _cognitiveScoreMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_cognitiveScoreMeta);
    }
    if (data.containsKey('psychosocial_score')) {
      context.handle(
        _psychosocialScoreMeta,
        psychosocialScore.isAcceptableOrUnknown(
          data['psychosocial_score']!,
          _psychosocialScoreMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_psychosocialScoreMeta);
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
  MfisCheckIn map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MfisCheckIn(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      completedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}completed_at'],
      )!,
      totalScore: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}total_score'],
      )!,
      physicalScore: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}physical_score'],
      )!,
      cognitiveScore: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}cognitive_score'],
      )!,
      psychosocialScore: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}psychosocial_score'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      )!,
    );
  }

  @override
  $MfisCheckInsTable createAlias(String alias) {
    return $MfisCheckInsTable(attachedDatabase, alias);
  }
}

class MfisCheckIn extends DataClass implements Insertable<MfisCheckIn> {
  final int id;
  final DateTime completedAt;
  final int totalScore;
  final int physicalScore;
  final int cognitiveScore;
  final int psychosocialScore;
  final String notes;
  const MfisCheckIn({
    required this.id,
    required this.completedAt,
    required this.totalScore,
    required this.physicalScore,
    required this.cognitiveScore,
    required this.psychosocialScore,
    required this.notes,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['completed_at'] = Variable<DateTime>(completedAt);
    map['total_score'] = Variable<int>(totalScore);
    map['physical_score'] = Variable<int>(physicalScore);
    map['cognitive_score'] = Variable<int>(cognitiveScore);
    map['psychosocial_score'] = Variable<int>(psychosocialScore);
    map['notes'] = Variable<String>(notes);
    return map;
  }

  MfisCheckInsCompanion toCompanion(bool nullToAbsent) {
    return MfisCheckInsCompanion(
      id: Value(id),
      completedAt: Value(completedAt),
      totalScore: Value(totalScore),
      physicalScore: Value(physicalScore),
      cognitiveScore: Value(cognitiveScore),
      psychosocialScore: Value(psychosocialScore),
      notes: Value(notes),
    );
  }

  factory MfisCheckIn.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MfisCheckIn(
      id: serializer.fromJson<int>(json['id']),
      completedAt: serializer.fromJson<DateTime>(json['completedAt']),
      totalScore: serializer.fromJson<int>(json['totalScore']),
      physicalScore: serializer.fromJson<int>(json['physicalScore']),
      cognitiveScore: serializer.fromJson<int>(json['cognitiveScore']),
      psychosocialScore: serializer.fromJson<int>(json['psychosocialScore']),
      notes: serializer.fromJson<String>(json['notes']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'completedAt': serializer.toJson<DateTime>(completedAt),
      'totalScore': serializer.toJson<int>(totalScore),
      'physicalScore': serializer.toJson<int>(physicalScore),
      'cognitiveScore': serializer.toJson<int>(cognitiveScore),
      'psychosocialScore': serializer.toJson<int>(psychosocialScore),
      'notes': serializer.toJson<String>(notes),
    };
  }

  MfisCheckIn copyWith({
    int? id,
    DateTime? completedAt,
    int? totalScore,
    int? physicalScore,
    int? cognitiveScore,
    int? psychosocialScore,
    String? notes,
  }) => MfisCheckIn(
    id: id ?? this.id,
    completedAt: completedAt ?? this.completedAt,
    totalScore: totalScore ?? this.totalScore,
    physicalScore: physicalScore ?? this.physicalScore,
    cognitiveScore: cognitiveScore ?? this.cognitiveScore,
    psychosocialScore: psychosocialScore ?? this.psychosocialScore,
    notes: notes ?? this.notes,
  );
  MfisCheckIn copyWithCompanion(MfisCheckInsCompanion data) {
    return MfisCheckIn(
      id: data.id.present ? data.id.value : this.id,
      completedAt: data.completedAt.present
          ? data.completedAt.value
          : this.completedAt,
      totalScore: data.totalScore.present
          ? data.totalScore.value
          : this.totalScore,
      physicalScore: data.physicalScore.present
          ? data.physicalScore.value
          : this.physicalScore,
      cognitiveScore: data.cognitiveScore.present
          ? data.cognitiveScore.value
          : this.cognitiveScore,
      psychosocialScore: data.psychosocialScore.present
          ? data.psychosocialScore.value
          : this.psychosocialScore,
      notes: data.notes.present ? data.notes.value : this.notes,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MfisCheckIn(')
          ..write('id: $id, ')
          ..write('completedAt: $completedAt, ')
          ..write('totalScore: $totalScore, ')
          ..write('physicalScore: $physicalScore, ')
          ..write('cognitiveScore: $cognitiveScore, ')
          ..write('psychosocialScore: $psychosocialScore, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    completedAt,
    totalScore,
    physicalScore,
    cognitiveScore,
    psychosocialScore,
    notes,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MfisCheckIn &&
          other.id == this.id &&
          other.completedAt == this.completedAt &&
          other.totalScore == this.totalScore &&
          other.physicalScore == this.physicalScore &&
          other.cognitiveScore == this.cognitiveScore &&
          other.psychosocialScore == this.psychosocialScore &&
          other.notes == this.notes);
}

class MfisCheckInsCompanion extends UpdateCompanion<MfisCheckIn> {
  final Value<int> id;
  final Value<DateTime> completedAt;
  final Value<int> totalScore;
  final Value<int> physicalScore;
  final Value<int> cognitiveScore;
  final Value<int> psychosocialScore;
  final Value<String> notes;
  const MfisCheckInsCompanion({
    this.id = const Value.absent(),
    this.completedAt = const Value.absent(),
    this.totalScore = const Value.absent(),
    this.physicalScore = const Value.absent(),
    this.cognitiveScore = const Value.absent(),
    this.psychosocialScore = const Value.absent(),
    this.notes = const Value.absent(),
  });
  MfisCheckInsCompanion.insert({
    this.id = const Value.absent(),
    required DateTime completedAt,
    required int totalScore,
    required int physicalScore,
    required int cognitiveScore,
    required int psychosocialScore,
    this.notes = const Value.absent(),
  }) : completedAt = Value(completedAt),
       totalScore = Value(totalScore),
       physicalScore = Value(physicalScore),
       cognitiveScore = Value(cognitiveScore),
       psychosocialScore = Value(psychosocialScore);
  static Insertable<MfisCheckIn> custom({
    Expression<int>? id,
    Expression<DateTime>? completedAt,
    Expression<int>? totalScore,
    Expression<int>? physicalScore,
    Expression<int>? cognitiveScore,
    Expression<int>? psychosocialScore,
    Expression<String>? notes,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (completedAt != null) 'completed_at': completedAt,
      if (totalScore != null) 'total_score': totalScore,
      if (physicalScore != null) 'physical_score': physicalScore,
      if (cognitiveScore != null) 'cognitive_score': cognitiveScore,
      if (psychosocialScore != null) 'psychosocial_score': psychosocialScore,
      if (notes != null) 'notes': notes,
    });
  }

  MfisCheckInsCompanion copyWith({
    Value<int>? id,
    Value<DateTime>? completedAt,
    Value<int>? totalScore,
    Value<int>? physicalScore,
    Value<int>? cognitiveScore,
    Value<int>? psychosocialScore,
    Value<String>? notes,
  }) {
    return MfisCheckInsCompanion(
      id: id ?? this.id,
      completedAt: completedAt ?? this.completedAt,
      totalScore: totalScore ?? this.totalScore,
      physicalScore: physicalScore ?? this.physicalScore,
      cognitiveScore: cognitiveScore ?? this.cognitiveScore,
      psychosocialScore: psychosocialScore ?? this.psychosocialScore,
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
    if (totalScore.present) {
      map['total_score'] = Variable<int>(totalScore.value);
    }
    if (physicalScore.present) {
      map['physical_score'] = Variable<int>(physicalScore.value);
    }
    if (cognitiveScore.present) {
      map['cognitive_score'] = Variable<int>(cognitiveScore.value);
    }
    if (psychosocialScore.present) {
      map['psychosocial_score'] = Variable<int>(psychosocialScore.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MfisCheckInsCompanion(')
          ..write('id: $id, ')
          ..write('completedAt: $completedAt, ')
          ..write('totalScore: $totalScore, ')
          ..write('physicalScore: $physicalScore, ')
          ..write('cognitiveScore: $cognitiveScore, ')
          ..write('psychosocialScore: $psychosocialScore, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }
}

class $DailyMissionsTable extends DailyMissions
    with TableInfo<$DailyMissionsTable, DailyMission> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DailyMissionsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _dateKeyMeta = const VerificationMeta(
    'dateKey',
  );
  @override
  late final GeneratedColumn<String> dateKey = GeneratedColumn<String>(
    'date_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _slotIndexMeta = const VerificationMeta(
    'slotIndex',
  );
  @override
  late final GeneratedColumn<int> slotIndex = GeneratedColumn<int>(
    'slot_index',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _missionIdMeta = const VerificationMeta(
    'missionId',
  );
  @override
  late final GeneratedColumn<String> missionId = GeneratedColumn<String>(
    'mission_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _customTitleMeta = const VerificationMeta(
    'customTitle',
  );
  @override
  late final GeneratedColumn<String> customTitle = GeneratedColumn<String>(
    'custom_title',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _customBenefitMeta = const VerificationMeta(
    'customBenefit',
  );
  @override
  late final GeneratedColumn<String> customBenefit = GeneratedColumn<String>(
    'custom_benefit',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isCompletedMeta = const VerificationMeta(
    'isCompleted',
  );
  @override
  late final GeneratedColumn<bool> isCompleted = GeneratedColumn<bool>(
    'is_completed',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_completed" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _completedAtMeta = const VerificationMeta(
    'completedAt',
  );
  @override
  late final GeneratedColumn<DateTime> completedAt = GeneratedColumn<DateTime>(
    'completed_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    dateKey,
    slotIndex,
    missionId,
    customTitle,
    customBenefit,
    isCompleted,
    completedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'daily_missions';
  @override
  VerificationContext validateIntegrity(
    Insertable<DailyMission> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('date_key')) {
      context.handle(
        _dateKeyMeta,
        dateKey.isAcceptableOrUnknown(data['date_key']!, _dateKeyMeta),
      );
    } else if (isInserting) {
      context.missing(_dateKeyMeta);
    }
    if (data.containsKey('slot_index')) {
      context.handle(
        _slotIndexMeta,
        slotIndex.isAcceptableOrUnknown(data['slot_index']!, _slotIndexMeta),
      );
    } else if (isInserting) {
      context.missing(_slotIndexMeta);
    }
    if (data.containsKey('mission_id')) {
      context.handle(
        _missionIdMeta,
        missionId.isAcceptableOrUnknown(data['mission_id']!, _missionIdMeta),
      );
    } else if (isInserting) {
      context.missing(_missionIdMeta);
    }
    if (data.containsKey('custom_title')) {
      context.handle(
        _customTitleMeta,
        customTitle.isAcceptableOrUnknown(
          data['custom_title']!,
          _customTitleMeta,
        ),
      );
    }
    if (data.containsKey('custom_benefit')) {
      context.handle(
        _customBenefitMeta,
        customBenefit.isAcceptableOrUnknown(
          data['custom_benefit']!,
          _customBenefitMeta,
        ),
      );
    }
    if (data.containsKey('is_completed')) {
      context.handle(
        _isCompletedMeta,
        isCompleted.isAcceptableOrUnknown(
          data['is_completed']!,
          _isCompletedMeta,
        ),
      );
    }
    if (data.containsKey('completed_at')) {
      context.handle(
        _completedAtMeta,
        completedAt.isAcceptableOrUnknown(
          data['completed_at']!,
          _completedAtMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  DailyMission map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DailyMission(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      dateKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}date_key'],
      )!,
      slotIndex: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}slot_index'],
      )!,
      missionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}mission_id'],
      )!,
      customTitle: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}custom_title'],
      ),
      customBenefit: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}custom_benefit'],
      ),
      isCompleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_completed'],
      )!,
      completedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}completed_at'],
      ),
    );
  }

  @override
  $DailyMissionsTable createAlias(String alias) {
    return $DailyMissionsTable(attachedDatabase, alias);
  }
}

class DailyMission extends DataClass implements Insertable<DailyMission> {
  final int id;
  final String dateKey;
  final int slotIndex;
  final String missionId;
  final String? customTitle;
  final String? customBenefit;
  final bool isCompleted;
  final DateTime? completedAt;
  const DailyMission({
    required this.id,
    required this.dateKey,
    required this.slotIndex,
    required this.missionId,
    this.customTitle,
    this.customBenefit,
    required this.isCompleted,
    this.completedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['date_key'] = Variable<String>(dateKey);
    map['slot_index'] = Variable<int>(slotIndex);
    map['mission_id'] = Variable<String>(missionId);
    if (!nullToAbsent || customTitle != null) {
      map['custom_title'] = Variable<String>(customTitle);
    }
    if (!nullToAbsent || customBenefit != null) {
      map['custom_benefit'] = Variable<String>(customBenefit);
    }
    map['is_completed'] = Variable<bool>(isCompleted);
    if (!nullToAbsent || completedAt != null) {
      map['completed_at'] = Variable<DateTime>(completedAt);
    }
    return map;
  }

  DailyMissionsCompanion toCompanion(bool nullToAbsent) {
    return DailyMissionsCompanion(
      id: Value(id),
      dateKey: Value(dateKey),
      slotIndex: Value(slotIndex),
      missionId: Value(missionId),
      customTitle: customTitle == null && nullToAbsent
          ? const Value.absent()
          : Value(customTitle),
      customBenefit: customBenefit == null && nullToAbsent
          ? const Value.absent()
          : Value(customBenefit),
      isCompleted: Value(isCompleted),
      completedAt: completedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(completedAt),
    );
  }

  factory DailyMission.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DailyMission(
      id: serializer.fromJson<int>(json['id']),
      dateKey: serializer.fromJson<String>(json['dateKey']),
      slotIndex: serializer.fromJson<int>(json['slotIndex']),
      missionId: serializer.fromJson<String>(json['missionId']),
      customTitle: serializer.fromJson<String?>(json['customTitle']),
      customBenefit: serializer.fromJson<String?>(json['customBenefit']),
      isCompleted: serializer.fromJson<bool>(json['isCompleted']),
      completedAt: serializer.fromJson<DateTime?>(json['completedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'dateKey': serializer.toJson<String>(dateKey),
      'slotIndex': serializer.toJson<int>(slotIndex),
      'missionId': serializer.toJson<String>(missionId),
      'customTitle': serializer.toJson<String?>(customTitle),
      'customBenefit': serializer.toJson<String?>(customBenefit),
      'isCompleted': serializer.toJson<bool>(isCompleted),
      'completedAt': serializer.toJson<DateTime?>(completedAt),
    };
  }

  DailyMission copyWith({
    int? id,
    String? dateKey,
    int? slotIndex,
    String? missionId,
    Value<String?> customTitle = const Value.absent(),
    Value<String?> customBenefit = const Value.absent(),
    bool? isCompleted,
    Value<DateTime?> completedAt = const Value.absent(),
  }) => DailyMission(
    id: id ?? this.id,
    dateKey: dateKey ?? this.dateKey,
    slotIndex: slotIndex ?? this.slotIndex,
    missionId: missionId ?? this.missionId,
    customTitle: customTitle.present ? customTitle.value : this.customTitle,
    customBenefit: customBenefit.present
        ? customBenefit.value
        : this.customBenefit,
    isCompleted: isCompleted ?? this.isCompleted,
    completedAt: completedAt.present ? completedAt.value : this.completedAt,
  );
  DailyMission copyWithCompanion(DailyMissionsCompanion data) {
    return DailyMission(
      id: data.id.present ? data.id.value : this.id,
      dateKey: data.dateKey.present ? data.dateKey.value : this.dateKey,
      slotIndex: data.slotIndex.present ? data.slotIndex.value : this.slotIndex,
      missionId: data.missionId.present ? data.missionId.value : this.missionId,
      customTitle: data.customTitle.present
          ? data.customTitle.value
          : this.customTitle,
      customBenefit: data.customBenefit.present
          ? data.customBenefit.value
          : this.customBenefit,
      isCompleted: data.isCompleted.present
          ? data.isCompleted.value
          : this.isCompleted,
      completedAt: data.completedAt.present
          ? data.completedAt.value
          : this.completedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DailyMission(')
          ..write('id: $id, ')
          ..write('dateKey: $dateKey, ')
          ..write('slotIndex: $slotIndex, ')
          ..write('missionId: $missionId, ')
          ..write('customTitle: $customTitle, ')
          ..write('customBenefit: $customBenefit, ')
          ..write('isCompleted: $isCompleted, ')
          ..write('completedAt: $completedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    dateKey,
    slotIndex,
    missionId,
    customTitle,
    customBenefit,
    isCompleted,
    completedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DailyMission &&
          other.id == this.id &&
          other.dateKey == this.dateKey &&
          other.slotIndex == this.slotIndex &&
          other.missionId == this.missionId &&
          other.customTitle == this.customTitle &&
          other.customBenefit == this.customBenefit &&
          other.isCompleted == this.isCompleted &&
          other.completedAt == this.completedAt);
}

class DailyMissionsCompanion extends UpdateCompanion<DailyMission> {
  final Value<int> id;
  final Value<String> dateKey;
  final Value<int> slotIndex;
  final Value<String> missionId;
  final Value<String?> customTitle;
  final Value<String?> customBenefit;
  final Value<bool> isCompleted;
  final Value<DateTime?> completedAt;
  const DailyMissionsCompanion({
    this.id = const Value.absent(),
    this.dateKey = const Value.absent(),
    this.slotIndex = const Value.absent(),
    this.missionId = const Value.absent(),
    this.customTitle = const Value.absent(),
    this.customBenefit = const Value.absent(),
    this.isCompleted = const Value.absent(),
    this.completedAt = const Value.absent(),
  });
  DailyMissionsCompanion.insert({
    this.id = const Value.absent(),
    required String dateKey,
    required int slotIndex,
    required String missionId,
    this.customTitle = const Value.absent(),
    this.customBenefit = const Value.absent(),
    this.isCompleted = const Value.absent(),
    this.completedAt = const Value.absent(),
  }) : dateKey = Value(dateKey),
       slotIndex = Value(slotIndex),
       missionId = Value(missionId);
  static Insertable<DailyMission> custom({
    Expression<int>? id,
    Expression<String>? dateKey,
    Expression<int>? slotIndex,
    Expression<String>? missionId,
    Expression<String>? customTitle,
    Expression<String>? customBenefit,
    Expression<bool>? isCompleted,
    Expression<DateTime>? completedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (dateKey != null) 'date_key': dateKey,
      if (slotIndex != null) 'slot_index': slotIndex,
      if (missionId != null) 'mission_id': missionId,
      if (customTitle != null) 'custom_title': customTitle,
      if (customBenefit != null) 'custom_benefit': customBenefit,
      if (isCompleted != null) 'is_completed': isCompleted,
      if (completedAt != null) 'completed_at': completedAt,
    });
  }

  DailyMissionsCompanion copyWith({
    Value<int>? id,
    Value<String>? dateKey,
    Value<int>? slotIndex,
    Value<String>? missionId,
    Value<String?>? customTitle,
    Value<String?>? customBenefit,
    Value<bool>? isCompleted,
    Value<DateTime?>? completedAt,
  }) {
    return DailyMissionsCompanion(
      id: id ?? this.id,
      dateKey: dateKey ?? this.dateKey,
      slotIndex: slotIndex ?? this.slotIndex,
      missionId: missionId ?? this.missionId,
      customTitle: customTitle ?? this.customTitle,
      customBenefit: customBenefit ?? this.customBenefit,
      isCompleted: isCompleted ?? this.isCompleted,
      completedAt: completedAt ?? this.completedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (dateKey.present) {
      map['date_key'] = Variable<String>(dateKey.value);
    }
    if (slotIndex.present) {
      map['slot_index'] = Variable<int>(slotIndex.value);
    }
    if (missionId.present) {
      map['mission_id'] = Variable<String>(missionId.value);
    }
    if (customTitle.present) {
      map['custom_title'] = Variable<String>(customTitle.value);
    }
    if (customBenefit.present) {
      map['custom_benefit'] = Variable<String>(customBenefit.value);
    }
    if (isCompleted.present) {
      map['is_completed'] = Variable<bool>(isCompleted.value);
    }
    if (completedAt.present) {
      map['completed_at'] = Variable<DateTime>(completedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DailyMissionsCompanion(')
          ..write('id: $id, ')
          ..write('dateKey: $dateKey, ')
          ..write('slotIndex: $slotIndex, ')
          ..write('missionId: $missionId, ')
          ..write('customTitle: $customTitle, ')
          ..write('customBenefit: $customBenefit, ')
          ..write('isCompleted: $isCompleted, ')
          ..write('completedAt: $completedAt')
          ..write(')'))
        .toString();
  }
}

class $MorningCheckInsTable extends MorningCheckIns
    with TableInfo<$MorningCheckInsTable, MorningCheckIn> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MorningCheckInsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _dateKeyMeta = const VerificationMeta(
    'dateKey',
  );
  @override
  late final GeneratedColumn<String> dateKey = GeneratedColumn<String>(
    'date_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _bedtimeMinutesMeta = const VerificationMeta(
    'bedtimeMinutes',
  );
  @override
  late final GeneratedColumn<int> bedtimeMinutes = GeneratedColumn<int>(
    'bedtime_minutes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _wakeTimeMinutesMeta = const VerificationMeta(
    'wakeTimeMinutes',
  );
  @override
  late final GeneratedColumn<int> wakeTimeMinutes = GeneratedColumn<int>(
    'wake_time_minutes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sleepOnsetMinutesMeta = const VerificationMeta(
    'sleepOnsetMinutes',
  );
  @override
  late final GeneratedColumn<int> sleepOnsetMinutes = GeneratedColumn<int>(
    'sleep_onset_minutes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(15),
  );
  static const VerificationMeta _awakeningsCountMeta = const VerificationMeta(
    'awakeningsCount',
  );
  @override
  late final GeneratedColumn<int> awakeningsCount = GeneratedColumn<int>(
    'awakenings_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _wasoMinutesMeta = const VerificationMeta(
    'wasoMinutes',
  );
  @override
  late final GeneratedColumn<int> wasoMinutes = GeneratedColumn<int>(
    'waso_minutes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _sleepQualityMeta = const VerificationMeta(
    'sleepQuality',
  );
  @override
  late final GeneratedColumn<int> sleepQuality = GeneratedColumn<int>(
    'sleep_quality',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _refreshedScoreMeta = const VerificationMeta(
    'refreshedScore',
  );
  @override
  late final GeneratedColumn<int> refreshedScore = GeneratedColumn<int>(
    'refreshed_score',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _energyLevelMeta = const VerificationMeta(
    'energyLevel',
  );
  @override
  late final GeneratedColumn<int> energyLevel = GeneratedColumn<int>(
    'energy_level',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _readinessLevelMeta = const VerificationMeta(
    'readinessLevel',
  );
  @override
  late final GeneratedColumn<int> readinessLevel = GeneratedColumn<int>(
    'readiness_level',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _disruptorsJsonMeta = const VerificationMeta(
    'disruptorsJson',
  );
  @override
  late final GeneratedColumn<String> disruptorsJson = GeneratedColumn<String>(
    'disruptors_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  static const VerificationMeta _todosJsonMeta = const VerificationMeta(
    'todosJson',
  );
  @override
  late final GeneratedColumn<String> todosJson = GeneratedColumn<String>(
    'todos_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    dateKey,
    createdAt,
    bedtimeMinutes,
    wakeTimeMinutes,
    sleepOnsetMinutes,
    awakeningsCount,
    wasoMinutes,
    sleepQuality,
    refreshedScore,
    energyLevel,
    readinessLevel,
    disruptorsJson,
    todosJson,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'morning_check_ins';
  @override
  VerificationContext validateIntegrity(
    Insertable<MorningCheckIn> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('date_key')) {
      context.handle(
        _dateKeyMeta,
        dateKey.isAcceptableOrUnknown(data['date_key']!, _dateKeyMeta),
      );
    } else if (isInserting) {
      context.missing(_dateKeyMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('bedtime_minutes')) {
      context.handle(
        _bedtimeMinutesMeta,
        bedtimeMinutes.isAcceptableOrUnknown(
          data['bedtime_minutes']!,
          _bedtimeMinutesMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_bedtimeMinutesMeta);
    }
    if (data.containsKey('wake_time_minutes')) {
      context.handle(
        _wakeTimeMinutesMeta,
        wakeTimeMinutes.isAcceptableOrUnknown(
          data['wake_time_minutes']!,
          _wakeTimeMinutesMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_wakeTimeMinutesMeta);
    }
    if (data.containsKey('sleep_onset_minutes')) {
      context.handle(
        _sleepOnsetMinutesMeta,
        sleepOnsetMinutes.isAcceptableOrUnknown(
          data['sleep_onset_minutes']!,
          _sleepOnsetMinutesMeta,
        ),
      );
    }
    if (data.containsKey('awakenings_count')) {
      context.handle(
        _awakeningsCountMeta,
        awakeningsCount.isAcceptableOrUnknown(
          data['awakenings_count']!,
          _awakeningsCountMeta,
        ),
      );
    }
    if (data.containsKey('waso_minutes')) {
      context.handle(
        _wasoMinutesMeta,
        wasoMinutes.isAcceptableOrUnknown(
          data['waso_minutes']!,
          _wasoMinutesMeta,
        ),
      );
    }
    if (data.containsKey('sleep_quality')) {
      context.handle(
        _sleepQualityMeta,
        sleepQuality.isAcceptableOrUnknown(
          data['sleep_quality']!,
          _sleepQualityMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_sleepQualityMeta);
    }
    if (data.containsKey('refreshed_score')) {
      context.handle(
        _refreshedScoreMeta,
        refreshedScore.isAcceptableOrUnknown(
          data['refreshed_score']!,
          _refreshedScoreMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_refreshedScoreMeta);
    }
    if (data.containsKey('energy_level')) {
      context.handle(
        _energyLevelMeta,
        energyLevel.isAcceptableOrUnknown(
          data['energy_level']!,
          _energyLevelMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_energyLevelMeta);
    }
    if (data.containsKey('readiness_level')) {
      context.handle(
        _readinessLevelMeta,
        readinessLevel.isAcceptableOrUnknown(
          data['readiness_level']!,
          _readinessLevelMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_readinessLevelMeta);
    }
    if (data.containsKey('disruptors_json')) {
      context.handle(
        _disruptorsJsonMeta,
        disruptorsJson.isAcceptableOrUnknown(
          data['disruptors_json']!,
          _disruptorsJsonMeta,
        ),
      );
    }
    if (data.containsKey('todos_json')) {
      context.handle(
        _todosJsonMeta,
        todosJson.isAcceptableOrUnknown(data['todos_json']!, _todosJsonMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MorningCheckIn map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MorningCheckIn(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      dateKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}date_key'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      bedtimeMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}bedtime_minutes'],
      )!,
      wakeTimeMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}wake_time_minutes'],
      )!,
      sleepOnsetMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sleep_onset_minutes'],
      )!,
      awakeningsCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}awakenings_count'],
      )!,
      wasoMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}waso_minutes'],
      )!,
      sleepQuality: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sleep_quality'],
      )!,
      refreshedScore: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}refreshed_score'],
      )!,
      energyLevel: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}energy_level'],
      )!,
      readinessLevel: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}readiness_level'],
      )!,
      disruptorsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}disruptors_json'],
      )!,
      todosJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}todos_json'],
      )!,
    );
  }

  @override
  $MorningCheckInsTable createAlias(String alias) {
    return $MorningCheckInsTable(attachedDatabase, alias);
  }
}

class MorningCheckIn extends DataClass implements Insertable<MorningCheckIn> {
  final int id;
  final String dateKey;
  final DateTime createdAt;
  final int bedtimeMinutes;
  final int wakeTimeMinutes;
  final int sleepOnsetMinutes;
  final int awakeningsCount;
  final int wasoMinutes;
  final int sleepQuality;
  final int refreshedScore;
  final int energyLevel;
  final int readinessLevel;
  final String disruptorsJson;
  final String todosJson;
  const MorningCheckIn({
    required this.id,
    required this.dateKey,
    required this.createdAt,
    required this.bedtimeMinutes,
    required this.wakeTimeMinutes,
    required this.sleepOnsetMinutes,
    required this.awakeningsCount,
    required this.wasoMinutes,
    required this.sleepQuality,
    required this.refreshedScore,
    required this.energyLevel,
    required this.readinessLevel,
    required this.disruptorsJson,
    required this.todosJson,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['date_key'] = Variable<String>(dateKey);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['bedtime_minutes'] = Variable<int>(bedtimeMinutes);
    map['wake_time_minutes'] = Variable<int>(wakeTimeMinutes);
    map['sleep_onset_minutes'] = Variable<int>(sleepOnsetMinutes);
    map['awakenings_count'] = Variable<int>(awakeningsCount);
    map['waso_minutes'] = Variable<int>(wasoMinutes);
    map['sleep_quality'] = Variable<int>(sleepQuality);
    map['refreshed_score'] = Variable<int>(refreshedScore);
    map['energy_level'] = Variable<int>(energyLevel);
    map['readiness_level'] = Variable<int>(readinessLevel);
    map['disruptors_json'] = Variable<String>(disruptorsJson);
    map['todos_json'] = Variable<String>(todosJson);
    return map;
  }

  MorningCheckInsCompanion toCompanion(bool nullToAbsent) {
    return MorningCheckInsCompanion(
      id: Value(id),
      dateKey: Value(dateKey),
      createdAt: Value(createdAt),
      bedtimeMinutes: Value(bedtimeMinutes),
      wakeTimeMinutes: Value(wakeTimeMinutes),
      sleepOnsetMinutes: Value(sleepOnsetMinutes),
      awakeningsCount: Value(awakeningsCount),
      wasoMinutes: Value(wasoMinutes),
      sleepQuality: Value(sleepQuality),
      refreshedScore: Value(refreshedScore),
      energyLevel: Value(energyLevel),
      readinessLevel: Value(readinessLevel),
      disruptorsJson: Value(disruptorsJson),
      todosJson: Value(todosJson),
    );
  }

  factory MorningCheckIn.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MorningCheckIn(
      id: serializer.fromJson<int>(json['id']),
      dateKey: serializer.fromJson<String>(json['dateKey']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      bedtimeMinutes: serializer.fromJson<int>(json['bedtimeMinutes']),
      wakeTimeMinutes: serializer.fromJson<int>(json['wakeTimeMinutes']),
      sleepOnsetMinutes: serializer.fromJson<int>(json['sleepOnsetMinutes']),
      awakeningsCount: serializer.fromJson<int>(json['awakeningsCount']),
      wasoMinutes: serializer.fromJson<int>(json['wasoMinutes']),
      sleepQuality: serializer.fromJson<int>(json['sleepQuality']),
      refreshedScore: serializer.fromJson<int>(json['refreshedScore']),
      energyLevel: serializer.fromJson<int>(json['energyLevel']),
      readinessLevel: serializer.fromJson<int>(json['readinessLevel']),
      disruptorsJson: serializer.fromJson<String>(json['disruptorsJson']),
      todosJson: serializer.fromJson<String>(json['todosJson']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'dateKey': serializer.toJson<String>(dateKey),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'bedtimeMinutes': serializer.toJson<int>(bedtimeMinutes),
      'wakeTimeMinutes': serializer.toJson<int>(wakeTimeMinutes),
      'sleepOnsetMinutes': serializer.toJson<int>(sleepOnsetMinutes),
      'awakeningsCount': serializer.toJson<int>(awakeningsCount),
      'wasoMinutes': serializer.toJson<int>(wasoMinutes),
      'sleepQuality': serializer.toJson<int>(sleepQuality),
      'refreshedScore': serializer.toJson<int>(refreshedScore),
      'energyLevel': serializer.toJson<int>(energyLevel),
      'readinessLevel': serializer.toJson<int>(readinessLevel),
      'disruptorsJson': serializer.toJson<String>(disruptorsJson),
      'todosJson': serializer.toJson<String>(todosJson),
    };
  }

  MorningCheckIn copyWith({
    int? id,
    String? dateKey,
    DateTime? createdAt,
    int? bedtimeMinutes,
    int? wakeTimeMinutes,
    int? sleepOnsetMinutes,
    int? awakeningsCount,
    int? wasoMinutes,
    int? sleepQuality,
    int? refreshedScore,
    int? energyLevel,
    int? readinessLevel,
    String? disruptorsJson,
    String? todosJson,
  }) => MorningCheckIn(
    id: id ?? this.id,
    dateKey: dateKey ?? this.dateKey,
    createdAt: createdAt ?? this.createdAt,
    bedtimeMinutes: bedtimeMinutes ?? this.bedtimeMinutes,
    wakeTimeMinutes: wakeTimeMinutes ?? this.wakeTimeMinutes,
    sleepOnsetMinutes: sleepOnsetMinutes ?? this.sleepOnsetMinutes,
    awakeningsCount: awakeningsCount ?? this.awakeningsCount,
    wasoMinutes: wasoMinutes ?? this.wasoMinutes,
    sleepQuality: sleepQuality ?? this.sleepQuality,
    refreshedScore: refreshedScore ?? this.refreshedScore,
    energyLevel: energyLevel ?? this.energyLevel,
    readinessLevel: readinessLevel ?? this.readinessLevel,
    disruptorsJson: disruptorsJson ?? this.disruptorsJson,
    todosJson: todosJson ?? this.todosJson,
  );
  MorningCheckIn copyWithCompanion(MorningCheckInsCompanion data) {
    return MorningCheckIn(
      id: data.id.present ? data.id.value : this.id,
      dateKey: data.dateKey.present ? data.dateKey.value : this.dateKey,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      bedtimeMinutes: data.bedtimeMinutes.present
          ? data.bedtimeMinutes.value
          : this.bedtimeMinutes,
      wakeTimeMinutes: data.wakeTimeMinutes.present
          ? data.wakeTimeMinutes.value
          : this.wakeTimeMinutes,
      sleepOnsetMinutes: data.sleepOnsetMinutes.present
          ? data.sleepOnsetMinutes.value
          : this.sleepOnsetMinutes,
      awakeningsCount: data.awakeningsCount.present
          ? data.awakeningsCount.value
          : this.awakeningsCount,
      wasoMinutes: data.wasoMinutes.present
          ? data.wasoMinutes.value
          : this.wasoMinutes,
      sleepQuality: data.sleepQuality.present
          ? data.sleepQuality.value
          : this.sleepQuality,
      refreshedScore: data.refreshedScore.present
          ? data.refreshedScore.value
          : this.refreshedScore,
      energyLevel: data.energyLevel.present
          ? data.energyLevel.value
          : this.energyLevel,
      readinessLevel: data.readinessLevel.present
          ? data.readinessLevel.value
          : this.readinessLevel,
      disruptorsJson: data.disruptorsJson.present
          ? data.disruptorsJson.value
          : this.disruptorsJson,
      todosJson: data.todosJson.present ? data.todosJson.value : this.todosJson,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MorningCheckIn(')
          ..write('id: $id, ')
          ..write('dateKey: $dateKey, ')
          ..write('createdAt: $createdAt, ')
          ..write('bedtimeMinutes: $bedtimeMinutes, ')
          ..write('wakeTimeMinutes: $wakeTimeMinutes, ')
          ..write('sleepOnsetMinutes: $sleepOnsetMinutes, ')
          ..write('awakeningsCount: $awakeningsCount, ')
          ..write('wasoMinutes: $wasoMinutes, ')
          ..write('sleepQuality: $sleepQuality, ')
          ..write('refreshedScore: $refreshedScore, ')
          ..write('energyLevel: $energyLevel, ')
          ..write('readinessLevel: $readinessLevel, ')
          ..write('disruptorsJson: $disruptorsJson, ')
          ..write('todosJson: $todosJson')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    dateKey,
    createdAt,
    bedtimeMinutes,
    wakeTimeMinutes,
    sleepOnsetMinutes,
    awakeningsCount,
    wasoMinutes,
    sleepQuality,
    refreshedScore,
    energyLevel,
    readinessLevel,
    disruptorsJson,
    todosJson,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MorningCheckIn &&
          other.id == this.id &&
          other.dateKey == this.dateKey &&
          other.createdAt == this.createdAt &&
          other.bedtimeMinutes == this.bedtimeMinutes &&
          other.wakeTimeMinutes == this.wakeTimeMinutes &&
          other.sleepOnsetMinutes == this.sleepOnsetMinutes &&
          other.awakeningsCount == this.awakeningsCount &&
          other.wasoMinutes == this.wasoMinutes &&
          other.sleepQuality == this.sleepQuality &&
          other.refreshedScore == this.refreshedScore &&
          other.energyLevel == this.energyLevel &&
          other.readinessLevel == this.readinessLevel &&
          other.disruptorsJson == this.disruptorsJson &&
          other.todosJson == this.todosJson);
}

class MorningCheckInsCompanion extends UpdateCompanion<MorningCheckIn> {
  final Value<int> id;
  final Value<String> dateKey;
  final Value<DateTime> createdAt;
  final Value<int> bedtimeMinutes;
  final Value<int> wakeTimeMinutes;
  final Value<int> sleepOnsetMinutes;
  final Value<int> awakeningsCount;
  final Value<int> wasoMinutes;
  final Value<int> sleepQuality;
  final Value<int> refreshedScore;
  final Value<int> energyLevel;
  final Value<int> readinessLevel;
  final Value<String> disruptorsJson;
  final Value<String> todosJson;
  const MorningCheckInsCompanion({
    this.id = const Value.absent(),
    this.dateKey = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.bedtimeMinutes = const Value.absent(),
    this.wakeTimeMinutes = const Value.absent(),
    this.sleepOnsetMinutes = const Value.absent(),
    this.awakeningsCount = const Value.absent(),
    this.wasoMinutes = const Value.absent(),
    this.sleepQuality = const Value.absent(),
    this.refreshedScore = const Value.absent(),
    this.energyLevel = const Value.absent(),
    this.readinessLevel = const Value.absent(),
    this.disruptorsJson = const Value.absent(),
    this.todosJson = const Value.absent(),
  });
  MorningCheckInsCompanion.insert({
    this.id = const Value.absent(),
    required String dateKey,
    required DateTime createdAt,
    required int bedtimeMinutes,
    required int wakeTimeMinutes,
    this.sleepOnsetMinutes = const Value.absent(),
    this.awakeningsCount = const Value.absent(),
    this.wasoMinutes = const Value.absent(),
    required int sleepQuality,
    required int refreshedScore,
    required int energyLevel,
    required int readinessLevel,
    this.disruptorsJson = const Value.absent(),
    this.todosJson = const Value.absent(),
  }) : dateKey = Value(dateKey),
       createdAt = Value(createdAt),
       bedtimeMinutes = Value(bedtimeMinutes),
       wakeTimeMinutes = Value(wakeTimeMinutes),
       sleepQuality = Value(sleepQuality),
       refreshedScore = Value(refreshedScore),
       energyLevel = Value(energyLevel),
       readinessLevel = Value(readinessLevel);
  static Insertable<MorningCheckIn> custom({
    Expression<int>? id,
    Expression<String>? dateKey,
    Expression<DateTime>? createdAt,
    Expression<int>? bedtimeMinutes,
    Expression<int>? wakeTimeMinutes,
    Expression<int>? sleepOnsetMinutes,
    Expression<int>? awakeningsCount,
    Expression<int>? wasoMinutes,
    Expression<int>? sleepQuality,
    Expression<int>? refreshedScore,
    Expression<int>? energyLevel,
    Expression<int>? readinessLevel,
    Expression<String>? disruptorsJson,
    Expression<String>? todosJson,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (dateKey != null) 'date_key': dateKey,
      if (createdAt != null) 'created_at': createdAt,
      if (bedtimeMinutes != null) 'bedtime_minutes': bedtimeMinutes,
      if (wakeTimeMinutes != null) 'wake_time_minutes': wakeTimeMinutes,
      if (sleepOnsetMinutes != null) 'sleep_onset_minutes': sleepOnsetMinutes,
      if (awakeningsCount != null) 'awakenings_count': awakeningsCount,
      if (wasoMinutes != null) 'waso_minutes': wasoMinutes,
      if (sleepQuality != null) 'sleep_quality': sleepQuality,
      if (refreshedScore != null) 'refreshed_score': refreshedScore,
      if (energyLevel != null) 'energy_level': energyLevel,
      if (readinessLevel != null) 'readiness_level': readinessLevel,
      if (disruptorsJson != null) 'disruptors_json': disruptorsJson,
      if (todosJson != null) 'todos_json': todosJson,
    });
  }

  MorningCheckInsCompanion copyWith({
    Value<int>? id,
    Value<String>? dateKey,
    Value<DateTime>? createdAt,
    Value<int>? bedtimeMinutes,
    Value<int>? wakeTimeMinutes,
    Value<int>? sleepOnsetMinutes,
    Value<int>? awakeningsCount,
    Value<int>? wasoMinutes,
    Value<int>? sleepQuality,
    Value<int>? refreshedScore,
    Value<int>? energyLevel,
    Value<int>? readinessLevel,
    Value<String>? disruptorsJson,
    Value<String>? todosJson,
  }) {
    return MorningCheckInsCompanion(
      id: id ?? this.id,
      dateKey: dateKey ?? this.dateKey,
      createdAt: createdAt ?? this.createdAt,
      bedtimeMinutes: bedtimeMinutes ?? this.bedtimeMinutes,
      wakeTimeMinutes: wakeTimeMinutes ?? this.wakeTimeMinutes,
      sleepOnsetMinutes: sleepOnsetMinutes ?? this.sleepOnsetMinutes,
      awakeningsCount: awakeningsCount ?? this.awakeningsCount,
      wasoMinutes: wasoMinutes ?? this.wasoMinutes,
      sleepQuality: sleepQuality ?? this.sleepQuality,
      refreshedScore: refreshedScore ?? this.refreshedScore,
      energyLevel: energyLevel ?? this.energyLevel,
      readinessLevel: readinessLevel ?? this.readinessLevel,
      disruptorsJson: disruptorsJson ?? this.disruptorsJson,
      todosJson: todosJson ?? this.todosJson,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (dateKey.present) {
      map['date_key'] = Variable<String>(dateKey.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (bedtimeMinutes.present) {
      map['bedtime_minutes'] = Variable<int>(bedtimeMinutes.value);
    }
    if (wakeTimeMinutes.present) {
      map['wake_time_minutes'] = Variable<int>(wakeTimeMinutes.value);
    }
    if (sleepOnsetMinutes.present) {
      map['sleep_onset_minutes'] = Variable<int>(sleepOnsetMinutes.value);
    }
    if (awakeningsCount.present) {
      map['awakenings_count'] = Variable<int>(awakeningsCount.value);
    }
    if (wasoMinutes.present) {
      map['waso_minutes'] = Variable<int>(wasoMinutes.value);
    }
    if (sleepQuality.present) {
      map['sleep_quality'] = Variable<int>(sleepQuality.value);
    }
    if (refreshedScore.present) {
      map['refreshed_score'] = Variable<int>(refreshedScore.value);
    }
    if (energyLevel.present) {
      map['energy_level'] = Variable<int>(energyLevel.value);
    }
    if (readinessLevel.present) {
      map['readiness_level'] = Variable<int>(readinessLevel.value);
    }
    if (disruptorsJson.present) {
      map['disruptors_json'] = Variable<String>(disruptorsJson.value);
    }
    if (todosJson.present) {
      map['todos_json'] = Variable<String>(todosJson.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MorningCheckInsCompanion(')
          ..write('id: $id, ')
          ..write('dateKey: $dateKey, ')
          ..write('createdAt: $createdAt, ')
          ..write('bedtimeMinutes: $bedtimeMinutes, ')
          ..write('wakeTimeMinutes: $wakeTimeMinutes, ')
          ..write('sleepOnsetMinutes: $sleepOnsetMinutes, ')
          ..write('awakeningsCount: $awakeningsCount, ')
          ..write('wasoMinutes: $wasoMinutes, ')
          ..write('sleepQuality: $sleepQuality, ')
          ..write('refreshedScore: $refreshedScore, ')
          ..write('energyLevel: $energyLevel, ')
          ..write('readinessLevel: $readinessLevel, ')
          ..write('disruptorsJson: $disruptorsJson, ')
          ..write('todosJson: $todosJson')
          ..write(')'))
        .toString();
  }
}

class $MoodScreeningsTable extends MoodScreenings
    with TableInfo<$MoodScreeningsTable, MoodScreening> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MoodScreeningsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _phq2ScoreMeta = const VerificationMeta(
    'phq2Score',
  );
  @override
  late final GeneratedColumn<int> phq2Score = GeneratedColumn<int>(
    'phq2_score',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _gad2ScoreMeta = const VerificationMeta(
    'gad2Score',
  );
  @override
  late final GeneratedColumn<int> gad2Score = GeneratedColumn<int>(
    'gad2_score',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _totalScoreMeta = const VerificationMeta(
    'totalScore',
  );
  @override
  late final GeneratedColumn<int> totalScore = GeneratedColumn<int>(
    'total_score',
    aliasedName,
    false,
    type: DriftSqlType.int,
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
    completedAt,
    phq2Score,
    gad2Score,
    totalScore,
    notes,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'mood_screenings';
  @override
  VerificationContext validateIntegrity(
    Insertable<MoodScreening> instance, {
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
    if (data.containsKey('phq2_score')) {
      context.handle(
        _phq2ScoreMeta,
        phq2Score.isAcceptableOrUnknown(data['phq2_score']!, _phq2ScoreMeta),
      );
    } else if (isInserting) {
      context.missing(_phq2ScoreMeta);
    }
    if (data.containsKey('gad2_score')) {
      context.handle(
        _gad2ScoreMeta,
        gad2Score.isAcceptableOrUnknown(data['gad2_score']!, _gad2ScoreMeta),
      );
    } else if (isInserting) {
      context.missing(_gad2ScoreMeta);
    }
    if (data.containsKey('total_score')) {
      context.handle(
        _totalScoreMeta,
        totalScore.isAcceptableOrUnknown(data['total_score']!, _totalScoreMeta),
      );
    } else if (isInserting) {
      context.missing(_totalScoreMeta);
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
  MoodScreening map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MoodScreening(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      completedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}completed_at'],
      )!,
      phq2Score: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}phq2_score'],
      )!,
      gad2Score: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}gad2_score'],
      )!,
      totalScore: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}total_score'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      )!,
    );
  }

  @override
  $MoodScreeningsTable createAlias(String alias) {
    return $MoodScreeningsTable(attachedDatabase, alias);
  }
}

class MoodScreening extends DataClass implements Insertable<MoodScreening> {
  final int id;
  final DateTime completedAt;
  final int phq2Score;
  final int gad2Score;
  final int totalScore;
  final String notes;
  const MoodScreening({
    required this.id,
    required this.completedAt,
    required this.phq2Score,
    required this.gad2Score,
    required this.totalScore,
    required this.notes,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['completed_at'] = Variable<DateTime>(completedAt);
    map['phq2_score'] = Variable<int>(phq2Score);
    map['gad2_score'] = Variable<int>(gad2Score);
    map['total_score'] = Variable<int>(totalScore);
    map['notes'] = Variable<String>(notes);
    return map;
  }

  MoodScreeningsCompanion toCompanion(bool nullToAbsent) {
    return MoodScreeningsCompanion(
      id: Value(id),
      completedAt: Value(completedAt),
      phq2Score: Value(phq2Score),
      gad2Score: Value(gad2Score),
      totalScore: Value(totalScore),
      notes: Value(notes),
    );
  }

  factory MoodScreening.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MoodScreening(
      id: serializer.fromJson<int>(json['id']),
      completedAt: serializer.fromJson<DateTime>(json['completedAt']),
      phq2Score: serializer.fromJson<int>(json['phq2Score']),
      gad2Score: serializer.fromJson<int>(json['gad2Score']),
      totalScore: serializer.fromJson<int>(json['totalScore']),
      notes: serializer.fromJson<String>(json['notes']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'completedAt': serializer.toJson<DateTime>(completedAt),
      'phq2Score': serializer.toJson<int>(phq2Score),
      'gad2Score': serializer.toJson<int>(gad2Score),
      'totalScore': serializer.toJson<int>(totalScore),
      'notes': serializer.toJson<String>(notes),
    };
  }

  MoodScreening copyWith({
    int? id,
    DateTime? completedAt,
    int? phq2Score,
    int? gad2Score,
    int? totalScore,
    String? notes,
  }) => MoodScreening(
    id: id ?? this.id,
    completedAt: completedAt ?? this.completedAt,
    phq2Score: phq2Score ?? this.phq2Score,
    gad2Score: gad2Score ?? this.gad2Score,
    totalScore: totalScore ?? this.totalScore,
    notes: notes ?? this.notes,
  );
  MoodScreening copyWithCompanion(MoodScreeningsCompanion data) {
    return MoodScreening(
      id: data.id.present ? data.id.value : this.id,
      completedAt: data.completedAt.present
          ? data.completedAt.value
          : this.completedAt,
      phq2Score: data.phq2Score.present ? data.phq2Score.value : this.phq2Score,
      gad2Score: data.gad2Score.present ? data.gad2Score.value : this.gad2Score,
      totalScore: data.totalScore.present
          ? data.totalScore.value
          : this.totalScore,
      notes: data.notes.present ? data.notes.value : this.notes,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MoodScreening(')
          ..write('id: $id, ')
          ..write('completedAt: $completedAt, ')
          ..write('phq2Score: $phq2Score, ')
          ..write('gad2Score: $gad2Score, ')
          ..write('totalScore: $totalScore, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, completedAt, phq2Score, gad2Score, totalScore, notes);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MoodScreening &&
          other.id == this.id &&
          other.completedAt == this.completedAt &&
          other.phq2Score == this.phq2Score &&
          other.gad2Score == this.gad2Score &&
          other.totalScore == this.totalScore &&
          other.notes == this.notes);
}

class MoodScreeningsCompanion extends UpdateCompanion<MoodScreening> {
  final Value<int> id;
  final Value<DateTime> completedAt;
  final Value<int> phq2Score;
  final Value<int> gad2Score;
  final Value<int> totalScore;
  final Value<String> notes;
  const MoodScreeningsCompanion({
    this.id = const Value.absent(),
    this.completedAt = const Value.absent(),
    this.phq2Score = const Value.absent(),
    this.gad2Score = const Value.absent(),
    this.totalScore = const Value.absent(),
    this.notes = const Value.absent(),
  });
  MoodScreeningsCompanion.insert({
    this.id = const Value.absent(),
    required DateTime completedAt,
    required int phq2Score,
    required int gad2Score,
    required int totalScore,
    this.notes = const Value.absent(),
  }) : completedAt = Value(completedAt),
       phq2Score = Value(phq2Score),
       gad2Score = Value(gad2Score),
       totalScore = Value(totalScore);
  static Insertable<MoodScreening> custom({
    Expression<int>? id,
    Expression<DateTime>? completedAt,
    Expression<int>? phq2Score,
    Expression<int>? gad2Score,
    Expression<int>? totalScore,
    Expression<String>? notes,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (completedAt != null) 'completed_at': completedAt,
      if (phq2Score != null) 'phq2_score': phq2Score,
      if (gad2Score != null) 'gad2_score': gad2Score,
      if (totalScore != null) 'total_score': totalScore,
      if (notes != null) 'notes': notes,
    });
  }

  MoodScreeningsCompanion copyWith({
    Value<int>? id,
    Value<DateTime>? completedAt,
    Value<int>? phq2Score,
    Value<int>? gad2Score,
    Value<int>? totalScore,
    Value<String>? notes,
  }) {
    return MoodScreeningsCompanion(
      id: id ?? this.id,
      completedAt: completedAt ?? this.completedAt,
      phq2Score: phq2Score ?? this.phq2Score,
      gad2Score: gad2Score ?? this.gad2Score,
      totalScore: totalScore ?? this.totalScore,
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
    if (phq2Score.present) {
      map['phq2_score'] = Variable<int>(phq2Score.value);
    }
    if (gad2Score.present) {
      map['gad2_score'] = Variable<int>(gad2Score.value);
    }
    if (totalScore.present) {
      map['total_score'] = Variable<int>(totalScore.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MoodScreeningsCompanion(')
          ..write('id: $id, ')
          ..write('completedAt: $completedAt, ')
          ..write('phq2Score: $phq2Score, ')
          ..write('gad2Score: $gad2Score, ')
          ..write('totalScore: $totalScore, ')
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
  late final $CompanionProfilesTable companionProfiles =
      $CompanionProfilesTable(this);
  late final $PacingTasksTable pacingTasks = $PacingTasksTable(this);
  late final $MfisCheckInsTable mfisCheckIns = $MfisCheckInsTable(this);
  late final $DailyMissionsTable dailyMissions = $DailyMissionsTable(this);
  late final $MorningCheckInsTable morningCheckIns = $MorningCheckInsTable(
    this,
  );
  late final $MoodScreeningsTable moodScreenings = $MoodScreeningsTable(this);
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
    companionProfiles,
    pacingTasks,
    mfisCheckIns,
    dailyMissions,
    morningCheckIns,
    moodScreenings,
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
      Value<String> helpersJson,
      Value<String> barriersJson,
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
      Value<String> helpersJson,
      Value<String> barriersJson,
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

  ColumnFilters<String> get helpersJson => $composableBuilder(
    column: $table.helpersJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get barriersJson => $composableBuilder(
    column: $table.barriersJson,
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

  ColumnOrderings<String> get helpersJson => $composableBuilder(
    column: $table.helpersJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get barriersJson => $composableBuilder(
    column: $table.barriersJson,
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

  GeneratedColumn<String> get helpersJson => $composableBuilder(
    column: $table.helpersJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get barriersJson => $composableBuilder(
    column: $table.barriersJson,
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
                Value<String> helpersJson = const Value.absent(),
                Value<String> barriersJson = const Value.absent(),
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
                helpersJson: helpersJson,
                barriersJson: barriersJson,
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
                Value<String> helpersJson = const Value.absent(),
                Value<String> barriersJson = const Value.absent(),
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
                helpersJson: helpersJson,
                barriersJson: barriersJson,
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
typedef $$CompanionProfilesTableCreateCompanionBuilder =
    CompanionProfilesCompanion Function({
      Value<int> id,
      Value<String> petName,
      Value<String> petSpecies,
      Value<String> petColor,
      Value<String> petHat,
      Value<String> petGlasses,
      Value<String> petAccessory,
      Value<String> petBackdrop,
      Value<int> xp,
      Value<int> treats,
      Value<int> happiness,
      Value<int> calmEnergy,
      Value<int> flareShields,
      Value<bool> flareCareActive,
      Value<int> dailyPetXpEarned,
      Value<String> lastPetXpDate,
      Value<int> dailyCozySleepCount,
      Value<String> lastCozySleepDate,
      Value<DateTime?> lastCozySleepAt,
      Value<int> dailySideQuestXpEarned,
      Value<int> dailySideQuestTreatsEarned,
      Value<String> lastSideQuestDate,
      Value<int> weeklyMissionRerollsUsed,
      Value<String> lastMissionRerollWeek,
      Value<DateTime?> lastInteractedAt,
    });
typedef $$CompanionProfilesTableUpdateCompanionBuilder =
    CompanionProfilesCompanion Function({
      Value<int> id,
      Value<String> petName,
      Value<String> petSpecies,
      Value<String> petColor,
      Value<String> petHat,
      Value<String> petGlasses,
      Value<String> petAccessory,
      Value<String> petBackdrop,
      Value<int> xp,
      Value<int> treats,
      Value<int> happiness,
      Value<int> calmEnergy,
      Value<int> flareShields,
      Value<bool> flareCareActive,
      Value<int> dailyPetXpEarned,
      Value<String> lastPetXpDate,
      Value<int> dailyCozySleepCount,
      Value<String> lastCozySleepDate,
      Value<DateTime?> lastCozySleepAt,
      Value<int> dailySideQuestXpEarned,
      Value<int> dailySideQuestTreatsEarned,
      Value<String> lastSideQuestDate,
      Value<int> weeklyMissionRerollsUsed,
      Value<String> lastMissionRerollWeek,
      Value<DateTime?> lastInteractedAt,
    });

class $$CompanionProfilesTableFilterComposer
    extends Composer<_$AppDatabase, $CompanionProfilesTable> {
  $$CompanionProfilesTableFilterComposer({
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

  ColumnFilters<String> get petName => $composableBuilder(
    column: $table.petName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get petSpecies => $composableBuilder(
    column: $table.petSpecies,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get petColor => $composableBuilder(
    column: $table.petColor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get petHat => $composableBuilder(
    column: $table.petHat,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get petGlasses => $composableBuilder(
    column: $table.petGlasses,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get petAccessory => $composableBuilder(
    column: $table.petAccessory,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get petBackdrop => $composableBuilder(
    column: $table.petBackdrop,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get xp => $composableBuilder(
    column: $table.xp,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get treats => $composableBuilder(
    column: $table.treats,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get happiness => $composableBuilder(
    column: $table.happiness,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get calmEnergy => $composableBuilder(
    column: $table.calmEnergy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get flareShields => $composableBuilder(
    column: $table.flareShields,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get flareCareActive => $composableBuilder(
    column: $table.flareCareActive,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get dailyPetXpEarned => $composableBuilder(
    column: $table.dailyPetXpEarned,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lastPetXpDate => $composableBuilder(
    column: $table.lastPetXpDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get dailyCozySleepCount => $composableBuilder(
    column: $table.dailyCozySleepCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lastCozySleepDate => $composableBuilder(
    column: $table.lastCozySleepDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastCozySleepAt => $composableBuilder(
    column: $table.lastCozySleepAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get dailySideQuestXpEarned => $composableBuilder(
    column: $table.dailySideQuestXpEarned,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get dailySideQuestTreatsEarned => $composableBuilder(
    column: $table.dailySideQuestTreatsEarned,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lastSideQuestDate => $composableBuilder(
    column: $table.lastSideQuestDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get weeklyMissionRerollsUsed => $composableBuilder(
    column: $table.weeklyMissionRerollsUsed,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lastMissionRerollWeek => $composableBuilder(
    column: $table.lastMissionRerollWeek,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastInteractedAt => $composableBuilder(
    column: $table.lastInteractedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CompanionProfilesTableOrderingComposer
    extends Composer<_$AppDatabase, $CompanionProfilesTable> {
  $$CompanionProfilesTableOrderingComposer({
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

  ColumnOrderings<String> get petName => $composableBuilder(
    column: $table.petName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get petSpecies => $composableBuilder(
    column: $table.petSpecies,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get petColor => $composableBuilder(
    column: $table.petColor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get petHat => $composableBuilder(
    column: $table.petHat,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get petGlasses => $composableBuilder(
    column: $table.petGlasses,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get petAccessory => $composableBuilder(
    column: $table.petAccessory,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get petBackdrop => $composableBuilder(
    column: $table.petBackdrop,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get xp => $composableBuilder(
    column: $table.xp,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get treats => $composableBuilder(
    column: $table.treats,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get happiness => $composableBuilder(
    column: $table.happiness,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get calmEnergy => $composableBuilder(
    column: $table.calmEnergy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get flareShields => $composableBuilder(
    column: $table.flareShields,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get flareCareActive => $composableBuilder(
    column: $table.flareCareActive,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get dailyPetXpEarned => $composableBuilder(
    column: $table.dailyPetXpEarned,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lastPetXpDate => $composableBuilder(
    column: $table.lastPetXpDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get dailyCozySleepCount => $composableBuilder(
    column: $table.dailyCozySleepCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lastCozySleepDate => $composableBuilder(
    column: $table.lastCozySleepDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastCozySleepAt => $composableBuilder(
    column: $table.lastCozySleepAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get dailySideQuestXpEarned => $composableBuilder(
    column: $table.dailySideQuestXpEarned,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get dailySideQuestTreatsEarned => $composableBuilder(
    column: $table.dailySideQuestTreatsEarned,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lastSideQuestDate => $composableBuilder(
    column: $table.lastSideQuestDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get weeklyMissionRerollsUsed => $composableBuilder(
    column: $table.weeklyMissionRerollsUsed,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lastMissionRerollWeek => $composableBuilder(
    column: $table.lastMissionRerollWeek,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastInteractedAt => $composableBuilder(
    column: $table.lastInteractedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CompanionProfilesTableAnnotationComposer
    extends Composer<_$AppDatabase, $CompanionProfilesTable> {
  $$CompanionProfilesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get petName =>
      $composableBuilder(column: $table.petName, builder: (column) => column);

  GeneratedColumn<String> get petSpecies => $composableBuilder(
    column: $table.petSpecies,
    builder: (column) => column,
  );

  GeneratedColumn<String> get petColor =>
      $composableBuilder(column: $table.petColor, builder: (column) => column);

  GeneratedColumn<String> get petHat =>
      $composableBuilder(column: $table.petHat, builder: (column) => column);

  GeneratedColumn<String> get petGlasses => $composableBuilder(
    column: $table.petGlasses,
    builder: (column) => column,
  );

  GeneratedColumn<String> get petAccessory => $composableBuilder(
    column: $table.petAccessory,
    builder: (column) => column,
  );

  GeneratedColumn<String> get petBackdrop => $composableBuilder(
    column: $table.petBackdrop,
    builder: (column) => column,
  );

  GeneratedColumn<int> get xp =>
      $composableBuilder(column: $table.xp, builder: (column) => column);

  GeneratedColumn<int> get treats =>
      $composableBuilder(column: $table.treats, builder: (column) => column);

  GeneratedColumn<int> get happiness =>
      $composableBuilder(column: $table.happiness, builder: (column) => column);

  GeneratedColumn<int> get calmEnergy => $composableBuilder(
    column: $table.calmEnergy,
    builder: (column) => column,
  );

  GeneratedColumn<int> get flareShields => $composableBuilder(
    column: $table.flareShields,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get flareCareActive => $composableBuilder(
    column: $table.flareCareActive,
    builder: (column) => column,
  );

  GeneratedColumn<int> get dailyPetXpEarned => $composableBuilder(
    column: $table.dailyPetXpEarned,
    builder: (column) => column,
  );

  GeneratedColumn<String> get lastPetXpDate => $composableBuilder(
    column: $table.lastPetXpDate,
    builder: (column) => column,
  );

  GeneratedColumn<int> get dailyCozySleepCount => $composableBuilder(
    column: $table.dailyCozySleepCount,
    builder: (column) => column,
  );

  GeneratedColumn<String> get lastCozySleepDate => $composableBuilder(
    column: $table.lastCozySleepDate,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get lastCozySleepAt => $composableBuilder(
    column: $table.lastCozySleepAt,
    builder: (column) => column,
  );

  GeneratedColumn<int> get dailySideQuestXpEarned => $composableBuilder(
    column: $table.dailySideQuestXpEarned,
    builder: (column) => column,
  );

  GeneratedColumn<int> get dailySideQuestTreatsEarned => $composableBuilder(
    column: $table.dailySideQuestTreatsEarned,
    builder: (column) => column,
  );

  GeneratedColumn<String> get lastSideQuestDate => $composableBuilder(
    column: $table.lastSideQuestDate,
    builder: (column) => column,
  );

  GeneratedColumn<int> get weeklyMissionRerollsUsed => $composableBuilder(
    column: $table.weeklyMissionRerollsUsed,
    builder: (column) => column,
  );

  GeneratedColumn<String> get lastMissionRerollWeek => $composableBuilder(
    column: $table.lastMissionRerollWeek,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get lastInteractedAt => $composableBuilder(
    column: $table.lastInteractedAt,
    builder: (column) => column,
  );
}

class $$CompanionProfilesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CompanionProfilesTable,
          CompanionProfile,
          $$CompanionProfilesTableFilterComposer,
          $$CompanionProfilesTableOrderingComposer,
          $$CompanionProfilesTableAnnotationComposer,
          $$CompanionProfilesTableCreateCompanionBuilder,
          $$CompanionProfilesTableUpdateCompanionBuilder,
          (
            CompanionProfile,
            BaseReferences<
              _$AppDatabase,
              $CompanionProfilesTable,
              CompanionProfile
            >,
          ),
          CompanionProfile,
          PrefetchHooks Function()
        > {
  $$CompanionProfilesTableTableManager(
    _$AppDatabase db,
    $CompanionProfilesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CompanionProfilesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CompanionProfilesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CompanionProfilesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> petName = const Value.absent(),
                Value<String> petSpecies = const Value.absent(),
                Value<String> petColor = const Value.absent(),
                Value<String> petHat = const Value.absent(),
                Value<String> petGlasses = const Value.absent(),
                Value<String> petAccessory = const Value.absent(),
                Value<String> petBackdrop = const Value.absent(),
                Value<int> xp = const Value.absent(),
                Value<int> treats = const Value.absent(),
                Value<int> happiness = const Value.absent(),
                Value<int> calmEnergy = const Value.absent(),
                Value<int> flareShields = const Value.absent(),
                Value<bool> flareCareActive = const Value.absent(),
                Value<int> dailyPetXpEarned = const Value.absent(),
                Value<String> lastPetXpDate = const Value.absent(),
                Value<int> dailyCozySleepCount = const Value.absent(),
                Value<String> lastCozySleepDate = const Value.absent(),
                Value<DateTime?> lastCozySleepAt = const Value.absent(),
                Value<int> dailySideQuestXpEarned = const Value.absent(),
                Value<int> dailySideQuestTreatsEarned = const Value.absent(),
                Value<String> lastSideQuestDate = const Value.absent(),
                Value<int> weeklyMissionRerollsUsed = const Value.absent(),
                Value<String> lastMissionRerollWeek = const Value.absent(),
                Value<DateTime?> lastInteractedAt = const Value.absent(),
              }) => CompanionProfilesCompanion(
                id: id,
                petName: petName,
                petSpecies: petSpecies,
                petColor: petColor,
                petHat: petHat,
                petGlasses: petGlasses,
                petAccessory: petAccessory,
                petBackdrop: petBackdrop,
                xp: xp,
                treats: treats,
                happiness: happiness,
                calmEnergy: calmEnergy,
                flareShields: flareShields,
                flareCareActive: flareCareActive,
                dailyPetXpEarned: dailyPetXpEarned,
                lastPetXpDate: lastPetXpDate,
                dailyCozySleepCount: dailyCozySleepCount,
                lastCozySleepDate: lastCozySleepDate,
                lastCozySleepAt: lastCozySleepAt,
                dailySideQuestXpEarned: dailySideQuestXpEarned,
                dailySideQuestTreatsEarned: dailySideQuestTreatsEarned,
                lastSideQuestDate: lastSideQuestDate,
                weeklyMissionRerollsUsed: weeklyMissionRerollsUsed,
                lastMissionRerollWeek: lastMissionRerollWeek,
                lastInteractedAt: lastInteractedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> petName = const Value.absent(),
                Value<String> petSpecies = const Value.absent(),
                Value<String> petColor = const Value.absent(),
                Value<String> petHat = const Value.absent(),
                Value<String> petGlasses = const Value.absent(),
                Value<String> petAccessory = const Value.absent(),
                Value<String> petBackdrop = const Value.absent(),
                Value<int> xp = const Value.absent(),
                Value<int> treats = const Value.absent(),
                Value<int> happiness = const Value.absent(),
                Value<int> calmEnergy = const Value.absent(),
                Value<int> flareShields = const Value.absent(),
                Value<bool> flareCareActive = const Value.absent(),
                Value<int> dailyPetXpEarned = const Value.absent(),
                Value<String> lastPetXpDate = const Value.absent(),
                Value<int> dailyCozySleepCount = const Value.absent(),
                Value<String> lastCozySleepDate = const Value.absent(),
                Value<DateTime?> lastCozySleepAt = const Value.absent(),
                Value<int> dailySideQuestXpEarned = const Value.absent(),
                Value<int> dailySideQuestTreatsEarned = const Value.absent(),
                Value<String> lastSideQuestDate = const Value.absent(),
                Value<int> weeklyMissionRerollsUsed = const Value.absent(),
                Value<String> lastMissionRerollWeek = const Value.absent(),
                Value<DateTime?> lastInteractedAt = const Value.absent(),
              }) => CompanionProfilesCompanion.insert(
                id: id,
                petName: petName,
                petSpecies: petSpecies,
                petColor: petColor,
                petHat: petHat,
                petGlasses: petGlasses,
                petAccessory: petAccessory,
                petBackdrop: petBackdrop,
                xp: xp,
                treats: treats,
                happiness: happiness,
                calmEnergy: calmEnergy,
                flareShields: flareShields,
                flareCareActive: flareCareActive,
                dailyPetXpEarned: dailyPetXpEarned,
                lastPetXpDate: lastPetXpDate,
                dailyCozySleepCount: dailyCozySleepCount,
                lastCozySleepDate: lastCozySleepDate,
                lastCozySleepAt: lastCozySleepAt,
                dailySideQuestXpEarned: dailySideQuestXpEarned,
                dailySideQuestTreatsEarned: dailySideQuestTreatsEarned,
                lastSideQuestDate: lastSideQuestDate,
                weeklyMissionRerollsUsed: weeklyMissionRerollsUsed,
                lastMissionRerollWeek: lastMissionRerollWeek,
                lastInteractedAt: lastInteractedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CompanionProfilesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CompanionProfilesTable,
      CompanionProfile,
      $$CompanionProfilesTableFilterComposer,
      $$CompanionProfilesTableOrderingComposer,
      $$CompanionProfilesTableAnnotationComposer,
      $$CompanionProfilesTableCreateCompanionBuilder,
      $$CompanionProfilesTableUpdateCompanionBuilder,
      (
        CompanionProfile,
        BaseReferences<
          _$AppDatabase,
          $CompanionProfilesTable,
          CompanionProfile
        >,
      ),
      CompanionProfile,
      PrefetchHooks Function()
    >;
typedef $$PacingTasksTableCreateCompanionBuilder =
    PacingTasksCompanion Function({
      Value<int> id,
      required DateTime date,
      required String title,
      Value<String> loadType,
      Value<String> priority,
      Value<int> estimatedSpoons,
      Value<int?> actualSpoons,
      Value<bool> isCompleted,
      Value<bool> heatWarningActive,
    });
typedef $$PacingTasksTableUpdateCompanionBuilder =
    PacingTasksCompanion Function({
      Value<int> id,
      Value<DateTime> date,
      Value<String> title,
      Value<String> loadType,
      Value<String> priority,
      Value<int> estimatedSpoons,
      Value<int?> actualSpoons,
      Value<bool> isCompleted,
      Value<bool> heatWarningActive,
    });

class $$PacingTasksTableFilterComposer
    extends Composer<_$AppDatabase, $PacingTasksTable> {
  $$PacingTasksTableFilterComposer({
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

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get loadType => $composableBuilder(
    column: $table.loadType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get priority => $composableBuilder(
    column: $table.priority,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get estimatedSpoons => $composableBuilder(
    column: $table.estimatedSpoons,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get actualSpoons => $composableBuilder(
    column: $table.actualSpoons,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isCompleted => $composableBuilder(
    column: $table.isCompleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get heatWarningActive => $composableBuilder(
    column: $table.heatWarningActive,
    builder: (column) => ColumnFilters(column),
  );
}

class $$PacingTasksTableOrderingComposer
    extends Composer<_$AppDatabase, $PacingTasksTable> {
  $$PacingTasksTableOrderingComposer({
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

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get loadType => $composableBuilder(
    column: $table.loadType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get priority => $composableBuilder(
    column: $table.priority,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get estimatedSpoons => $composableBuilder(
    column: $table.estimatedSpoons,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get actualSpoons => $composableBuilder(
    column: $table.actualSpoons,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isCompleted => $composableBuilder(
    column: $table.isCompleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get heatWarningActive => $composableBuilder(
    column: $table.heatWarningActive,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PacingTasksTableAnnotationComposer
    extends Composer<_$AppDatabase, $PacingTasksTable> {
  $$PacingTasksTableAnnotationComposer({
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

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get loadType =>
      $composableBuilder(column: $table.loadType, builder: (column) => column);

  GeneratedColumn<String> get priority =>
      $composableBuilder(column: $table.priority, builder: (column) => column);

  GeneratedColumn<int> get estimatedSpoons => $composableBuilder(
    column: $table.estimatedSpoons,
    builder: (column) => column,
  );

  GeneratedColumn<int> get actualSpoons => $composableBuilder(
    column: $table.actualSpoons,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isCompleted => $composableBuilder(
    column: $table.isCompleted,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get heatWarningActive => $composableBuilder(
    column: $table.heatWarningActive,
    builder: (column) => column,
  );
}

class $$PacingTasksTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PacingTasksTable,
          PacingTask,
          $$PacingTasksTableFilterComposer,
          $$PacingTasksTableOrderingComposer,
          $$PacingTasksTableAnnotationComposer,
          $$PacingTasksTableCreateCompanionBuilder,
          $$PacingTasksTableUpdateCompanionBuilder,
          (
            PacingTask,
            BaseReferences<_$AppDatabase, $PacingTasksTable, PacingTask>,
          ),
          PacingTask,
          PrefetchHooks Function()
        > {
  $$PacingTasksTableTableManager(_$AppDatabase db, $PacingTasksTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PacingTasksTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PacingTasksTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PacingTasksTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<DateTime> date = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> loadType = const Value.absent(),
                Value<String> priority = const Value.absent(),
                Value<int> estimatedSpoons = const Value.absent(),
                Value<int?> actualSpoons = const Value.absent(),
                Value<bool> isCompleted = const Value.absent(),
                Value<bool> heatWarningActive = const Value.absent(),
              }) => PacingTasksCompanion(
                id: id,
                date: date,
                title: title,
                loadType: loadType,
                priority: priority,
                estimatedSpoons: estimatedSpoons,
                actualSpoons: actualSpoons,
                isCompleted: isCompleted,
                heatWarningActive: heatWarningActive,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required DateTime date,
                required String title,
                Value<String> loadType = const Value.absent(),
                Value<String> priority = const Value.absent(),
                Value<int> estimatedSpoons = const Value.absent(),
                Value<int?> actualSpoons = const Value.absent(),
                Value<bool> isCompleted = const Value.absent(),
                Value<bool> heatWarningActive = const Value.absent(),
              }) => PacingTasksCompanion.insert(
                id: id,
                date: date,
                title: title,
                loadType: loadType,
                priority: priority,
                estimatedSpoons: estimatedSpoons,
                actualSpoons: actualSpoons,
                isCompleted: isCompleted,
                heatWarningActive: heatWarningActive,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$PacingTasksTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PacingTasksTable,
      PacingTask,
      $$PacingTasksTableFilterComposer,
      $$PacingTasksTableOrderingComposer,
      $$PacingTasksTableAnnotationComposer,
      $$PacingTasksTableCreateCompanionBuilder,
      $$PacingTasksTableUpdateCompanionBuilder,
      (
        PacingTask,
        BaseReferences<_$AppDatabase, $PacingTasksTable, PacingTask>,
      ),
      PacingTask,
      PrefetchHooks Function()
    >;
typedef $$MfisCheckInsTableCreateCompanionBuilder =
    MfisCheckInsCompanion Function({
      Value<int> id,
      required DateTime completedAt,
      required int totalScore,
      required int physicalScore,
      required int cognitiveScore,
      required int psychosocialScore,
      Value<String> notes,
    });
typedef $$MfisCheckInsTableUpdateCompanionBuilder =
    MfisCheckInsCompanion Function({
      Value<int> id,
      Value<DateTime> completedAt,
      Value<int> totalScore,
      Value<int> physicalScore,
      Value<int> cognitiveScore,
      Value<int> psychosocialScore,
      Value<String> notes,
    });

class $$MfisCheckInsTableFilterComposer
    extends Composer<_$AppDatabase, $MfisCheckInsTable> {
  $$MfisCheckInsTableFilterComposer({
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

  ColumnFilters<int> get totalScore => $composableBuilder(
    column: $table.totalScore,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get physicalScore => $composableBuilder(
    column: $table.physicalScore,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get cognitiveScore => $composableBuilder(
    column: $table.cognitiveScore,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get psychosocialScore => $composableBuilder(
    column: $table.psychosocialScore,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );
}

class $$MfisCheckInsTableOrderingComposer
    extends Composer<_$AppDatabase, $MfisCheckInsTable> {
  $$MfisCheckInsTableOrderingComposer({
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

  ColumnOrderings<int> get totalScore => $composableBuilder(
    column: $table.totalScore,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get physicalScore => $composableBuilder(
    column: $table.physicalScore,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get cognitiveScore => $composableBuilder(
    column: $table.cognitiveScore,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get psychosocialScore => $composableBuilder(
    column: $table.psychosocialScore,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$MfisCheckInsTableAnnotationComposer
    extends Composer<_$AppDatabase, $MfisCheckInsTable> {
  $$MfisCheckInsTableAnnotationComposer({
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

  GeneratedColumn<int> get totalScore => $composableBuilder(
    column: $table.totalScore,
    builder: (column) => column,
  );

  GeneratedColumn<int> get physicalScore => $composableBuilder(
    column: $table.physicalScore,
    builder: (column) => column,
  );

  GeneratedColumn<int> get cognitiveScore => $composableBuilder(
    column: $table.cognitiveScore,
    builder: (column) => column,
  );

  GeneratedColumn<int> get psychosocialScore => $composableBuilder(
    column: $table.psychosocialScore,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);
}

class $$MfisCheckInsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MfisCheckInsTable,
          MfisCheckIn,
          $$MfisCheckInsTableFilterComposer,
          $$MfisCheckInsTableOrderingComposer,
          $$MfisCheckInsTableAnnotationComposer,
          $$MfisCheckInsTableCreateCompanionBuilder,
          $$MfisCheckInsTableUpdateCompanionBuilder,
          (
            MfisCheckIn,
            BaseReferences<_$AppDatabase, $MfisCheckInsTable, MfisCheckIn>,
          ),
          MfisCheckIn,
          PrefetchHooks Function()
        > {
  $$MfisCheckInsTableTableManager(_$AppDatabase db, $MfisCheckInsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MfisCheckInsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MfisCheckInsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MfisCheckInsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<DateTime> completedAt = const Value.absent(),
                Value<int> totalScore = const Value.absent(),
                Value<int> physicalScore = const Value.absent(),
                Value<int> cognitiveScore = const Value.absent(),
                Value<int> psychosocialScore = const Value.absent(),
                Value<String> notes = const Value.absent(),
              }) => MfisCheckInsCompanion(
                id: id,
                completedAt: completedAt,
                totalScore: totalScore,
                physicalScore: physicalScore,
                cognitiveScore: cognitiveScore,
                psychosocialScore: psychosocialScore,
                notes: notes,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required DateTime completedAt,
                required int totalScore,
                required int physicalScore,
                required int cognitiveScore,
                required int psychosocialScore,
                Value<String> notes = const Value.absent(),
              }) => MfisCheckInsCompanion.insert(
                id: id,
                completedAt: completedAt,
                totalScore: totalScore,
                physicalScore: physicalScore,
                cognitiveScore: cognitiveScore,
                psychosocialScore: psychosocialScore,
                notes: notes,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$MfisCheckInsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MfisCheckInsTable,
      MfisCheckIn,
      $$MfisCheckInsTableFilterComposer,
      $$MfisCheckInsTableOrderingComposer,
      $$MfisCheckInsTableAnnotationComposer,
      $$MfisCheckInsTableCreateCompanionBuilder,
      $$MfisCheckInsTableUpdateCompanionBuilder,
      (
        MfisCheckIn,
        BaseReferences<_$AppDatabase, $MfisCheckInsTable, MfisCheckIn>,
      ),
      MfisCheckIn,
      PrefetchHooks Function()
    >;
typedef $$DailyMissionsTableCreateCompanionBuilder =
    DailyMissionsCompanion Function({
      Value<int> id,
      required String dateKey,
      required int slotIndex,
      required String missionId,
      Value<String?> customTitle,
      Value<String?> customBenefit,
      Value<bool> isCompleted,
      Value<DateTime?> completedAt,
    });
typedef $$DailyMissionsTableUpdateCompanionBuilder =
    DailyMissionsCompanion Function({
      Value<int> id,
      Value<String> dateKey,
      Value<int> slotIndex,
      Value<String> missionId,
      Value<String?> customTitle,
      Value<String?> customBenefit,
      Value<bool> isCompleted,
      Value<DateTime?> completedAt,
    });

class $$DailyMissionsTableFilterComposer
    extends Composer<_$AppDatabase, $DailyMissionsTable> {
  $$DailyMissionsTableFilterComposer({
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

  ColumnFilters<String> get dateKey => $composableBuilder(
    column: $table.dateKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get slotIndex => $composableBuilder(
    column: $table.slotIndex,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get missionId => $composableBuilder(
    column: $table.missionId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get customTitle => $composableBuilder(
    column: $table.customTitle,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get customBenefit => $composableBuilder(
    column: $table.customBenefit,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isCompleted => $composableBuilder(
    column: $table.isCompleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$DailyMissionsTableOrderingComposer
    extends Composer<_$AppDatabase, $DailyMissionsTable> {
  $$DailyMissionsTableOrderingComposer({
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

  ColumnOrderings<String> get dateKey => $composableBuilder(
    column: $table.dateKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get slotIndex => $composableBuilder(
    column: $table.slotIndex,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get missionId => $composableBuilder(
    column: $table.missionId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get customTitle => $composableBuilder(
    column: $table.customTitle,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get customBenefit => $composableBuilder(
    column: $table.customBenefit,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isCompleted => $composableBuilder(
    column: $table.isCompleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$DailyMissionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $DailyMissionsTable> {
  $$DailyMissionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get dateKey =>
      $composableBuilder(column: $table.dateKey, builder: (column) => column);

  GeneratedColumn<int> get slotIndex =>
      $composableBuilder(column: $table.slotIndex, builder: (column) => column);

  GeneratedColumn<String> get missionId =>
      $composableBuilder(column: $table.missionId, builder: (column) => column);

  GeneratedColumn<String> get customTitle => $composableBuilder(
    column: $table.customTitle,
    builder: (column) => column,
  );

  GeneratedColumn<String> get customBenefit => $composableBuilder(
    column: $table.customBenefit,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isCompleted => $composableBuilder(
    column: $table.isCompleted,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => column,
  );
}

class $$DailyMissionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $DailyMissionsTable,
          DailyMission,
          $$DailyMissionsTableFilterComposer,
          $$DailyMissionsTableOrderingComposer,
          $$DailyMissionsTableAnnotationComposer,
          $$DailyMissionsTableCreateCompanionBuilder,
          $$DailyMissionsTableUpdateCompanionBuilder,
          (
            DailyMission,
            BaseReferences<_$AppDatabase, $DailyMissionsTable, DailyMission>,
          ),
          DailyMission,
          PrefetchHooks Function()
        > {
  $$DailyMissionsTableTableManager(_$AppDatabase db, $DailyMissionsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DailyMissionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DailyMissionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DailyMissionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> dateKey = const Value.absent(),
                Value<int> slotIndex = const Value.absent(),
                Value<String> missionId = const Value.absent(),
                Value<String?> customTitle = const Value.absent(),
                Value<String?> customBenefit = const Value.absent(),
                Value<bool> isCompleted = const Value.absent(),
                Value<DateTime?> completedAt = const Value.absent(),
              }) => DailyMissionsCompanion(
                id: id,
                dateKey: dateKey,
                slotIndex: slotIndex,
                missionId: missionId,
                customTitle: customTitle,
                customBenefit: customBenefit,
                isCompleted: isCompleted,
                completedAt: completedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String dateKey,
                required int slotIndex,
                required String missionId,
                Value<String?> customTitle = const Value.absent(),
                Value<String?> customBenefit = const Value.absent(),
                Value<bool> isCompleted = const Value.absent(),
                Value<DateTime?> completedAt = const Value.absent(),
              }) => DailyMissionsCompanion.insert(
                id: id,
                dateKey: dateKey,
                slotIndex: slotIndex,
                missionId: missionId,
                customTitle: customTitle,
                customBenefit: customBenefit,
                isCompleted: isCompleted,
                completedAt: completedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$DailyMissionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $DailyMissionsTable,
      DailyMission,
      $$DailyMissionsTableFilterComposer,
      $$DailyMissionsTableOrderingComposer,
      $$DailyMissionsTableAnnotationComposer,
      $$DailyMissionsTableCreateCompanionBuilder,
      $$DailyMissionsTableUpdateCompanionBuilder,
      (
        DailyMission,
        BaseReferences<_$AppDatabase, $DailyMissionsTable, DailyMission>,
      ),
      DailyMission,
      PrefetchHooks Function()
    >;
typedef $$MorningCheckInsTableCreateCompanionBuilder =
    MorningCheckInsCompanion Function({
      Value<int> id,
      required String dateKey,
      required DateTime createdAt,
      required int bedtimeMinutes,
      required int wakeTimeMinutes,
      Value<int> sleepOnsetMinutes,
      Value<int> awakeningsCount,
      Value<int> wasoMinutes,
      required int sleepQuality,
      required int refreshedScore,
      required int energyLevel,
      required int readinessLevel,
      Value<String> disruptorsJson,
      Value<String> todosJson,
    });
typedef $$MorningCheckInsTableUpdateCompanionBuilder =
    MorningCheckInsCompanion Function({
      Value<int> id,
      Value<String> dateKey,
      Value<DateTime> createdAt,
      Value<int> bedtimeMinutes,
      Value<int> wakeTimeMinutes,
      Value<int> sleepOnsetMinutes,
      Value<int> awakeningsCount,
      Value<int> wasoMinutes,
      Value<int> sleepQuality,
      Value<int> refreshedScore,
      Value<int> energyLevel,
      Value<int> readinessLevel,
      Value<String> disruptorsJson,
      Value<String> todosJson,
    });

class $$MorningCheckInsTableFilterComposer
    extends Composer<_$AppDatabase, $MorningCheckInsTable> {
  $$MorningCheckInsTableFilterComposer({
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

  ColumnFilters<String> get dateKey => $composableBuilder(
    column: $table.dateKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get bedtimeMinutes => $composableBuilder(
    column: $table.bedtimeMinutes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get wakeTimeMinutes => $composableBuilder(
    column: $table.wakeTimeMinutes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sleepOnsetMinutes => $composableBuilder(
    column: $table.sleepOnsetMinutes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get awakeningsCount => $composableBuilder(
    column: $table.awakeningsCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get wasoMinutes => $composableBuilder(
    column: $table.wasoMinutes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sleepQuality => $composableBuilder(
    column: $table.sleepQuality,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get refreshedScore => $composableBuilder(
    column: $table.refreshedScore,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get energyLevel => $composableBuilder(
    column: $table.energyLevel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get readinessLevel => $composableBuilder(
    column: $table.readinessLevel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get disruptorsJson => $composableBuilder(
    column: $table.disruptorsJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get todosJson => $composableBuilder(
    column: $table.todosJson,
    builder: (column) => ColumnFilters(column),
  );
}

class $$MorningCheckInsTableOrderingComposer
    extends Composer<_$AppDatabase, $MorningCheckInsTable> {
  $$MorningCheckInsTableOrderingComposer({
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

  ColumnOrderings<String> get dateKey => $composableBuilder(
    column: $table.dateKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get bedtimeMinutes => $composableBuilder(
    column: $table.bedtimeMinutes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get wakeTimeMinutes => $composableBuilder(
    column: $table.wakeTimeMinutes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sleepOnsetMinutes => $composableBuilder(
    column: $table.sleepOnsetMinutes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get awakeningsCount => $composableBuilder(
    column: $table.awakeningsCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get wasoMinutes => $composableBuilder(
    column: $table.wasoMinutes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sleepQuality => $composableBuilder(
    column: $table.sleepQuality,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get refreshedScore => $composableBuilder(
    column: $table.refreshedScore,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get energyLevel => $composableBuilder(
    column: $table.energyLevel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get readinessLevel => $composableBuilder(
    column: $table.readinessLevel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get disruptorsJson => $composableBuilder(
    column: $table.disruptorsJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get todosJson => $composableBuilder(
    column: $table.todosJson,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$MorningCheckInsTableAnnotationComposer
    extends Composer<_$AppDatabase, $MorningCheckInsTable> {
  $$MorningCheckInsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get dateKey =>
      $composableBuilder(column: $table.dateKey, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get bedtimeMinutes => $composableBuilder(
    column: $table.bedtimeMinutes,
    builder: (column) => column,
  );

  GeneratedColumn<int> get wakeTimeMinutes => $composableBuilder(
    column: $table.wakeTimeMinutes,
    builder: (column) => column,
  );

  GeneratedColumn<int> get sleepOnsetMinutes => $composableBuilder(
    column: $table.sleepOnsetMinutes,
    builder: (column) => column,
  );

  GeneratedColumn<int> get awakeningsCount => $composableBuilder(
    column: $table.awakeningsCount,
    builder: (column) => column,
  );

  GeneratedColumn<int> get wasoMinutes => $composableBuilder(
    column: $table.wasoMinutes,
    builder: (column) => column,
  );

  GeneratedColumn<int> get sleepQuality => $composableBuilder(
    column: $table.sleepQuality,
    builder: (column) => column,
  );

  GeneratedColumn<int> get refreshedScore => $composableBuilder(
    column: $table.refreshedScore,
    builder: (column) => column,
  );

  GeneratedColumn<int> get energyLevel => $composableBuilder(
    column: $table.energyLevel,
    builder: (column) => column,
  );

  GeneratedColumn<int> get readinessLevel => $composableBuilder(
    column: $table.readinessLevel,
    builder: (column) => column,
  );

  GeneratedColumn<String> get disruptorsJson => $composableBuilder(
    column: $table.disruptorsJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get todosJson =>
      $composableBuilder(column: $table.todosJson, builder: (column) => column);
}

class $$MorningCheckInsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MorningCheckInsTable,
          MorningCheckIn,
          $$MorningCheckInsTableFilterComposer,
          $$MorningCheckInsTableOrderingComposer,
          $$MorningCheckInsTableAnnotationComposer,
          $$MorningCheckInsTableCreateCompanionBuilder,
          $$MorningCheckInsTableUpdateCompanionBuilder,
          (
            MorningCheckIn,
            BaseReferences<
              _$AppDatabase,
              $MorningCheckInsTable,
              MorningCheckIn
            >,
          ),
          MorningCheckIn,
          PrefetchHooks Function()
        > {
  $$MorningCheckInsTableTableManager(
    _$AppDatabase db,
    $MorningCheckInsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MorningCheckInsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MorningCheckInsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MorningCheckInsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> dateKey = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> bedtimeMinutes = const Value.absent(),
                Value<int> wakeTimeMinutes = const Value.absent(),
                Value<int> sleepOnsetMinutes = const Value.absent(),
                Value<int> awakeningsCount = const Value.absent(),
                Value<int> wasoMinutes = const Value.absent(),
                Value<int> sleepQuality = const Value.absent(),
                Value<int> refreshedScore = const Value.absent(),
                Value<int> energyLevel = const Value.absent(),
                Value<int> readinessLevel = const Value.absent(),
                Value<String> disruptorsJson = const Value.absent(),
                Value<String> todosJson = const Value.absent(),
              }) => MorningCheckInsCompanion(
                id: id,
                dateKey: dateKey,
                createdAt: createdAt,
                bedtimeMinutes: bedtimeMinutes,
                wakeTimeMinutes: wakeTimeMinutes,
                sleepOnsetMinutes: sleepOnsetMinutes,
                awakeningsCount: awakeningsCount,
                wasoMinutes: wasoMinutes,
                sleepQuality: sleepQuality,
                refreshedScore: refreshedScore,
                energyLevel: energyLevel,
                readinessLevel: readinessLevel,
                disruptorsJson: disruptorsJson,
                todosJson: todosJson,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String dateKey,
                required DateTime createdAt,
                required int bedtimeMinutes,
                required int wakeTimeMinutes,
                Value<int> sleepOnsetMinutes = const Value.absent(),
                Value<int> awakeningsCount = const Value.absent(),
                Value<int> wasoMinutes = const Value.absent(),
                required int sleepQuality,
                required int refreshedScore,
                required int energyLevel,
                required int readinessLevel,
                Value<String> disruptorsJson = const Value.absent(),
                Value<String> todosJson = const Value.absent(),
              }) => MorningCheckInsCompanion.insert(
                id: id,
                dateKey: dateKey,
                createdAt: createdAt,
                bedtimeMinutes: bedtimeMinutes,
                wakeTimeMinutes: wakeTimeMinutes,
                sleepOnsetMinutes: sleepOnsetMinutes,
                awakeningsCount: awakeningsCount,
                wasoMinutes: wasoMinutes,
                sleepQuality: sleepQuality,
                refreshedScore: refreshedScore,
                energyLevel: energyLevel,
                readinessLevel: readinessLevel,
                disruptorsJson: disruptorsJson,
                todosJson: todosJson,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$MorningCheckInsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MorningCheckInsTable,
      MorningCheckIn,
      $$MorningCheckInsTableFilterComposer,
      $$MorningCheckInsTableOrderingComposer,
      $$MorningCheckInsTableAnnotationComposer,
      $$MorningCheckInsTableCreateCompanionBuilder,
      $$MorningCheckInsTableUpdateCompanionBuilder,
      (
        MorningCheckIn,
        BaseReferences<_$AppDatabase, $MorningCheckInsTable, MorningCheckIn>,
      ),
      MorningCheckIn,
      PrefetchHooks Function()
    >;
typedef $$MoodScreeningsTableCreateCompanionBuilder =
    MoodScreeningsCompanion Function({
      Value<int> id,
      required DateTime completedAt,
      required int phq2Score,
      required int gad2Score,
      required int totalScore,
      Value<String> notes,
    });
typedef $$MoodScreeningsTableUpdateCompanionBuilder =
    MoodScreeningsCompanion Function({
      Value<int> id,
      Value<DateTime> completedAt,
      Value<int> phq2Score,
      Value<int> gad2Score,
      Value<int> totalScore,
      Value<String> notes,
    });

class $$MoodScreeningsTableFilterComposer
    extends Composer<_$AppDatabase, $MoodScreeningsTable> {
  $$MoodScreeningsTableFilterComposer({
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

  ColumnFilters<int> get phq2Score => $composableBuilder(
    column: $table.phq2Score,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get gad2Score => $composableBuilder(
    column: $table.gad2Score,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get totalScore => $composableBuilder(
    column: $table.totalScore,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );
}

class $$MoodScreeningsTableOrderingComposer
    extends Composer<_$AppDatabase, $MoodScreeningsTable> {
  $$MoodScreeningsTableOrderingComposer({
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

  ColumnOrderings<int> get phq2Score => $composableBuilder(
    column: $table.phq2Score,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get gad2Score => $composableBuilder(
    column: $table.gad2Score,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get totalScore => $composableBuilder(
    column: $table.totalScore,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$MoodScreeningsTableAnnotationComposer
    extends Composer<_$AppDatabase, $MoodScreeningsTable> {
  $$MoodScreeningsTableAnnotationComposer({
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

  GeneratedColumn<int> get phq2Score =>
      $composableBuilder(column: $table.phq2Score, builder: (column) => column);

  GeneratedColumn<int> get gad2Score =>
      $composableBuilder(column: $table.gad2Score, builder: (column) => column);

  GeneratedColumn<int> get totalScore => $composableBuilder(
    column: $table.totalScore,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);
}

class $$MoodScreeningsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MoodScreeningsTable,
          MoodScreening,
          $$MoodScreeningsTableFilterComposer,
          $$MoodScreeningsTableOrderingComposer,
          $$MoodScreeningsTableAnnotationComposer,
          $$MoodScreeningsTableCreateCompanionBuilder,
          $$MoodScreeningsTableUpdateCompanionBuilder,
          (
            MoodScreening,
            BaseReferences<_$AppDatabase, $MoodScreeningsTable, MoodScreening>,
          ),
          MoodScreening,
          PrefetchHooks Function()
        > {
  $$MoodScreeningsTableTableManager(
    _$AppDatabase db,
    $MoodScreeningsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MoodScreeningsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MoodScreeningsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MoodScreeningsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<DateTime> completedAt = const Value.absent(),
                Value<int> phq2Score = const Value.absent(),
                Value<int> gad2Score = const Value.absent(),
                Value<int> totalScore = const Value.absent(),
                Value<String> notes = const Value.absent(),
              }) => MoodScreeningsCompanion(
                id: id,
                completedAt: completedAt,
                phq2Score: phq2Score,
                gad2Score: gad2Score,
                totalScore: totalScore,
                notes: notes,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required DateTime completedAt,
                required int phq2Score,
                required int gad2Score,
                required int totalScore,
                Value<String> notes = const Value.absent(),
              }) => MoodScreeningsCompanion.insert(
                id: id,
                completedAt: completedAt,
                phq2Score: phq2Score,
                gad2Score: gad2Score,
                totalScore: totalScore,
                notes: notes,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$MoodScreeningsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MoodScreeningsTable,
      MoodScreening,
      $$MoodScreeningsTableFilterComposer,
      $$MoodScreeningsTableOrderingComposer,
      $$MoodScreeningsTableAnnotationComposer,
      $$MoodScreeningsTableCreateCompanionBuilder,
      $$MoodScreeningsTableUpdateCompanionBuilder,
      (
        MoodScreening,
        BaseReferences<_$AppDatabase, $MoodScreeningsTable, MoodScreening>,
      ),
      MoodScreening,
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
  $$CompanionProfilesTableTableManager get companionProfiles =>
      $$CompanionProfilesTableTableManager(_db, _db.companionProfiles);
  $$PacingTasksTableTableManager get pacingTasks =>
      $$PacingTasksTableTableManager(_db, _db.pacingTasks);
  $$MfisCheckInsTableTableManager get mfisCheckIns =>
      $$MfisCheckInsTableTableManager(_db, _db.mfisCheckIns);
  $$DailyMissionsTableTableManager get dailyMissions =>
      $$DailyMissionsTableTableManager(_db, _db.dailyMissions);
  $$MorningCheckInsTableTableManager get morningCheckIns =>
      $$MorningCheckInsTableTableManager(_db, _db.morningCheckIns);
  $$MoodScreeningsTableTableManager get moodScreenings =>
      $$MoodScreeningsTableTableManager(_db, _db.moodScreenings);
}
