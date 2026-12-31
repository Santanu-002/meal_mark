// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $ProfilesTable extends Profiles
    with TableInfo<$ProfilesTable, ProfileRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ProfilesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _emailMeta = const VerificationMeta('email');
  @override
  late final GeneratedColumn<String> email = GeneratedColumn<String>(
    'email',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _displayNameMeta = const VerificationMeta(
    'displayName',
  );
  @override
  late final GeneratedColumn<String> displayName = GeneratedColumn<String>(
    'display_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isNameUnsentMeta = const VerificationMeta(
    'isNameUnsent',
  );
  @override
  late final GeneratedColumn<bool> isNameUnsent = GeneratedColumn<bool>(
    'is_name_unsent',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_name_unsent" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [id, email, displayName, isNameUnsent];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'profiles';
  @override
  VerificationContext validateIntegrity(
    Insertable<ProfileRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('email')) {
      context.handle(
        _emailMeta,
        email.isAcceptableOrUnknown(data['email']!, _emailMeta),
      );
    }
    if (data.containsKey('display_name')) {
      context.handle(
        _displayNameMeta,
        displayName.isAcceptableOrUnknown(
          data['display_name']!,
          _displayNameMeta,
        ),
      );
    }
    if (data.containsKey('is_name_unsent')) {
      context.handle(
        _isNameUnsentMeta,
        isNameUnsent.isAcceptableOrUnknown(
          data['is_name_unsent']!,
          _isNameUnsentMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ProfileRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ProfileRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      email: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}email'],
      ),
      displayName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}display_name'],
      ),
      isNameUnsent: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_name_unsent'],
      )!,
    );
  }

  @override
  $ProfilesTable createAlias(String alias) {
    return $ProfilesTable(attachedDatabase, alias);
  }
}

class ProfileRow extends DataClass implements Insertable<ProfileRow> {
  final String id;
  final String? email;
  final String? displayName;

  /// Whether the API does not have [displayName] yet.
  final bool isNameUnsent;
  const ProfileRow({
    required this.id,
    this.email,
    this.displayName,
    required this.isNameUnsent,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    if (!nullToAbsent || email != null) {
      map['email'] = Variable<String>(email);
    }
    if (!nullToAbsent || displayName != null) {
      map['display_name'] = Variable<String>(displayName);
    }
    map['is_name_unsent'] = Variable<bool>(isNameUnsent);
    return map;
  }

  ProfilesCompanion toCompanion(bool nullToAbsent) {
    return ProfilesCompanion(
      id: Value(id),
      email: email == null && nullToAbsent
          ? const Value.absent()
          : Value(email),
      displayName: displayName == null && nullToAbsent
          ? const Value.absent()
          : Value(displayName),
      isNameUnsent: Value(isNameUnsent),
    );
  }

  factory ProfileRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ProfileRow(
      id: serializer.fromJson<String>(json['id']),
      email: serializer.fromJson<String?>(json['email']),
      displayName: serializer.fromJson<String?>(json['displayName']),
      isNameUnsent: serializer.fromJson<bool>(json['isNameUnsent']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'email': serializer.toJson<String?>(email),
      'displayName': serializer.toJson<String?>(displayName),
      'isNameUnsent': serializer.toJson<bool>(isNameUnsent),
    };
  }

  ProfileRow copyWith({
    String? id,
    Value<String?> email = const Value.absent(),
    Value<String?> displayName = const Value.absent(),
    bool? isNameUnsent,
  }) => ProfileRow(
    id: id ?? this.id,
    email: email.present ? email.value : this.email,
    displayName: displayName.present ? displayName.value : this.displayName,
    isNameUnsent: isNameUnsent ?? this.isNameUnsent,
  );
  ProfileRow copyWithCompanion(ProfilesCompanion data) {
    return ProfileRow(
      id: data.id.present ? data.id.value : this.id,
      email: data.email.present ? data.email.value : this.email,
      displayName: data.displayName.present
          ? data.displayName.value
          : this.displayName,
      isNameUnsent: data.isNameUnsent.present
          ? data.isNameUnsent.value
          : this.isNameUnsent,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ProfileRow(')
          ..write('id: $id, ')
          ..write('email: $email, ')
          ..write('displayName: $displayName, ')
          ..write('isNameUnsent: $isNameUnsent')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, email, displayName, isNameUnsent);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ProfileRow &&
          other.id == this.id &&
          other.email == this.email &&
          other.displayName == this.displayName &&
          other.isNameUnsent == this.isNameUnsent);
}

class ProfilesCompanion extends UpdateCompanion<ProfileRow> {
  final Value<String> id;
  final Value<String?> email;
  final Value<String?> displayName;
  final Value<bool> isNameUnsent;
  final Value<int> rowid;
  const ProfilesCompanion({
    this.id = const Value.absent(),
    this.email = const Value.absent(),
    this.displayName = const Value.absent(),
    this.isNameUnsent = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ProfilesCompanion.insert({
    required String id,
    this.email = const Value.absent(),
    this.displayName = const Value.absent(),
    this.isNameUnsent = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id);
  static Insertable<ProfileRow> custom({
    Expression<String>? id,
    Expression<String>? email,
    Expression<String>? displayName,
    Expression<bool>? isNameUnsent,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (email != null) 'email': email,
      if (displayName != null) 'display_name': displayName,
      if (isNameUnsent != null) 'is_name_unsent': isNameUnsent,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ProfilesCompanion copyWith({
    Value<String>? id,
    Value<String?>? email,
    Value<String?>? displayName,
    Value<bool>? isNameUnsent,
    Value<int>? rowid,
  }) {
    return ProfilesCompanion(
      id: id ?? this.id,
      email: email ?? this.email,
      displayName: displayName ?? this.displayName,
      isNameUnsent: isNameUnsent ?? this.isNameUnsent,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (email.present) {
      map['email'] = Variable<String>(email.value);
    }
    if (displayName.present) {
      map['display_name'] = Variable<String>(displayName.value);
    }
    if (isNameUnsent.present) {
      map['is_name_unsent'] = Variable<bool>(isNameUnsent.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ProfilesCompanion(')
          ..write('id: $id, ')
          ..write('email: $email, ')
          ..write('displayName: $displayName, ')
          ..write('isNameUnsent: $isNameUnsent, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $VendorsTable extends Vendors with TableInfo<$VendorsTable, VendorRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $VendorsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _ownerIdMeta = const VerificationMeta(
    'ownerId',
  );
  @override
  late final GeneratedColumn<String> ownerId = GeneratedColumn<String>(
    'owner_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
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
  static const VerificationMeta _colorMeta = const VerificationMeta('color');
  @override
  late final GeneratedColumn<String> color = GeneratedColumn<String>(
    'color',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _iconMeta = const VerificationMeta('icon');
  @override
  late final GeneratedColumn<String> icon = GeneratedColumn<String>(
    'icon',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isArchivedMeta = const VerificationMeta(
    'isArchived',
  );
  @override
  late final GeneratedColumn<bool> isArchived = GeneratedColumn<bool>(
    'is_archived',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_archived" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    ownerId,
    name,
    color,
    icon,
    isArchived,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'vendors';
  @override
  VerificationContext validateIntegrity(
    Insertable<VendorRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('owner_id')) {
      context.handle(
        _ownerIdMeta,
        ownerId.isAcceptableOrUnknown(data['owner_id']!, _ownerIdMeta),
      );
    } else if (isInserting) {
      context.missing(_ownerIdMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('color')) {
      context.handle(
        _colorMeta,
        color.isAcceptableOrUnknown(data['color']!, _colorMeta),
      );
    } else if (isInserting) {
      context.missing(_colorMeta);
    }
    if (data.containsKey('icon')) {
      context.handle(
        _iconMeta,
        icon.isAcceptableOrUnknown(data['icon']!, _iconMeta),
      );
    } else if (isInserting) {
      context.missing(_iconMeta);
    }
    if (data.containsKey('is_archived')) {
      context.handle(
        _isArchivedMeta,
        isArchived.isAcceptableOrUnknown(data['is_archived']!, _isArchivedMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  VendorRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return VendorRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      ownerId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}owner_id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      color: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}color'],
      )!,
      icon: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}icon'],
      )!,
      isArchived: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_archived'],
      )!,
    );
  }

  @override
  $VendorsTable createAlias(String alias) {
    return $VendorsTable(attachedDatabase, alias);
  }
}

class VendorRow extends DataClass implements Insertable<VendorRow> {
  final String id;

  /// A user ID, or the guest's.
  final String ownerId;
  final String name;
  final String color;
  final String icon;

  /// Kept for past meals, and hidden everywhere else.
  final bool isArchived;
  const VendorRow({
    required this.id,
    required this.ownerId,
    required this.name,
    required this.color,
    required this.icon,
    required this.isArchived,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['owner_id'] = Variable<String>(ownerId);
    map['name'] = Variable<String>(name);
    map['color'] = Variable<String>(color);
    map['icon'] = Variable<String>(icon);
    map['is_archived'] = Variable<bool>(isArchived);
    return map;
  }

  VendorsCompanion toCompanion(bool nullToAbsent) {
    return VendorsCompanion(
      id: Value(id),
      ownerId: Value(ownerId),
      name: Value(name),
      color: Value(color),
      icon: Value(icon),
      isArchived: Value(isArchived),
    );
  }

  factory VendorRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return VendorRow(
      id: serializer.fromJson<String>(json['id']),
      ownerId: serializer.fromJson<String>(json['ownerId']),
      name: serializer.fromJson<String>(json['name']),
      color: serializer.fromJson<String>(json['color']),
      icon: serializer.fromJson<String>(json['icon']),
      isArchived: serializer.fromJson<bool>(json['isArchived']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'ownerId': serializer.toJson<String>(ownerId),
      'name': serializer.toJson<String>(name),
      'color': serializer.toJson<String>(color),
      'icon': serializer.toJson<String>(icon),
      'isArchived': serializer.toJson<bool>(isArchived),
    };
  }

  VendorRow copyWith({
    String? id,
    String? ownerId,
    String? name,
    String? color,
    String? icon,
    bool? isArchived,
  }) => VendorRow(
    id: id ?? this.id,
    ownerId: ownerId ?? this.ownerId,
    name: name ?? this.name,
    color: color ?? this.color,
    icon: icon ?? this.icon,
    isArchived: isArchived ?? this.isArchived,
  );
  VendorRow copyWithCompanion(VendorsCompanion data) {
    return VendorRow(
      id: data.id.present ? data.id.value : this.id,
      ownerId: data.ownerId.present ? data.ownerId.value : this.ownerId,
      name: data.name.present ? data.name.value : this.name,
      color: data.color.present ? data.color.value : this.color,
      icon: data.icon.present ? data.icon.value : this.icon,
      isArchived: data.isArchived.present
          ? data.isArchived.value
          : this.isArchived,
    );
  }

  @override
  String toString() {
    return (StringBuffer('VendorRow(')
          ..write('id: $id, ')
          ..write('ownerId: $ownerId, ')
          ..write('name: $name, ')
          ..write('color: $color, ')
          ..write('icon: $icon, ')
          ..write('isArchived: $isArchived')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, ownerId, name, color, icon, isArchived);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is VendorRow &&
          other.id == this.id &&
          other.ownerId == this.ownerId &&
          other.name == this.name &&
          other.color == this.color &&
          other.icon == this.icon &&
          other.isArchived == this.isArchived);
}

class VendorsCompanion extends UpdateCompanion<VendorRow> {
  final Value<String> id;
  final Value<String> ownerId;
  final Value<String> name;
  final Value<String> color;
  final Value<String> icon;
  final Value<bool> isArchived;
  final Value<int> rowid;
  const VendorsCompanion({
    this.id = const Value.absent(),
    this.ownerId = const Value.absent(),
    this.name = const Value.absent(),
    this.color = const Value.absent(),
    this.icon = const Value.absent(),
    this.isArchived = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  VendorsCompanion.insert({
    required String id,
    required String ownerId,
    required String name,
    required String color,
    required String icon,
    this.isArchived = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       ownerId = Value(ownerId),
       name = Value(name),
       color = Value(color),
       icon = Value(icon);
  static Insertable<VendorRow> custom({
    Expression<String>? id,
    Expression<String>? ownerId,
    Expression<String>? name,
    Expression<String>? color,
    Expression<String>? icon,
    Expression<bool>? isArchived,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (ownerId != null) 'owner_id': ownerId,
      if (name != null) 'name': name,
      if (color != null) 'color': color,
      if (icon != null) 'icon': icon,
      if (isArchived != null) 'is_archived': isArchived,
      if (rowid != null) 'rowid': rowid,
    });
  }

  VendorsCompanion copyWith({
    Value<String>? id,
    Value<String>? ownerId,
    Value<String>? name,
    Value<String>? color,
    Value<String>? icon,
    Value<bool>? isArchived,
    Value<int>? rowid,
  }) {
    return VendorsCompanion(
      id: id ?? this.id,
      ownerId: ownerId ?? this.ownerId,
      name: name ?? this.name,
      color: color ?? this.color,
      icon: icon ?? this.icon,
      isArchived: isArchived ?? this.isArchived,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (ownerId.present) {
      map['owner_id'] = Variable<String>(ownerId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (color.present) {
      map['color'] = Variable<String>(color.value);
    }
    if (icon.present) {
      map['icon'] = Variable<String>(icon.value);
    }
    if (isArchived.present) {
      map['is_archived'] = Variable<bool>(isArchived.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('VendorsCompanion(')
          ..write('id: $id, ')
          ..write('ownerId: $ownerId, ')
          ..write('name: $name, ')
          ..write('color: $color, ')
          ..write('icon: $icon, ')
          ..write('isArchived: $isArchived, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $MealsTable extends Meals with TableInfo<$MealsTable, MealRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MealsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _ownerIdMeta = const VerificationMeta(
    'ownerId',
  );
  @override
  late final GeneratedColumn<String> ownerId = GeneratedColumn<String>(
    'owner_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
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
  static const VerificationMeta _iconMeta = const VerificationMeta('icon');
  @override
  late final GeneratedColumn<String> icon = GeneratedColumn<String>(
    'icon',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _positionMeta = const VerificationMeta(
    'position',
  );
  @override
  late final GeneratedColumn<int> position = GeneratedColumn<int>(
    'position',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _halfPlatesMeta = const VerificationMeta(
    'halfPlates',
  );
  @override
  late final GeneratedColumn<int> halfPlates = GeneratedColumn<int>(
    'half_plates',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, String> startsOn =
      GeneratedColumn<String>(
        'starts_on',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<DateTime>($MealsTable.$converterstartsOn);
  static const VerificationMeta _isBlankNotTakenMeta = const VerificationMeta(
    'isBlankNotTaken',
  );
  @override
  late final GeneratedColumn<bool> isBlankNotTaken = GeneratedColumn<bool>(
    'is_blank_not_taken',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_blank_not_taken" IN (0, 1))',
    ),
  );
  static const VerificationMeta _autoFromMeta = const VerificationMeta(
    'autoFrom',
  );
  @override
  late final GeneratedColumn<DateTime> autoFrom = GeneratedColumn<DateTime>(
    'auto_from',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _autoDelayMeta = const VerificationMeta(
    'autoDelay',
  );
  @override
  late final GeneratedColumn<int> autoDelay = GeneratedColumn<int>(
    'auto_delay',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(30),
  );
  static const VerificationMeta _isArchivedMeta = const VerificationMeta(
    'isArchived',
  );
  @override
  late final GeneratedColumn<bool> isArchived = GeneratedColumn<bool>(
    'is_archived',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_archived" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    ownerId,
    name,
    icon,
    position,
    halfPlates,
    startsOn,
    isBlankNotTaken,
    autoFrom,
    autoDelay,
    isArchived,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'meals';
  @override
  VerificationContext validateIntegrity(
    Insertable<MealRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('owner_id')) {
      context.handle(
        _ownerIdMeta,
        ownerId.isAcceptableOrUnknown(data['owner_id']!, _ownerIdMeta),
      );
    } else if (isInserting) {
      context.missing(_ownerIdMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('icon')) {
      context.handle(
        _iconMeta,
        icon.isAcceptableOrUnknown(data['icon']!, _iconMeta),
      );
    } else if (isInserting) {
      context.missing(_iconMeta);
    }
    if (data.containsKey('position')) {
      context.handle(
        _positionMeta,
        position.isAcceptableOrUnknown(data['position']!, _positionMeta),
      );
    } else if (isInserting) {
      context.missing(_positionMeta);
    }
    if (data.containsKey('half_plates')) {
      context.handle(
        _halfPlatesMeta,
        halfPlates.isAcceptableOrUnknown(data['half_plates']!, _halfPlatesMeta),
      );
    } else if (isInserting) {
      context.missing(_halfPlatesMeta);
    }
    if (data.containsKey('is_blank_not_taken')) {
      context.handle(
        _isBlankNotTakenMeta,
        isBlankNotTaken.isAcceptableOrUnknown(
          data['is_blank_not_taken']!,
          _isBlankNotTakenMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_isBlankNotTakenMeta);
    }
    if (data.containsKey('auto_from')) {
      context.handle(
        _autoFromMeta,
        autoFrom.isAcceptableOrUnknown(data['auto_from']!, _autoFromMeta),
      );
    }
    if (data.containsKey('auto_delay')) {
      context.handle(
        _autoDelayMeta,
        autoDelay.isAcceptableOrUnknown(data['auto_delay']!, _autoDelayMeta),
      );
    }
    if (data.containsKey('is_archived')) {
      context.handle(
        _isArchivedMeta,
        isArchived.isAcceptableOrUnknown(data['is_archived']!, _isArchivedMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MealRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MealRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      ownerId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}owner_id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      icon: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}icon'],
      )!,
      position: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}position'],
      )!,
      halfPlates: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}half_plates'],
      )!,
      startsOn: $MealsTable.$converterstartsOn.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}starts_on'],
        )!,
      ),
      isBlankNotTaken: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_blank_not_taken'],
      )!,
      autoFrom: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}auto_from'],
      ),
      autoDelay: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}auto_delay'],
      )!,
      isArchived: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_archived'],
      )!,
    );
  }

  @override
  $MealsTable createAlias(String alias) {
    return $MealsTable(attachedDatabase, alias);
  }

  static TypeConverter<DateTime, String> $converterstartsOn =
      const DateConverter();
}

class MealRow extends DataClass implements Insertable<MealRow> {
  final String id;

  /// A user ID, or the guest's.
  final String ownerId;
  final String name;
  final String icon;
  final int position;
  final int halfPlates;
  final DateTime startsOn;
  final bool isBlankNotTaken;

  /// Marked automatically from here on. Null if the user marks it.
  final DateTime? autoFrom;

  /// Minutes between the meal and its automatic mark.
  final int autoDelay;

  /// Kept for past marks, and hidden everywhere else.
  final bool isArchived;
  const MealRow({
    required this.id,
    required this.ownerId,
    required this.name,
    required this.icon,
    required this.position,
    required this.halfPlates,
    required this.startsOn,
    required this.isBlankNotTaken,
    this.autoFrom,
    required this.autoDelay,
    required this.isArchived,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['owner_id'] = Variable<String>(ownerId);
    map['name'] = Variable<String>(name);
    map['icon'] = Variable<String>(icon);
    map['position'] = Variable<int>(position);
    map['half_plates'] = Variable<int>(halfPlates);
    {
      map['starts_on'] = Variable<String>(
        $MealsTable.$converterstartsOn.toSql(startsOn),
      );
    }
    map['is_blank_not_taken'] = Variable<bool>(isBlankNotTaken);
    if (!nullToAbsent || autoFrom != null) {
      map['auto_from'] = Variable<DateTime>(autoFrom);
    }
    map['auto_delay'] = Variable<int>(autoDelay);
    map['is_archived'] = Variable<bool>(isArchived);
    return map;
  }

  MealsCompanion toCompanion(bool nullToAbsent) {
    return MealsCompanion(
      id: Value(id),
      ownerId: Value(ownerId),
      name: Value(name),
      icon: Value(icon),
      position: Value(position),
      halfPlates: Value(halfPlates),
      startsOn: Value(startsOn),
      isBlankNotTaken: Value(isBlankNotTaken),
      autoFrom: autoFrom == null && nullToAbsent
          ? const Value.absent()
          : Value(autoFrom),
      autoDelay: Value(autoDelay),
      isArchived: Value(isArchived),
    );
  }

  factory MealRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MealRow(
      id: serializer.fromJson<String>(json['id']),
      ownerId: serializer.fromJson<String>(json['ownerId']),
      name: serializer.fromJson<String>(json['name']),
      icon: serializer.fromJson<String>(json['icon']),
      position: serializer.fromJson<int>(json['position']),
      halfPlates: serializer.fromJson<int>(json['halfPlates']),
      startsOn: serializer.fromJson<DateTime>(json['startsOn']),
      isBlankNotTaken: serializer.fromJson<bool>(json['isBlankNotTaken']),
      autoFrom: serializer.fromJson<DateTime?>(json['autoFrom']),
      autoDelay: serializer.fromJson<int>(json['autoDelay']),
      isArchived: serializer.fromJson<bool>(json['isArchived']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'ownerId': serializer.toJson<String>(ownerId),
      'name': serializer.toJson<String>(name),
      'icon': serializer.toJson<String>(icon),
      'position': serializer.toJson<int>(position),
      'halfPlates': serializer.toJson<int>(halfPlates),
      'startsOn': serializer.toJson<DateTime>(startsOn),
      'isBlankNotTaken': serializer.toJson<bool>(isBlankNotTaken),
      'autoFrom': serializer.toJson<DateTime?>(autoFrom),
      'autoDelay': serializer.toJson<int>(autoDelay),
      'isArchived': serializer.toJson<bool>(isArchived),
    };
  }

  MealRow copyWith({
    String? id,
    String? ownerId,
    String? name,
    String? icon,
    int? position,
    int? halfPlates,
    DateTime? startsOn,
    bool? isBlankNotTaken,
    Value<DateTime?> autoFrom = const Value.absent(),
    int? autoDelay,
    bool? isArchived,
  }) => MealRow(
    id: id ?? this.id,
    ownerId: ownerId ?? this.ownerId,
    name: name ?? this.name,
    icon: icon ?? this.icon,
    position: position ?? this.position,
    halfPlates: halfPlates ?? this.halfPlates,
    startsOn: startsOn ?? this.startsOn,
    isBlankNotTaken: isBlankNotTaken ?? this.isBlankNotTaken,
    autoFrom: autoFrom.present ? autoFrom.value : this.autoFrom,
    autoDelay: autoDelay ?? this.autoDelay,
    isArchived: isArchived ?? this.isArchived,
  );
  MealRow copyWithCompanion(MealsCompanion data) {
    return MealRow(
      id: data.id.present ? data.id.value : this.id,
      ownerId: data.ownerId.present ? data.ownerId.value : this.ownerId,
      name: data.name.present ? data.name.value : this.name,
      icon: data.icon.present ? data.icon.value : this.icon,
      position: data.position.present ? data.position.value : this.position,
      halfPlates: data.halfPlates.present
          ? data.halfPlates.value
          : this.halfPlates,
      startsOn: data.startsOn.present ? data.startsOn.value : this.startsOn,
      isBlankNotTaken: data.isBlankNotTaken.present
          ? data.isBlankNotTaken.value
          : this.isBlankNotTaken,
      autoFrom: data.autoFrom.present ? data.autoFrom.value : this.autoFrom,
      autoDelay: data.autoDelay.present ? data.autoDelay.value : this.autoDelay,
      isArchived: data.isArchived.present
          ? data.isArchived.value
          : this.isArchived,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MealRow(')
          ..write('id: $id, ')
          ..write('ownerId: $ownerId, ')
          ..write('name: $name, ')
          ..write('icon: $icon, ')
          ..write('position: $position, ')
          ..write('halfPlates: $halfPlates, ')
          ..write('startsOn: $startsOn, ')
          ..write('isBlankNotTaken: $isBlankNotTaken, ')
          ..write('autoFrom: $autoFrom, ')
          ..write('autoDelay: $autoDelay, ')
          ..write('isArchived: $isArchived')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    ownerId,
    name,
    icon,
    position,
    halfPlates,
    startsOn,
    isBlankNotTaken,
    autoFrom,
    autoDelay,
    isArchived,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MealRow &&
          other.id == this.id &&
          other.ownerId == this.ownerId &&
          other.name == this.name &&
          other.icon == this.icon &&
          other.position == this.position &&
          other.halfPlates == this.halfPlates &&
          other.startsOn == this.startsOn &&
          other.isBlankNotTaken == this.isBlankNotTaken &&
          other.autoFrom == this.autoFrom &&
          other.autoDelay == this.autoDelay &&
          other.isArchived == this.isArchived);
}

class MealsCompanion extends UpdateCompanion<MealRow> {
  final Value<String> id;
  final Value<String> ownerId;
  final Value<String> name;
  final Value<String> icon;
  final Value<int> position;
  final Value<int> halfPlates;
  final Value<DateTime> startsOn;
  final Value<bool> isBlankNotTaken;
  final Value<DateTime?> autoFrom;
  final Value<int> autoDelay;
  final Value<bool> isArchived;
  final Value<int> rowid;
  const MealsCompanion({
    this.id = const Value.absent(),
    this.ownerId = const Value.absent(),
    this.name = const Value.absent(),
    this.icon = const Value.absent(),
    this.position = const Value.absent(),
    this.halfPlates = const Value.absent(),
    this.startsOn = const Value.absent(),
    this.isBlankNotTaken = const Value.absent(),
    this.autoFrom = const Value.absent(),
    this.autoDelay = const Value.absent(),
    this.isArchived = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MealsCompanion.insert({
    required String id,
    required String ownerId,
    required String name,
    required String icon,
    required int position,
    required int halfPlates,
    required DateTime startsOn,
    required bool isBlankNotTaken,
    this.autoFrom = const Value.absent(),
    this.autoDelay = const Value.absent(),
    this.isArchived = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       ownerId = Value(ownerId),
       name = Value(name),
       icon = Value(icon),
       position = Value(position),
       halfPlates = Value(halfPlates),
       startsOn = Value(startsOn),
       isBlankNotTaken = Value(isBlankNotTaken);
  static Insertable<MealRow> custom({
    Expression<String>? id,
    Expression<String>? ownerId,
    Expression<String>? name,
    Expression<String>? icon,
    Expression<int>? position,
    Expression<int>? halfPlates,
    Expression<String>? startsOn,
    Expression<bool>? isBlankNotTaken,
    Expression<DateTime>? autoFrom,
    Expression<int>? autoDelay,
    Expression<bool>? isArchived,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (ownerId != null) 'owner_id': ownerId,
      if (name != null) 'name': name,
      if (icon != null) 'icon': icon,
      if (position != null) 'position': position,
      if (halfPlates != null) 'half_plates': halfPlates,
      if (startsOn != null) 'starts_on': startsOn,
      if (isBlankNotTaken != null) 'is_blank_not_taken': isBlankNotTaken,
      if (autoFrom != null) 'auto_from': autoFrom,
      if (autoDelay != null) 'auto_delay': autoDelay,
      if (isArchived != null) 'is_archived': isArchived,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MealsCompanion copyWith({
    Value<String>? id,
    Value<String>? ownerId,
    Value<String>? name,
    Value<String>? icon,
    Value<int>? position,
    Value<int>? halfPlates,
    Value<DateTime>? startsOn,
    Value<bool>? isBlankNotTaken,
    Value<DateTime?>? autoFrom,
    Value<int>? autoDelay,
    Value<bool>? isArchived,
    Value<int>? rowid,
  }) {
    return MealsCompanion(
      id: id ?? this.id,
      ownerId: ownerId ?? this.ownerId,
      name: name ?? this.name,
      icon: icon ?? this.icon,
      position: position ?? this.position,
      halfPlates: halfPlates ?? this.halfPlates,
      startsOn: startsOn ?? this.startsOn,
      isBlankNotTaken: isBlankNotTaken ?? this.isBlankNotTaken,
      autoFrom: autoFrom ?? this.autoFrom,
      autoDelay: autoDelay ?? this.autoDelay,
      isArchived: isArchived ?? this.isArchived,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (ownerId.present) {
      map['owner_id'] = Variable<String>(ownerId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (icon.present) {
      map['icon'] = Variable<String>(icon.value);
    }
    if (position.present) {
      map['position'] = Variable<int>(position.value);
    }
    if (halfPlates.present) {
      map['half_plates'] = Variable<int>(halfPlates.value);
    }
    if (startsOn.present) {
      map['starts_on'] = Variable<String>(
        $MealsTable.$converterstartsOn.toSql(startsOn.value),
      );
    }
    if (isBlankNotTaken.present) {
      map['is_blank_not_taken'] = Variable<bool>(isBlankNotTaken.value);
    }
    if (autoFrom.present) {
      map['auto_from'] = Variable<DateTime>(autoFrom.value);
    }
    if (autoDelay.present) {
      map['auto_delay'] = Variable<int>(autoDelay.value);
    }
    if (isArchived.present) {
      map['is_archived'] = Variable<bool>(isArchived.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MealsCompanion(')
          ..write('id: $id, ')
          ..write('ownerId: $ownerId, ')
          ..write('name: $name, ')
          ..write('icon: $icon, ')
          ..write('position: $position, ')
          ..write('halfPlates: $halfPlates, ')
          ..write('startsOn: $startsOn, ')
          ..write('isBlankNotTaken: $isBlankNotTaken, ')
          ..write('autoFrom: $autoFrom, ')
          ..write('autoDelay: $autoDelay, ')
          ..write('isArchived: $isArchived, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $MealDaysTable extends MealDays
    with TableInfo<$MealDaysTable, MealDayRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MealDaysTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _mealIdMeta = const VerificationMeta('mealId');
  @override
  late final GeneratedColumn<String> mealId = GeneratedColumn<String>(
    'meal_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES meals (id)',
    ),
  );
  static const VerificationMeta _weekdayMeta = const VerificationMeta(
    'weekday',
  );
  @override
  late final GeneratedColumn<int> weekday = GeneratedColumn<int>(
    'weekday',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _vendorIdMeta = const VerificationMeta(
    'vendorId',
  );
  @override
  late final GeneratedColumn<String> vendorId = GeneratedColumn<String>(
    'vendor_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES vendors (id)',
    ),
  );
  static const VerificationMeta _minuteMeta = const VerificationMeta('minute');
  @override
  late final GeneratedColumn<int> minute = GeneratedColumn<int>(
    'minute',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isOffMeta = const VerificationMeta('isOff');
  @override
  late final GeneratedColumn<bool> isOff = GeneratedColumn<bool>(
    'is_off',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_off" IN (0, 1))',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [
    mealId,
    weekday,
    vendorId,
    minute,
    isOff,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'meal_days';
  @override
  VerificationContext validateIntegrity(
    Insertable<MealDayRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('meal_id')) {
      context.handle(
        _mealIdMeta,
        mealId.isAcceptableOrUnknown(data['meal_id']!, _mealIdMeta),
      );
    } else if (isInserting) {
      context.missing(_mealIdMeta);
    }
    if (data.containsKey('weekday')) {
      context.handle(
        _weekdayMeta,
        weekday.isAcceptableOrUnknown(data['weekday']!, _weekdayMeta),
      );
    } else if (isInserting) {
      context.missing(_weekdayMeta);
    }
    if (data.containsKey('vendor_id')) {
      context.handle(
        _vendorIdMeta,
        vendorId.isAcceptableOrUnknown(data['vendor_id']!, _vendorIdMeta),
      );
    }
    if (data.containsKey('minute')) {
      context.handle(
        _minuteMeta,
        minute.isAcceptableOrUnknown(data['minute']!, _minuteMeta),
      );
    }
    if (data.containsKey('is_off')) {
      context.handle(
        _isOffMeta,
        isOff.isAcceptableOrUnknown(data['is_off']!, _isOffMeta),
      );
    } else if (isInserting) {
      context.missing(_isOffMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {mealId, weekday};
  @override
  MealDayRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MealDayRow(
      mealId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}meal_id'],
      )!,
      weekday: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}weekday'],
      )!,
      vendorId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}vendor_id'],
      ),
      minute: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}minute'],
      ),
      isOff: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_off'],
      )!,
    );
  }

  @override
  $MealDaysTable createAlias(String alias) {
    return $MealDaysTable(attachedDatabase, alias);
  }
}

class MealDayRow extends DataClass implements Insertable<MealDayRow> {
  final String mealId;

  /// From 1 for Monday to 7 for Sunday, as in [DateTime.weekday].
  final int weekday;
  final String? vendorId;

  /// Minutes after midnight, if known.
  final int? minute;
  final bool isOff;
  const MealDayRow({
    required this.mealId,
    required this.weekday,
    this.vendorId,
    this.minute,
    required this.isOff,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['meal_id'] = Variable<String>(mealId);
    map['weekday'] = Variable<int>(weekday);
    if (!nullToAbsent || vendorId != null) {
      map['vendor_id'] = Variable<String>(vendorId);
    }
    if (!nullToAbsent || minute != null) {
      map['minute'] = Variable<int>(minute);
    }
    map['is_off'] = Variable<bool>(isOff);
    return map;
  }

  MealDaysCompanion toCompanion(bool nullToAbsent) {
    return MealDaysCompanion(
      mealId: Value(mealId),
      weekday: Value(weekday),
      vendorId: vendorId == null && nullToAbsent
          ? const Value.absent()
          : Value(vendorId),
      minute: minute == null && nullToAbsent
          ? const Value.absent()
          : Value(minute),
      isOff: Value(isOff),
    );
  }

  factory MealDayRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MealDayRow(
      mealId: serializer.fromJson<String>(json['mealId']),
      weekday: serializer.fromJson<int>(json['weekday']),
      vendorId: serializer.fromJson<String?>(json['vendorId']),
      minute: serializer.fromJson<int?>(json['minute']),
      isOff: serializer.fromJson<bool>(json['isOff']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'mealId': serializer.toJson<String>(mealId),
      'weekday': serializer.toJson<int>(weekday),
      'vendorId': serializer.toJson<String?>(vendorId),
      'minute': serializer.toJson<int?>(minute),
      'isOff': serializer.toJson<bool>(isOff),
    };
  }

  MealDayRow copyWith({
    String? mealId,
    int? weekday,
    Value<String?> vendorId = const Value.absent(),
    Value<int?> minute = const Value.absent(),
    bool? isOff,
  }) => MealDayRow(
    mealId: mealId ?? this.mealId,
    weekday: weekday ?? this.weekday,
    vendorId: vendorId.present ? vendorId.value : this.vendorId,
    minute: minute.present ? minute.value : this.minute,
    isOff: isOff ?? this.isOff,
  );
  MealDayRow copyWithCompanion(MealDaysCompanion data) {
    return MealDayRow(
      mealId: data.mealId.present ? data.mealId.value : this.mealId,
      weekday: data.weekday.present ? data.weekday.value : this.weekday,
      vendorId: data.vendorId.present ? data.vendorId.value : this.vendorId,
      minute: data.minute.present ? data.minute.value : this.minute,
      isOff: data.isOff.present ? data.isOff.value : this.isOff,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MealDayRow(')
          ..write('mealId: $mealId, ')
          ..write('weekday: $weekday, ')
          ..write('vendorId: $vendorId, ')
          ..write('minute: $minute, ')
          ..write('isOff: $isOff')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(mealId, weekday, vendorId, minute, isOff);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MealDayRow &&
          other.mealId == this.mealId &&
          other.weekday == this.weekday &&
          other.vendorId == this.vendorId &&
          other.minute == this.minute &&
          other.isOff == this.isOff);
}

class MealDaysCompanion extends UpdateCompanion<MealDayRow> {
  final Value<String> mealId;
  final Value<int> weekday;
  final Value<String?> vendorId;
  final Value<int?> minute;
  final Value<bool> isOff;
  final Value<int> rowid;
  const MealDaysCompanion({
    this.mealId = const Value.absent(),
    this.weekday = const Value.absent(),
    this.vendorId = const Value.absent(),
    this.minute = const Value.absent(),
    this.isOff = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MealDaysCompanion.insert({
    required String mealId,
    required int weekday,
    this.vendorId = const Value.absent(),
    this.minute = const Value.absent(),
    required bool isOff,
    this.rowid = const Value.absent(),
  }) : mealId = Value(mealId),
       weekday = Value(weekday),
       isOff = Value(isOff);
  static Insertable<MealDayRow> custom({
    Expression<String>? mealId,
    Expression<int>? weekday,
    Expression<String>? vendorId,
    Expression<int>? minute,
    Expression<bool>? isOff,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (mealId != null) 'meal_id': mealId,
      if (weekday != null) 'weekday': weekday,
      if (vendorId != null) 'vendor_id': vendorId,
      if (minute != null) 'minute': minute,
      if (isOff != null) 'is_off': isOff,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MealDaysCompanion copyWith({
    Value<String>? mealId,
    Value<int>? weekday,
    Value<String?>? vendorId,
    Value<int?>? minute,
    Value<bool>? isOff,
    Value<int>? rowid,
  }) {
    return MealDaysCompanion(
      mealId: mealId ?? this.mealId,
      weekday: weekday ?? this.weekday,
      vendorId: vendorId ?? this.vendorId,
      minute: minute ?? this.minute,
      isOff: isOff ?? this.isOff,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (mealId.present) {
      map['meal_id'] = Variable<String>(mealId.value);
    }
    if (weekday.present) {
      map['weekday'] = Variable<int>(weekday.value);
    }
    if (vendorId.present) {
      map['vendor_id'] = Variable<String>(vendorId.value);
    }
    if (minute.present) {
      map['minute'] = Variable<int>(minute.value);
    }
    if (isOff.present) {
      map['is_off'] = Variable<bool>(isOff.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MealDaysCompanion(')
          ..write('mealId: $mealId, ')
          ..write('weekday: $weekday, ')
          ..write('vendorId: $vendorId, ')
          ..write('minute: $minute, ')
          ..write('isOff: $isOff, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $MealMarksTable extends MealMarks
    with TableInfo<$MealMarksTable, MealMarkRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MealMarksTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _mealIdMeta = const VerificationMeta('mealId');
  @override
  late final GeneratedColumn<String> mealId = GeneratedColumn<String>(
    'meal_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES meals (id)',
    ),
  );
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, String> date =
      GeneratedColumn<String>(
        'date',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<DateTime>($MealMarksTable.$converterdate);
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _vendorIdMeta = const VerificationMeta(
    'vendorId',
  );
  @override
  late final GeneratedColumn<String> vendorId = GeneratedColumn<String>(
    'vendor_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES vendors (id)',
    ),
  );
  static const VerificationMeta _halfPlatesMeta = const VerificationMeta(
    'halfPlates',
  );
  @override
  late final GeneratedColumn<int> halfPlates = GeneratedColumn<int>(
    'half_plates',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _minuteMeta = const VerificationMeta('minute');
  @override
  late final GeneratedColumn<int> minute = GeneratedColumn<int>(
    'minute',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isAutomaticMeta = const VerificationMeta(
    'isAutomatic',
  );
  @override
  late final GeneratedColumn<bool> isAutomatic = GeneratedColumn<bool>(
    'is_automatic',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_automatic" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    mealId,
    date,
    status,
    vendorId,
    halfPlates,
    minute,
    isAutomatic,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'meal_marks';
  @override
  VerificationContext validateIntegrity(
    Insertable<MealMarkRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('meal_id')) {
      context.handle(
        _mealIdMeta,
        mealId.isAcceptableOrUnknown(data['meal_id']!, _mealIdMeta),
      );
    } else if (isInserting) {
      context.missing(_mealIdMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('vendor_id')) {
      context.handle(
        _vendorIdMeta,
        vendorId.isAcceptableOrUnknown(data['vendor_id']!, _vendorIdMeta),
      );
    }
    if (data.containsKey('half_plates')) {
      context.handle(
        _halfPlatesMeta,
        halfPlates.isAcceptableOrUnknown(data['half_plates']!, _halfPlatesMeta),
      );
    } else if (isInserting) {
      context.missing(_halfPlatesMeta);
    }
    if (data.containsKey('minute')) {
      context.handle(
        _minuteMeta,
        minute.isAcceptableOrUnknown(data['minute']!, _minuteMeta),
      );
    }
    if (data.containsKey('is_automatic')) {
      context.handle(
        _isAutomaticMeta,
        isAutomatic.isAcceptableOrUnknown(
          data['is_automatic']!,
          _isAutomaticMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {mealId, date};
  @override
  MealMarkRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MealMarkRow(
      mealId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}meal_id'],
      )!,
      date: $MealMarksTable.$converterdate.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}date'],
        )!,
      ),
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      vendorId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}vendor_id'],
      ),
      halfPlates: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}half_plates'],
      )!,
      minute: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}minute'],
      ),
      isAutomatic: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_automatic'],
      )!,
    );
  }

  @override
  $MealMarksTable createAlias(String alias) {
    return $MealMarksTable(attachedDatabase, alias);
  }

  static TypeConverter<DateTime, String> $converterdate = const DateConverter();
}

class MealMarkRow extends DataClass implements Insertable<MealMarkRow> {
  final String mealId;
  final DateTime date;
  final String status;
  final String? vendorId;
  final int halfPlates;

  /// When it was planned for, in minutes after midnight, if known.
  final int? minute;

  /// Marked by the app rather than the user.
  final bool isAutomatic;
  const MealMarkRow({
    required this.mealId,
    required this.date,
    required this.status,
    this.vendorId,
    required this.halfPlates,
    this.minute,
    required this.isAutomatic,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['meal_id'] = Variable<String>(mealId);
    {
      map['date'] = Variable<String>(
        $MealMarksTable.$converterdate.toSql(date),
      );
    }
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || vendorId != null) {
      map['vendor_id'] = Variable<String>(vendorId);
    }
    map['half_plates'] = Variable<int>(halfPlates);
    if (!nullToAbsent || minute != null) {
      map['minute'] = Variable<int>(minute);
    }
    map['is_automatic'] = Variable<bool>(isAutomatic);
    return map;
  }

  MealMarksCompanion toCompanion(bool nullToAbsent) {
    return MealMarksCompanion(
      mealId: Value(mealId),
      date: Value(date),
      status: Value(status),
      vendorId: vendorId == null && nullToAbsent
          ? const Value.absent()
          : Value(vendorId),
      halfPlates: Value(halfPlates),
      minute: minute == null && nullToAbsent
          ? const Value.absent()
          : Value(minute),
      isAutomatic: Value(isAutomatic),
    );
  }

  factory MealMarkRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MealMarkRow(
      mealId: serializer.fromJson<String>(json['mealId']),
      date: serializer.fromJson<DateTime>(json['date']),
      status: serializer.fromJson<String>(json['status']),
      vendorId: serializer.fromJson<String?>(json['vendorId']),
      halfPlates: serializer.fromJson<int>(json['halfPlates']),
      minute: serializer.fromJson<int?>(json['minute']),
      isAutomatic: serializer.fromJson<bool>(json['isAutomatic']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'mealId': serializer.toJson<String>(mealId),
      'date': serializer.toJson<DateTime>(date),
      'status': serializer.toJson<String>(status),
      'vendorId': serializer.toJson<String?>(vendorId),
      'halfPlates': serializer.toJson<int>(halfPlates),
      'minute': serializer.toJson<int?>(minute),
      'isAutomatic': serializer.toJson<bool>(isAutomatic),
    };
  }

  MealMarkRow copyWith({
    String? mealId,
    DateTime? date,
    String? status,
    Value<String?> vendorId = const Value.absent(),
    int? halfPlates,
    Value<int?> minute = const Value.absent(),
    bool? isAutomatic,
  }) => MealMarkRow(
    mealId: mealId ?? this.mealId,
    date: date ?? this.date,
    status: status ?? this.status,
    vendorId: vendorId.present ? vendorId.value : this.vendorId,
    halfPlates: halfPlates ?? this.halfPlates,
    minute: minute.present ? minute.value : this.minute,
    isAutomatic: isAutomatic ?? this.isAutomatic,
  );
  MealMarkRow copyWithCompanion(MealMarksCompanion data) {
    return MealMarkRow(
      mealId: data.mealId.present ? data.mealId.value : this.mealId,
      date: data.date.present ? data.date.value : this.date,
      status: data.status.present ? data.status.value : this.status,
      vendorId: data.vendorId.present ? data.vendorId.value : this.vendorId,
      halfPlates: data.halfPlates.present
          ? data.halfPlates.value
          : this.halfPlates,
      minute: data.minute.present ? data.minute.value : this.minute,
      isAutomatic: data.isAutomatic.present
          ? data.isAutomatic.value
          : this.isAutomatic,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MealMarkRow(')
          ..write('mealId: $mealId, ')
          ..write('date: $date, ')
          ..write('status: $status, ')
          ..write('vendorId: $vendorId, ')
          ..write('halfPlates: $halfPlates, ')
          ..write('minute: $minute, ')
          ..write('isAutomatic: $isAutomatic')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    mealId,
    date,
    status,
    vendorId,
    halfPlates,
    minute,
    isAutomatic,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MealMarkRow &&
          other.mealId == this.mealId &&
          other.date == this.date &&
          other.status == this.status &&
          other.vendorId == this.vendorId &&
          other.halfPlates == this.halfPlates &&
          other.minute == this.minute &&
          other.isAutomatic == this.isAutomatic);
}

class MealMarksCompanion extends UpdateCompanion<MealMarkRow> {
  final Value<String> mealId;
  final Value<DateTime> date;
  final Value<String> status;
  final Value<String?> vendorId;
  final Value<int> halfPlates;
  final Value<int?> minute;
  final Value<bool> isAutomatic;
  final Value<int> rowid;
  const MealMarksCompanion({
    this.mealId = const Value.absent(),
    this.date = const Value.absent(),
    this.status = const Value.absent(),
    this.vendorId = const Value.absent(),
    this.halfPlates = const Value.absent(),
    this.minute = const Value.absent(),
    this.isAutomatic = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MealMarksCompanion.insert({
    required String mealId,
    required DateTime date,
    required String status,
    this.vendorId = const Value.absent(),
    required int halfPlates,
    this.minute = const Value.absent(),
    this.isAutomatic = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : mealId = Value(mealId),
       date = Value(date),
       status = Value(status),
       halfPlates = Value(halfPlates);
  static Insertable<MealMarkRow> custom({
    Expression<String>? mealId,
    Expression<String>? date,
    Expression<String>? status,
    Expression<String>? vendorId,
    Expression<int>? halfPlates,
    Expression<int>? minute,
    Expression<bool>? isAutomatic,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (mealId != null) 'meal_id': mealId,
      if (date != null) 'date': date,
      if (status != null) 'status': status,
      if (vendorId != null) 'vendor_id': vendorId,
      if (halfPlates != null) 'half_plates': halfPlates,
      if (minute != null) 'minute': minute,
      if (isAutomatic != null) 'is_automatic': isAutomatic,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MealMarksCompanion copyWith({
    Value<String>? mealId,
    Value<DateTime>? date,
    Value<String>? status,
    Value<String?>? vendorId,
    Value<int>? halfPlates,
    Value<int?>? minute,
    Value<bool>? isAutomatic,
    Value<int>? rowid,
  }) {
    return MealMarksCompanion(
      mealId: mealId ?? this.mealId,
      date: date ?? this.date,
      status: status ?? this.status,
      vendorId: vendorId ?? this.vendorId,
      halfPlates: halfPlates ?? this.halfPlates,
      minute: minute ?? this.minute,
      isAutomatic: isAutomatic ?? this.isAutomatic,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (mealId.present) {
      map['meal_id'] = Variable<String>(mealId.value);
    }
    if (date.present) {
      map['date'] = Variable<String>(
        $MealMarksTable.$converterdate.toSql(date.value),
      );
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (vendorId.present) {
      map['vendor_id'] = Variable<String>(vendorId.value);
    }
    if (halfPlates.present) {
      map['half_plates'] = Variable<int>(halfPlates.value);
    }
    if (minute.present) {
      map['minute'] = Variable<int>(minute.value);
    }
    if (isAutomatic.present) {
      map['is_automatic'] = Variable<bool>(isAutomatic.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MealMarksCompanion(')
          ..write('mealId: $mealId, ')
          ..write('date: $date, ')
          ..write('status: $status, ')
          ..write('vendorId: $vendorId, ')
          ..write('halfPlates: $halfPlates, ')
          ..write('minute: $minute, ')
          ..write('isAutomatic: $isAutomatic, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $MarkHistoryTable extends MarkHistory
    with TableInfo<$MarkHistoryTable, MarkHistoryRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MarkHistoryTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _mealIdMeta = const VerificationMeta('mealId');
  @override
  late final GeneratedColumn<String> mealId = GeneratedColumn<String>(
    'meal_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES meals (id)',
    ),
  );
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, String> date =
      GeneratedColumn<String>(
        'date',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<DateTime>($MarkHistoryTable.$converterdate);
  static const VerificationMeta _changedAtMeta = const VerificationMeta(
    'changedAt',
  );
  @override
  late final GeneratedColumn<DateTime> changedAt = GeneratedColumn<DateTime>(
    'changed_at',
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
  static const VerificationMeta _vendorIdMeta = const VerificationMeta(
    'vendorId',
  );
  @override
  late final GeneratedColumn<String> vendorId = GeneratedColumn<String>(
    'vendor_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES vendors (id)',
    ),
  );
  static const VerificationMeta _halfPlatesMeta = const VerificationMeta(
    'halfPlates',
  );
  @override
  late final GeneratedColumn<int> halfPlates = GeneratedColumn<int>(
    'half_plates',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _minuteMeta = const VerificationMeta('minute');
  @override
  late final GeneratedColumn<int> minute = GeneratedColumn<int>(
    'minute',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isAutomaticMeta = const VerificationMeta(
    'isAutomatic',
  );
  @override
  late final GeneratedColumn<bool> isAutomatic = GeneratedColumn<bool>(
    'is_automatic',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_automatic" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _reasonMeta = const VerificationMeta('reason');
  @override
  late final GeneratedColumn<String> reason = GeneratedColumn<String>(
    'reason',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    mealId,
    date,
    changedAt,
    status,
    vendorId,
    halfPlates,
    minute,
    isAutomatic,
    reason,
    note,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'mark_history';
  @override
  VerificationContext validateIntegrity(
    Insertable<MarkHistoryRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('meal_id')) {
      context.handle(
        _mealIdMeta,
        mealId.isAcceptableOrUnknown(data['meal_id']!, _mealIdMeta),
      );
    } else if (isInserting) {
      context.missing(_mealIdMeta);
    }
    if (data.containsKey('changed_at')) {
      context.handle(
        _changedAtMeta,
        changedAt.isAcceptableOrUnknown(data['changed_at']!, _changedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_changedAtMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('vendor_id')) {
      context.handle(
        _vendorIdMeta,
        vendorId.isAcceptableOrUnknown(data['vendor_id']!, _vendorIdMeta),
      );
    }
    if (data.containsKey('half_plates')) {
      context.handle(
        _halfPlatesMeta,
        halfPlates.isAcceptableOrUnknown(data['half_plates']!, _halfPlatesMeta),
      );
    } else if (isInserting) {
      context.missing(_halfPlatesMeta);
    }
    if (data.containsKey('minute')) {
      context.handle(
        _minuteMeta,
        minute.isAcceptableOrUnknown(data['minute']!, _minuteMeta),
      );
    }
    if (data.containsKey('is_automatic')) {
      context.handle(
        _isAutomaticMeta,
        isAutomatic.isAcceptableOrUnknown(
          data['is_automatic']!,
          _isAutomaticMeta,
        ),
      );
    }
    if (data.containsKey('reason')) {
      context.handle(
        _reasonMeta,
        reason.isAcceptableOrUnknown(data['reason']!, _reasonMeta),
      );
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MarkHistoryRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MarkHistoryRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      mealId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}meal_id'],
      )!,
      date: $MarkHistoryTable.$converterdate.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}date'],
        )!,
      ),
      changedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}changed_at'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      vendorId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}vendor_id'],
      ),
      halfPlates: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}half_plates'],
      )!,
      minute: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}minute'],
      ),
      isAutomatic: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_automatic'],
      )!,
      reason: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reason'],
      ),
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      ),
    );
  }

  @override
  $MarkHistoryTable createAlias(String alias) {
    return $MarkHistoryTable(attachedDatabase, alias);
  }

  static TypeConverter<DateTime, String> $converterdate = const DateConverter();
}

class MarkHistoryRow extends DataClass implements Insertable<MarkHistoryRow> {
  final String id;
  final String mealId;
  final DateTime date;
  final DateTime changedAt;
  final String status;
  final String? vendorId;
  final int halfPlates;

  /// When it was planned for, in minutes after midnight, if known.
  final int? minute;

  /// Marked by the app rather than the user.
  final bool isAutomatic;
  final String? reason;
  final String? note;
  const MarkHistoryRow({
    required this.id,
    required this.mealId,
    required this.date,
    required this.changedAt,
    required this.status,
    this.vendorId,
    required this.halfPlates,
    this.minute,
    required this.isAutomatic,
    this.reason,
    this.note,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['meal_id'] = Variable<String>(mealId);
    {
      map['date'] = Variable<String>(
        $MarkHistoryTable.$converterdate.toSql(date),
      );
    }
    map['changed_at'] = Variable<DateTime>(changedAt);
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || vendorId != null) {
      map['vendor_id'] = Variable<String>(vendorId);
    }
    map['half_plates'] = Variable<int>(halfPlates);
    if (!nullToAbsent || minute != null) {
      map['minute'] = Variable<int>(minute);
    }
    map['is_automatic'] = Variable<bool>(isAutomatic);
    if (!nullToAbsent || reason != null) {
      map['reason'] = Variable<String>(reason);
    }
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    return map;
  }

  MarkHistoryCompanion toCompanion(bool nullToAbsent) {
    return MarkHistoryCompanion(
      id: Value(id),
      mealId: Value(mealId),
      date: Value(date),
      changedAt: Value(changedAt),
      status: Value(status),
      vendorId: vendorId == null && nullToAbsent
          ? const Value.absent()
          : Value(vendorId),
      halfPlates: Value(halfPlates),
      minute: minute == null && nullToAbsent
          ? const Value.absent()
          : Value(minute),
      isAutomatic: Value(isAutomatic),
      reason: reason == null && nullToAbsent
          ? const Value.absent()
          : Value(reason),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
    );
  }

  factory MarkHistoryRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MarkHistoryRow(
      id: serializer.fromJson<String>(json['id']),
      mealId: serializer.fromJson<String>(json['mealId']),
      date: serializer.fromJson<DateTime>(json['date']),
      changedAt: serializer.fromJson<DateTime>(json['changedAt']),
      status: serializer.fromJson<String>(json['status']),
      vendorId: serializer.fromJson<String?>(json['vendorId']),
      halfPlates: serializer.fromJson<int>(json['halfPlates']),
      minute: serializer.fromJson<int?>(json['minute']),
      isAutomatic: serializer.fromJson<bool>(json['isAutomatic']),
      reason: serializer.fromJson<String?>(json['reason']),
      note: serializer.fromJson<String?>(json['note']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'mealId': serializer.toJson<String>(mealId),
      'date': serializer.toJson<DateTime>(date),
      'changedAt': serializer.toJson<DateTime>(changedAt),
      'status': serializer.toJson<String>(status),
      'vendorId': serializer.toJson<String?>(vendorId),
      'halfPlates': serializer.toJson<int>(halfPlates),
      'minute': serializer.toJson<int?>(minute),
      'isAutomatic': serializer.toJson<bool>(isAutomatic),
      'reason': serializer.toJson<String?>(reason),
      'note': serializer.toJson<String?>(note),
    };
  }

  MarkHistoryRow copyWith({
    String? id,
    String? mealId,
    DateTime? date,
    DateTime? changedAt,
    String? status,
    Value<String?> vendorId = const Value.absent(),
    int? halfPlates,
    Value<int?> minute = const Value.absent(),
    bool? isAutomatic,
    Value<String?> reason = const Value.absent(),
    Value<String?> note = const Value.absent(),
  }) => MarkHistoryRow(
    id: id ?? this.id,
    mealId: mealId ?? this.mealId,
    date: date ?? this.date,
    changedAt: changedAt ?? this.changedAt,
    status: status ?? this.status,
    vendorId: vendorId.present ? vendorId.value : this.vendorId,
    halfPlates: halfPlates ?? this.halfPlates,
    minute: minute.present ? minute.value : this.minute,
    isAutomatic: isAutomatic ?? this.isAutomatic,
    reason: reason.present ? reason.value : this.reason,
    note: note.present ? note.value : this.note,
  );
  MarkHistoryRow copyWithCompanion(MarkHistoryCompanion data) {
    return MarkHistoryRow(
      id: data.id.present ? data.id.value : this.id,
      mealId: data.mealId.present ? data.mealId.value : this.mealId,
      date: data.date.present ? data.date.value : this.date,
      changedAt: data.changedAt.present ? data.changedAt.value : this.changedAt,
      status: data.status.present ? data.status.value : this.status,
      vendorId: data.vendorId.present ? data.vendorId.value : this.vendorId,
      halfPlates: data.halfPlates.present
          ? data.halfPlates.value
          : this.halfPlates,
      minute: data.minute.present ? data.minute.value : this.minute,
      isAutomatic: data.isAutomatic.present
          ? data.isAutomatic.value
          : this.isAutomatic,
      reason: data.reason.present ? data.reason.value : this.reason,
      note: data.note.present ? data.note.value : this.note,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MarkHistoryRow(')
          ..write('id: $id, ')
          ..write('mealId: $mealId, ')
          ..write('date: $date, ')
          ..write('changedAt: $changedAt, ')
          ..write('status: $status, ')
          ..write('vendorId: $vendorId, ')
          ..write('halfPlates: $halfPlates, ')
          ..write('minute: $minute, ')
          ..write('isAutomatic: $isAutomatic, ')
          ..write('reason: $reason, ')
          ..write('note: $note')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    mealId,
    date,
    changedAt,
    status,
    vendorId,
    halfPlates,
    minute,
    isAutomatic,
    reason,
    note,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MarkHistoryRow &&
          other.id == this.id &&
          other.mealId == this.mealId &&
          other.date == this.date &&
          other.changedAt == this.changedAt &&
          other.status == this.status &&
          other.vendorId == this.vendorId &&
          other.halfPlates == this.halfPlates &&
          other.minute == this.minute &&
          other.isAutomatic == this.isAutomatic &&
          other.reason == this.reason &&
          other.note == this.note);
}

class MarkHistoryCompanion extends UpdateCompanion<MarkHistoryRow> {
  final Value<String> id;
  final Value<String> mealId;
  final Value<DateTime> date;
  final Value<DateTime> changedAt;
  final Value<String> status;
  final Value<String?> vendorId;
  final Value<int> halfPlates;
  final Value<int?> minute;
  final Value<bool> isAutomatic;
  final Value<String?> reason;
  final Value<String?> note;
  final Value<int> rowid;
  const MarkHistoryCompanion({
    this.id = const Value.absent(),
    this.mealId = const Value.absent(),
    this.date = const Value.absent(),
    this.changedAt = const Value.absent(),
    this.status = const Value.absent(),
    this.vendorId = const Value.absent(),
    this.halfPlates = const Value.absent(),
    this.minute = const Value.absent(),
    this.isAutomatic = const Value.absent(),
    this.reason = const Value.absent(),
    this.note = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MarkHistoryCompanion.insert({
    required String id,
    required String mealId,
    required DateTime date,
    required DateTime changedAt,
    required String status,
    this.vendorId = const Value.absent(),
    required int halfPlates,
    this.minute = const Value.absent(),
    this.isAutomatic = const Value.absent(),
    this.reason = const Value.absent(),
    this.note = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       mealId = Value(mealId),
       date = Value(date),
       changedAt = Value(changedAt),
       status = Value(status),
       halfPlates = Value(halfPlates);
  static Insertable<MarkHistoryRow> custom({
    Expression<String>? id,
    Expression<String>? mealId,
    Expression<String>? date,
    Expression<DateTime>? changedAt,
    Expression<String>? status,
    Expression<String>? vendorId,
    Expression<int>? halfPlates,
    Expression<int>? minute,
    Expression<bool>? isAutomatic,
    Expression<String>? reason,
    Expression<String>? note,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (mealId != null) 'meal_id': mealId,
      if (date != null) 'date': date,
      if (changedAt != null) 'changed_at': changedAt,
      if (status != null) 'status': status,
      if (vendorId != null) 'vendor_id': vendorId,
      if (halfPlates != null) 'half_plates': halfPlates,
      if (minute != null) 'minute': minute,
      if (isAutomatic != null) 'is_automatic': isAutomatic,
      if (reason != null) 'reason': reason,
      if (note != null) 'note': note,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MarkHistoryCompanion copyWith({
    Value<String>? id,
    Value<String>? mealId,
    Value<DateTime>? date,
    Value<DateTime>? changedAt,
    Value<String>? status,
    Value<String?>? vendorId,
    Value<int>? halfPlates,
    Value<int?>? minute,
    Value<bool>? isAutomatic,
    Value<String?>? reason,
    Value<String?>? note,
    Value<int>? rowid,
  }) {
    return MarkHistoryCompanion(
      id: id ?? this.id,
      mealId: mealId ?? this.mealId,
      date: date ?? this.date,
      changedAt: changedAt ?? this.changedAt,
      status: status ?? this.status,
      vendorId: vendorId ?? this.vendorId,
      halfPlates: halfPlates ?? this.halfPlates,
      minute: minute ?? this.minute,
      isAutomatic: isAutomatic ?? this.isAutomatic,
      reason: reason ?? this.reason,
      note: note ?? this.note,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (mealId.present) {
      map['meal_id'] = Variable<String>(mealId.value);
    }
    if (date.present) {
      map['date'] = Variable<String>(
        $MarkHistoryTable.$converterdate.toSql(date.value),
      );
    }
    if (changedAt.present) {
      map['changed_at'] = Variable<DateTime>(changedAt.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (vendorId.present) {
      map['vendor_id'] = Variable<String>(vendorId.value);
    }
    if (halfPlates.present) {
      map['half_plates'] = Variable<int>(halfPlates.value);
    }
    if (minute.present) {
      map['minute'] = Variable<int>(minute.value);
    }
    if (isAutomatic.present) {
      map['is_automatic'] = Variable<bool>(isAutomatic.value);
    }
    if (reason.present) {
      map['reason'] = Variable<String>(reason.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MarkHistoryCompanion(')
          ..write('id: $id, ')
          ..write('mealId: $mealId, ')
          ..write('date: $date, ')
          ..write('changedAt: $changedAt, ')
          ..write('status: $status, ')
          ..write('vendorId: $vendorId, ')
          ..write('halfPlates: $halfPlates, ')
          ..write('minute: $minute, ')
          ..write('isAutomatic: $isAutomatic, ')
          ..write('reason: $reason, ')
          ..write('note: $note, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $HolidayRulesTable extends HolidayRules
    with TableInfo<$HolidayRulesTable, HolidayRuleRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $HolidayRulesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _ownerIdMeta = const VerificationMeta(
    'ownerId',
  );
  @override
  late final GeneratedColumn<String> ownerId = GeneratedColumn<String>(
    'owner_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _mealIdMeta = const VerificationMeta('mealId');
  @override
  late final GeneratedColumn<String> mealId = GeneratedColumn<String>(
    'meal_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES meals (id)',
    ),
  );
  static const VerificationMeta _vendorIdMeta = const VerificationMeta(
    'vendorId',
  );
  @override
  late final GeneratedColumn<String> vendorId = GeneratedColumn<String>(
    'vendor_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES vendors (id)',
    ),
  );
  static const VerificationMeta _datesMeta = const VerificationMeta('dates');
  @override
  late final GeneratedColumn<String> dates = GeneratedColumn<String>(
    'dates',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _minuteMeta = const VerificationMeta('minute');
  @override
  late final GeneratedColumn<int> minute = GeneratedColumn<int>(
    'minute',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    ownerId,
    mealId,
    vendorId,
    dates,
    minute,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'holiday_rules';
  @override
  VerificationContext validateIntegrity(
    Insertable<HolidayRuleRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('owner_id')) {
      context.handle(
        _ownerIdMeta,
        ownerId.isAcceptableOrUnknown(data['owner_id']!, _ownerIdMeta),
      );
    } else if (isInserting) {
      context.missing(_ownerIdMeta);
    }
    if (data.containsKey('meal_id')) {
      context.handle(
        _mealIdMeta,
        mealId.isAcceptableOrUnknown(data['meal_id']!, _mealIdMeta),
      );
    }
    if (data.containsKey('vendor_id')) {
      context.handle(
        _vendorIdMeta,
        vendorId.isAcceptableOrUnknown(data['vendor_id']!, _vendorIdMeta),
      );
    }
    if (data.containsKey('dates')) {
      context.handle(
        _datesMeta,
        dates.isAcceptableOrUnknown(data['dates']!, _datesMeta),
      );
    } else if (isInserting) {
      context.missing(_datesMeta);
    }
    if (data.containsKey('minute')) {
      context.handle(
        _minuteMeta,
        minute.isAcceptableOrUnknown(data['minute']!, _minuteMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  HolidayRuleRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return HolidayRuleRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      ownerId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}owner_id'],
      )!,
      mealId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}meal_id'],
      ),
      vendorId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}vendor_id'],
      ),
      dates: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}dates'],
      )!,
      minute: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}minute'],
      ),
    );
  }

  @override
  $HolidayRulesTable createAlias(String alias) {
    return $HolidayRulesTable(attachedDatabase, alias);
  }
}

class HolidayRuleRow extends DataClass implements Insertable<HolidayRuleRow> {
  final String id;

  /// A user ID, or the guest's.
  final String ownerId;

  /// Null for every meal.
  final String? mealId;
  final String? vendorId;

  /// The dates, as JSON.
  final String dates;

  /// The time instead of the usual one. Null means no meal.
  final int? minute;
  const HolidayRuleRow({
    required this.id,
    required this.ownerId,
    this.mealId,
    this.vendorId,
    required this.dates,
    this.minute,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['owner_id'] = Variable<String>(ownerId);
    if (!nullToAbsent || mealId != null) {
      map['meal_id'] = Variable<String>(mealId);
    }
    if (!nullToAbsent || vendorId != null) {
      map['vendor_id'] = Variable<String>(vendorId);
    }
    map['dates'] = Variable<String>(dates);
    if (!nullToAbsent || minute != null) {
      map['minute'] = Variable<int>(minute);
    }
    return map;
  }

  HolidayRulesCompanion toCompanion(bool nullToAbsent) {
    return HolidayRulesCompanion(
      id: Value(id),
      ownerId: Value(ownerId),
      mealId: mealId == null && nullToAbsent
          ? const Value.absent()
          : Value(mealId),
      vendorId: vendorId == null && nullToAbsent
          ? const Value.absent()
          : Value(vendorId),
      dates: Value(dates),
      minute: minute == null && nullToAbsent
          ? const Value.absent()
          : Value(minute),
    );
  }

  factory HolidayRuleRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return HolidayRuleRow(
      id: serializer.fromJson<String>(json['id']),
      ownerId: serializer.fromJson<String>(json['ownerId']),
      mealId: serializer.fromJson<String?>(json['mealId']),
      vendorId: serializer.fromJson<String?>(json['vendorId']),
      dates: serializer.fromJson<String>(json['dates']),
      minute: serializer.fromJson<int?>(json['minute']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'ownerId': serializer.toJson<String>(ownerId),
      'mealId': serializer.toJson<String?>(mealId),
      'vendorId': serializer.toJson<String?>(vendorId),
      'dates': serializer.toJson<String>(dates),
      'minute': serializer.toJson<int?>(minute),
    };
  }

  HolidayRuleRow copyWith({
    String? id,
    String? ownerId,
    Value<String?> mealId = const Value.absent(),
    Value<String?> vendorId = const Value.absent(),
    String? dates,
    Value<int?> minute = const Value.absent(),
  }) => HolidayRuleRow(
    id: id ?? this.id,
    ownerId: ownerId ?? this.ownerId,
    mealId: mealId.present ? mealId.value : this.mealId,
    vendorId: vendorId.present ? vendorId.value : this.vendorId,
    dates: dates ?? this.dates,
    minute: minute.present ? minute.value : this.minute,
  );
  HolidayRuleRow copyWithCompanion(HolidayRulesCompanion data) {
    return HolidayRuleRow(
      id: data.id.present ? data.id.value : this.id,
      ownerId: data.ownerId.present ? data.ownerId.value : this.ownerId,
      mealId: data.mealId.present ? data.mealId.value : this.mealId,
      vendorId: data.vendorId.present ? data.vendorId.value : this.vendorId,
      dates: data.dates.present ? data.dates.value : this.dates,
      minute: data.minute.present ? data.minute.value : this.minute,
    );
  }

  @override
  String toString() {
    return (StringBuffer('HolidayRuleRow(')
          ..write('id: $id, ')
          ..write('ownerId: $ownerId, ')
          ..write('mealId: $mealId, ')
          ..write('vendorId: $vendorId, ')
          ..write('dates: $dates, ')
          ..write('minute: $minute')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, ownerId, mealId, vendorId, dates, minute);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is HolidayRuleRow &&
          other.id == this.id &&
          other.ownerId == this.ownerId &&
          other.mealId == this.mealId &&
          other.vendorId == this.vendorId &&
          other.dates == this.dates &&
          other.minute == this.minute);
}

class HolidayRulesCompanion extends UpdateCompanion<HolidayRuleRow> {
  final Value<String> id;
  final Value<String> ownerId;
  final Value<String?> mealId;
  final Value<String?> vendorId;
  final Value<String> dates;
  final Value<int?> minute;
  final Value<int> rowid;
  const HolidayRulesCompanion({
    this.id = const Value.absent(),
    this.ownerId = const Value.absent(),
    this.mealId = const Value.absent(),
    this.vendorId = const Value.absent(),
    this.dates = const Value.absent(),
    this.minute = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  HolidayRulesCompanion.insert({
    required String id,
    required String ownerId,
    this.mealId = const Value.absent(),
    this.vendorId = const Value.absent(),
    required String dates,
    this.minute = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       ownerId = Value(ownerId),
       dates = Value(dates);
  static Insertable<HolidayRuleRow> custom({
    Expression<String>? id,
    Expression<String>? ownerId,
    Expression<String>? mealId,
    Expression<String>? vendorId,
    Expression<String>? dates,
    Expression<int>? minute,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (ownerId != null) 'owner_id': ownerId,
      if (mealId != null) 'meal_id': mealId,
      if (vendorId != null) 'vendor_id': vendorId,
      if (dates != null) 'dates': dates,
      if (minute != null) 'minute': minute,
      if (rowid != null) 'rowid': rowid,
    });
  }

  HolidayRulesCompanion copyWith({
    Value<String>? id,
    Value<String>? ownerId,
    Value<String?>? mealId,
    Value<String?>? vendorId,
    Value<String>? dates,
    Value<int?>? minute,
    Value<int>? rowid,
  }) {
    return HolidayRulesCompanion(
      id: id ?? this.id,
      ownerId: ownerId ?? this.ownerId,
      mealId: mealId ?? this.mealId,
      vendorId: vendorId ?? this.vendorId,
      dates: dates ?? this.dates,
      minute: minute ?? this.minute,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (ownerId.present) {
      map['owner_id'] = Variable<String>(ownerId.value);
    }
    if (mealId.present) {
      map['meal_id'] = Variable<String>(mealId.value);
    }
    if (vendorId.present) {
      map['vendor_id'] = Variable<String>(vendorId.value);
    }
    if (dates.present) {
      map['dates'] = Variable<String>(dates.value);
    }
    if (minute.present) {
      map['minute'] = Variable<int>(minute.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('HolidayRulesCompanion(')
          ..write('id: $id, ')
          ..write('ownerId: $ownerId, ')
          ..write('mealId: $mealId, ')
          ..write('vendorId: $vendorId, ')
          ..write('dates: $dates, ')
          ..write('minute: $minute, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $ProfilesTable profiles = $ProfilesTable(this);
  late final $VendorsTable vendors = $VendorsTable(this);
  late final $MealsTable meals = $MealsTable(this);
  late final $MealDaysTable mealDays = $MealDaysTable(this);
  late final $MealMarksTable mealMarks = $MealMarksTable(this);
  late final $MarkHistoryTable markHistory = $MarkHistoryTable(this);
  late final $HolidayRulesTable holidayRules = $HolidayRulesTable(this);
  late final Index markHistoryMealDate = Index(
    'mark_history_meal_date',
    'CREATE INDEX mark_history_meal_date ON mark_history (meal_id, date)',
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    profiles,
    vendors,
    meals,
    mealDays,
    mealMarks,
    markHistory,
    holidayRules,
    markHistoryMealDate,
  ];
}

typedef $$ProfilesTableCreateCompanionBuilder = ProfilesCompanion Function({
  required String id,
  Value<String?> email,
  Value<String?> displayName,
  Value<bool> isNameUnsent,
  Value<int> rowid,
});
typedef $$ProfilesTableUpdateCompanionBuilder = ProfilesCompanion Function({
  Value<String> id,
  Value<String?> email,
  Value<String?> displayName,
  Value<bool> isNameUnsent,
  Value<int> rowid,
});

class $$ProfilesTableFilterComposer
    extends Composer<_$AppDatabase, $ProfilesTable> {
  $$ProfilesTableFilterComposer({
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

  ColumnFilters<String> get email => $composableBuilder(
    column: $table.email,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get displayName => $composableBuilder(
    column: $table.displayName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isNameUnsent => $composableBuilder(
    column: $table.isNameUnsent,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ProfilesTableOrderingComposer
    extends Composer<_$AppDatabase, $ProfilesTable> {
  $$ProfilesTableOrderingComposer({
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

  ColumnOrderings<String> get email => $composableBuilder(
    column: $table.email,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get displayName => $composableBuilder(
    column: $table.displayName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isNameUnsent => $composableBuilder(
    column: $table.isNameUnsent,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ProfilesTableAnnotationComposer
    extends Composer<_$AppDatabase, $ProfilesTable> {
  $$ProfilesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get email =>
      $composableBuilder(column: $table.email, builder: (column) => column);

  GeneratedColumn<String> get displayName => $composableBuilder(
    column: $table.displayName,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isNameUnsent => $composableBuilder(
    column: $table.isNameUnsent,
    builder: (column) => column,
  );
}

class $$ProfilesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ProfilesTable,
          ProfileRow,
          $$ProfilesTableFilterComposer,
          $$ProfilesTableOrderingComposer,
          $$ProfilesTableAnnotationComposer,
          $$ProfilesTableCreateCompanionBuilder,
          $$ProfilesTableUpdateCompanionBuilder,
          (
            ProfileRow,
            BaseReferences<_$AppDatabase, $ProfilesTable, ProfileRow>,
          ),
          ProfileRow,
          PrefetchHooks Function()
        > {
  $$ProfilesTableTableManager(_$AppDatabase db, $ProfilesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ProfilesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ProfilesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ProfilesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String?> email = const Value.absent(),
                Value<String?> displayName = const Value.absent(),
                Value<bool> isNameUnsent = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ProfilesCompanion(
                id: id,
                email: email,
                displayName: displayName,
                isNameUnsent: isNameUnsent,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                Value<String?> email = const Value.absent(),
                Value<String?> displayName = const Value.absent(),
                Value<bool> isNameUnsent = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ProfilesCompanion.insert(
                id: id,
                email: email,
                displayName: displayName,
                isNameUnsent: isNameUnsent,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ProfilesTable, ProfileRow>(table),
                  BaseReferences<_$AppDatabase, $ProfilesTable, ProfileRow>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ProfilesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ProfilesTable,
      ProfileRow,
      $$ProfilesTableFilterComposer,
      $$ProfilesTableOrderingComposer,
      $$ProfilesTableAnnotationComposer,
      $$ProfilesTableCreateCompanionBuilder,
      $$ProfilesTableUpdateCompanionBuilder,
      (ProfileRow, BaseReferences<_$AppDatabase, $ProfilesTable, ProfileRow>),
      ProfileRow,
      PrefetchHooks Function()
    >;
typedef $$VendorsTableCreateCompanionBuilder = VendorsCompanion Function({
  required String id,
  required String ownerId,
  required String name,
  required String color,
  required String icon,
  Value<bool> isArchived,
  Value<int> rowid,
});
typedef $$VendorsTableUpdateCompanionBuilder = VendorsCompanion Function({
  Value<String> id,
  Value<String> ownerId,
  Value<String> name,
  Value<String> color,
  Value<String> icon,
  Value<bool> isArchived,
  Value<int> rowid,
});

final class $$VendorsTableReferences
    extends BaseReferences<_$AppDatabase, $VendorsTable, VendorRow> {
  $$VendorsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$MealDaysTable, List<MealDayRow>>
  _mealDaysRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.mealDays,
    aliasName: 'vendors__id__meal_days__vendor_id',
  );

  $$MealDaysTableProcessedTableManager get mealDaysRefs {
    final manager = $$MealDaysTableTableManager(
      $_db,
      $_db.mealDays,
    ).filter((f) => f.vendorId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_mealDaysRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$MealMarksTable, List<MealMarkRow>>
  _mealMarksRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.mealMarks,
    aliasName: 'vendors__id__meal_marks__vendor_id',
  );

  $$MealMarksTableProcessedTableManager get mealMarksRefs {
    final manager = $$MealMarksTableTableManager(
      $_db,
      $_db.mealMarks,
    ).filter((f) => f.vendorId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_mealMarksRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$MarkHistoryTable, List<MarkHistoryRow>>
  _markHistoryRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.markHistory,
    aliasName: 'vendors__id__mark_history__vendor_id',
  );

  $$MarkHistoryTableProcessedTableManager get markHistoryRefs {
    final manager = $$MarkHistoryTableTableManager(
      $_db,
      $_db.markHistory,
    ).filter((f) => f.vendorId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_markHistoryRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$HolidayRulesTable, List<HolidayRuleRow>>
  _holidayRulesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.holidayRules,
    aliasName: 'vendors__id__holiday_rules__vendor_id',
  );

  $$HolidayRulesTableProcessedTableManager get holidayRulesRefs {
    final manager = $$HolidayRulesTableTableManager(
      $_db,
      $_db.holidayRules,
    ).filter((f) => f.vendorId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_holidayRulesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$VendorsTableFilterComposer
    extends Composer<_$AppDatabase, $VendorsTable> {
  $$VendorsTableFilterComposer({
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

  ColumnFilters<String> get ownerId => $composableBuilder(
    column: $table.ownerId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get color => $composableBuilder(
    column: $table.color,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get icon => $composableBuilder(
    column: $table.icon,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isArchived => $composableBuilder(
    column: $table.isArchived,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> mealDaysRefs(
    Expression<bool> Function($$MealDaysTableFilterComposer f) f,
  ) {
    final $$MealDaysTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.mealDays,
      getReferencedColumn: (t) => t.vendorId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MealDaysTableFilterComposer(
            $db: $db,
            $table: $db.mealDays,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> mealMarksRefs(
    Expression<bool> Function($$MealMarksTableFilterComposer f) f,
  ) {
    final $$MealMarksTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.mealMarks,
      getReferencedColumn: (t) => t.vendorId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MealMarksTableFilterComposer(
            $db: $db,
            $table: $db.mealMarks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> markHistoryRefs(
    Expression<bool> Function($$MarkHistoryTableFilterComposer f) f,
  ) {
    final $$MarkHistoryTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.markHistory,
      getReferencedColumn: (t) => t.vendorId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MarkHistoryTableFilterComposer(
            $db: $db,
            $table: $db.markHistory,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> holidayRulesRefs(
    Expression<bool> Function($$HolidayRulesTableFilterComposer f) f,
  ) {
    final $$HolidayRulesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.holidayRules,
      getReferencedColumn: (t) => t.vendorId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HolidayRulesTableFilterComposer(
            $db: $db,
            $table: $db.holidayRules,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$VendorsTableOrderingComposer
    extends Composer<_$AppDatabase, $VendorsTable> {
  $$VendorsTableOrderingComposer({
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

  ColumnOrderings<String> get ownerId => $composableBuilder(
    column: $table.ownerId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get color => $composableBuilder(
    column: $table.color,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get icon => $composableBuilder(
    column: $table.icon,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isArchived => $composableBuilder(
    column: $table.isArchived,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$VendorsTableAnnotationComposer
    extends Composer<_$AppDatabase, $VendorsTable> {
  $$VendorsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get ownerId =>
      $composableBuilder(column: $table.ownerId, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get color =>
      $composableBuilder(column: $table.color, builder: (column) => column);

  GeneratedColumn<String> get icon =>
      $composableBuilder(column: $table.icon, builder: (column) => column);

  GeneratedColumn<bool> get isArchived => $composableBuilder(
    column: $table.isArchived,
    builder: (column) => column,
  );

  Expression<T> mealDaysRefs<T extends Object>(
    Expression<T> Function($$MealDaysTableAnnotationComposer a) f,
  ) {
    final $$MealDaysTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.mealDays,
      getReferencedColumn: (t) => t.vendorId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MealDaysTableAnnotationComposer(
            $db: $db,
            $table: $db.mealDays,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> mealMarksRefs<T extends Object>(
    Expression<T> Function($$MealMarksTableAnnotationComposer a) f,
  ) {
    final $$MealMarksTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.mealMarks,
      getReferencedColumn: (t) => t.vendorId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MealMarksTableAnnotationComposer(
            $db: $db,
            $table: $db.mealMarks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> markHistoryRefs<T extends Object>(
    Expression<T> Function($$MarkHistoryTableAnnotationComposer a) f,
  ) {
    final $$MarkHistoryTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.markHistory,
      getReferencedColumn: (t) => t.vendorId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MarkHistoryTableAnnotationComposer(
            $db: $db,
            $table: $db.markHistory,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> holidayRulesRefs<T extends Object>(
    Expression<T> Function($$HolidayRulesTableAnnotationComposer a) f,
  ) {
    final $$HolidayRulesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.holidayRules,
      getReferencedColumn: (t) => t.vendorId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HolidayRulesTableAnnotationComposer(
            $db: $db,
            $table: $db.holidayRules,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$VendorsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $VendorsTable,
          VendorRow,
          $$VendorsTableFilterComposer,
          $$VendorsTableOrderingComposer,
          $$VendorsTableAnnotationComposer,
          $$VendorsTableCreateCompanionBuilder,
          $$VendorsTableUpdateCompanionBuilder,
          (VendorRow, $$VendorsTableReferences),
          VendorRow,
          PrefetchHooks Function({
            bool mealDaysRefs,
            bool mealMarksRefs,
            bool markHistoryRefs,
            bool holidayRulesRefs,
          })
        > {
  $$VendorsTableTableManager(_$AppDatabase db, $VendorsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$VendorsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$VendorsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$VendorsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> ownerId = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> color = const Value.absent(),
                Value<String> icon = const Value.absent(),
                Value<bool> isArchived = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => VendorsCompanion(
                id: id,
                ownerId: ownerId,
                name: name,
                color: color,
                icon: icon,
                isArchived: isArchived,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String ownerId,
                required String name,
                required String color,
                required String icon,
                Value<bool> isArchived = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => VendorsCompanion.insert(
                id: id,
                ownerId: ownerId,
                name: name,
                color: color,
                icon: icon,
                isArchived: isArchived,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$VendorsTable, VendorRow>(table),
                  $$VendorsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                mealDaysRefs = false,
                mealMarksRefs = false,
                markHistoryRefs = false,
                holidayRulesRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (mealDaysRefs) db.mealDays,
                    if (mealMarksRefs) db.mealMarks,
                    if (markHistoryRefs) db.markHistory,
                    if (holidayRulesRefs) db.holidayRules,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (mealDaysRefs)
                        await $_getPrefetchedDataByColumns<
                          VendorRow,
                          $VendorsTable,
                          MealDayRow,
                          $MealDaysTable
                        >(
                          currentTable: table,
                          referencedTable: $$VendorsTableReferences
                              ._mealDaysRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$VendorsTableReferences(
                                db,
                                table,
                                p0,
                              ).mealDaysRefs,
                          currentColumn: 'id',
                          referencedColumn: 'vendor_id',
                          typedResults: items,
                        ),
                      if (mealMarksRefs)
                        await $_getPrefetchedDataByColumns<
                          VendorRow,
                          $VendorsTable,
                          MealMarkRow,
                          $MealMarksTable
                        >(
                          currentTable: table,
                          referencedTable: $$VendorsTableReferences
                              ._mealMarksRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$VendorsTableReferences(
                                db,
                                table,
                                p0,
                              ).mealMarksRefs,
                          currentColumn: 'id',
                          referencedColumn: 'vendor_id',
                          typedResults: items,
                        ),
                      if (markHistoryRefs)
                        await $_getPrefetchedDataByColumns<
                          VendorRow,
                          $VendorsTable,
                          MarkHistoryRow,
                          $MarkHistoryTable
                        >(
                          currentTable: table,
                          referencedTable: $$VendorsTableReferences
                              ._markHistoryRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$VendorsTableReferences(
                                db,
                                table,
                                p0,
                              ).markHistoryRefs,
                          currentColumn: 'id',
                          referencedColumn: 'vendor_id',
                          typedResults: items,
                        ),
                      if (holidayRulesRefs)
                        await $_getPrefetchedDataByColumns<
                          VendorRow,
                          $VendorsTable,
                          HolidayRuleRow,
                          $HolidayRulesTable
                        >(
                          currentTable: table,
                          referencedTable: $$VendorsTableReferences
                              ._holidayRulesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$VendorsTableReferences(
                                db,
                                table,
                                p0,
                              ).holidayRulesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'vendor_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$VendorsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $VendorsTable,
      VendorRow,
      $$VendorsTableFilterComposer,
      $$VendorsTableOrderingComposer,
      $$VendorsTableAnnotationComposer,
      $$VendorsTableCreateCompanionBuilder,
      $$VendorsTableUpdateCompanionBuilder,
      (VendorRow, $$VendorsTableReferences),
      VendorRow,
      PrefetchHooks Function({
        bool mealDaysRefs,
        bool mealMarksRefs,
        bool markHistoryRefs,
        bool holidayRulesRefs,
      })
    >;
typedef $$MealsTableCreateCompanionBuilder = MealsCompanion Function({
  required String id,
  required String ownerId,
  required String name,
  required String icon,
  required int position,
  required int halfPlates,
  required DateTime startsOn,
  required bool isBlankNotTaken,
  Value<DateTime?> autoFrom,
  Value<int> autoDelay,
  Value<bool> isArchived,
  Value<int> rowid,
});
typedef $$MealsTableUpdateCompanionBuilder = MealsCompanion Function({
  Value<String> id,
  Value<String> ownerId,
  Value<String> name,
  Value<String> icon,
  Value<int> position,
  Value<int> halfPlates,
  Value<DateTime> startsOn,
  Value<bool> isBlankNotTaken,
  Value<DateTime?> autoFrom,
  Value<int> autoDelay,
  Value<bool> isArchived,
  Value<int> rowid,
});

final class $$MealsTableReferences
    extends BaseReferences<_$AppDatabase, $MealsTable, MealRow> {
  $$MealsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$MealDaysTable, List<MealDayRow>>
  _mealDaysRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.mealDays,
    aliasName: 'meals__id__meal_days__meal_id',
  );

  $$MealDaysTableProcessedTableManager get mealDaysRefs {
    final manager = $$MealDaysTableTableManager(
      $_db,
      $_db.mealDays,
    ).filter((f) => f.mealId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_mealDaysRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$MealMarksTable, List<MealMarkRow>>
  _mealMarksRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.mealMarks,
    aliasName: 'meals__id__meal_marks__meal_id',
  );

  $$MealMarksTableProcessedTableManager get mealMarksRefs {
    final manager = $$MealMarksTableTableManager(
      $_db,
      $_db.mealMarks,
    ).filter((f) => f.mealId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_mealMarksRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$MarkHistoryTable, List<MarkHistoryRow>>
  _markHistoryRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.markHistory,
    aliasName: 'meals__id__mark_history__meal_id',
  );

  $$MarkHistoryTableProcessedTableManager get markHistoryRefs {
    final manager = $$MarkHistoryTableTableManager(
      $_db,
      $_db.markHistory,
    ).filter((f) => f.mealId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_markHistoryRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$HolidayRulesTable, List<HolidayRuleRow>>
  _holidayRulesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.holidayRules,
    aliasName: 'meals__id__holiday_rules__meal_id',
  );

  $$HolidayRulesTableProcessedTableManager get holidayRulesRefs {
    final manager = $$HolidayRulesTableTableManager(
      $_db,
      $_db.holidayRules,
    ).filter((f) => f.mealId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_holidayRulesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$MealsTableFilterComposer extends Composer<_$AppDatabase, $MealsTable> {
  $$MealsTableFilterComposer({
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

  ColumnFilters<String> get ownerId => $composableBuilder(
    column: $table.ownerId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get icon => $composableBuilder(
    column: $table.icon,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get halfPlates => $composableBuilder(
    column: $table.halfPlates,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<DateTime, DateTime, String> get startsOn =>
      $composableBuilder(
        column: $table.startsOn,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<bool> get isBlankNotTaken => $composableBuilder(
    column: $table.isBlankNotTaken,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get autoFrom => $composableBuilder(
    column: $table.autoFrom,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get autoDelay => $composableBuilder(
    column: $table.autoDelay,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isArchived => $composableBuilder(
    column: $table.isArchived,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> mealDaysRefs(
    Expression<bool> Function($$MealDaysTableFilterComposer f) f,
  ) {
    final $$MealDaysTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.mealDays,
      getReferencedColumn: (t) => t.mealId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MealDaysTableFilterComposer(
            $db: $db,
            $table: $db.mealDays,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> mealMarksRefs(
    Expression<bool> Function($$MealMarksTableFilterComposer f) f,
  ) {
    final $$MealMarksTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.mealMarks,
      getReferencedColumn: (t) => t.mealId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MealMarksTableFilterComposer(
            $db: $db,
            $table: $db.mealMarks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> markHistoryRefs(
    Expression<bool> Function($$MarkHistoryTableFilterComposer f) f,
  ) {
    final $$MarkHistoryTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.markHistory,
      getReferencedColumn: (t) => t.mealId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MarkHistoryTableFilterComposer(
            $db: $db,
            $table: $db.markHistory,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> holidayRulesRefs(
    Expression<bool> Function($$HolidayRulesTableFilterComposer f) f,
  ) {
    final $$HolidayRulesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.holidayRules,
      getReferencedColumn: (t) => t.mealId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HolidayRulesTableFilterComposer(
            $db: $db,
            $table: $db.holidayRules,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$MealsTableOrderingComposer
    extends Composer<_$AppDatabase, $MealsTable> {
  $$MealsTableOrderingComposer({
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

  ColumnOrderings<String> get ownerId => $composableBuilder(
    column: $table.ownerId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get icon => $composableBuilder(
    column: $table.icon,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get halfPlates => $composableBuilder(
    column: $table.halfPlates,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get startsOn => $composableBuilder(
    column: $table.startsOn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isBlankNotTaken => $composableBuilder(
    column: $table.isBlankNotTaken,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get autoFrom => $composableBuilder(
    column: $table.autoFrom,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get autoDelay => $composableBuilder(
    column: $table.autoDelay,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isArchived => $composableBuilder(
    column: $table.isArchived,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$MealsTableAnnotationComposer
    extends Composer<_$AppDatabase, $MealsTable> {
  $$MealsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get ownerId =>
      $composableBuilder(column: $table.ownerId, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get icon =>
      $composableBuilder(column: $table.icon, builder: (column) => column);

  GeneratedColumn<int> get position =>
      $composableBuilder(column: $table.position, builder: (column) => column);

  GeneratedColumn<int> get halfPlates => $composableBuilder(
    column: $table.halfPlates,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<DateTime, String> get startsOn =>
      $composableBuilder(column: $table.startsOn, builder: (column) => column);

  GeneratedColumn<bool> get isBlankNotTaken => $composableBuilder(
    column: $table.isBlankNotTaken,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get autoFrom =>
      $composableBuilder(column: $table.autoFrom, builder: (column) => column);

  GeneratedColumn<int> get autoDelay =>
      $composableBuilder(column: $table.autoDelay, builder: (column) => column);

  GeneratedColumn<bool> get isArchived => $composableBuilder(
    column: $table.isArchived,
    builder: (column) => column,
  );

  Expression<T> mealDaysRefs<T extends Object>(
    Expression<T> Function($$MealDaysTableAnnotationComposer a) f,
  ) {
    final $$MealDaysTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.mealDays,
      getReferencedColumn: (t) => t.mealId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MealDaysTableAnnotationComposer(
            $db: $db,
            $table: $db.mealDays,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> mealMarksRefs<T extends Object>(
    Expression<T> Function($$MealMarksTableAnnotationComposer a) f,
  ) {
    final $$MealMarksTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.mealMarks,
      getReferencedColumn: (t) => t.mealId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MealMarksTableAnnotationComposer(
            $db: $db,
            $table: $db.mealMarks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> markHistoryRefs<T extends Object>(
    Expression<T> Function($$MarkHistoryTableAnnotationComposer a) f,
  ) {
    final $$MarkHistoryTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.markHistory,
      getReferencedColumn: (t) => t.mealId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MarkHistoryTableAnnotationComposer(
            $db: $db,
            $table: $db.markHistory,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> holidayRulesRefs<T extends Object>(
    Expression<T> Function($$HolidayRulesTableAnnotationComposer a) f,
  ) {
    final $$HolidayRulesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.holidayRules,
      getReferencedColumn: (t) => t.mealId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HolidayRulesTableAnnotationComposer(
            $db: $db,
            $table: $db.holidayRules,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$MealsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MealsTable,
          MealRow,
          $$MealsTableFilterComposer,
          $$MealsTableOrderingComposer,
          $$MealsTableAnnotationComposer,
          $$MealsTableCreateCompanionBuilder,
          $$MealsTableUpdateCompanionBuilder,
          (MealRow, $$MealsTableReferences),
          MealRow,
          PrefetchHooks Function({
            bool mealDaysRefs,
            bool mealMarksRefs,
            bool markHistoryRefs,
            bool holidayRulesRefs,
          })
        > {
  $$MealsTableTableManager(_$AppDatabase db, $MealsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MealsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MealsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MealsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> ownerId = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> icon = const Value.absent(),
                Value<int> position = const Value.absent(),
                Value<int> halfPlates = const Value.absent(),
                Value<DateTime> startsOn = const Value.absent(),
                Value<bool> isBlankNotTaken = const Value.absent(),
                Value<DateTime?> autoFrom = const Value.absent(),
                Value<int> autoDelay = const Value.absent(),
                Value<bool> isArchived = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MealsCompanion(
                id: id,
                ownerId: ownerId,
                name: name,
                icon: icon,
                position: position,
                halfPlates: halfPlates,
                startsOn: startsOn,
                isBlankNotTaken: isBlankNotTaken,
                autoFrom: autoFrom,
                autoDelay: autoDelay,
                isArchived: isArchived,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String ownerId,
                required String name,
                required String icon,
                required int position,
                required int halfPlates,
                required DateTime startsOn,
                required bool isBlankNotTaken,
                Value<DateTime?> autoFrom = const Value.absent(),
                Value<int> autoDelay = const Value.absent(),
                Value<bool> isArchived = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MealsCompanion.insert(
                id: id,
                ownerId: ownerId,
                name: name,
                icon: icon,
                position: position,
                halfPlates: halfPlates,
                startsOn: startsOn,
                isBlankNotTaken: isBlankNotTaken,
                autoFrom: autoFrom,
                autoDelay: autoDelay,
                isArchived: isArchived,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$MealsTable, MealRow>(table),
                  $$MealsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                mealDaysRefs = false,
                mealMarksRefs = false,
                markHistoryRefs = false,
                holidayRulesRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (mealDaysRefs) db.mealDays,
                    if (mealMarksRefs) db.mealMarks,
                    if (markHistoryRefs) db.markHistory,
                    if (holidayRulesRefs) db.holidayRules,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (mealDaysRefs)
                        await $_getPrefetchedDataByColumns<
                          MealRow,
                          $MealsTable,
                          MealDayRow,
                          $MealDaysTable
                        >(
                          currentTable: table,
                          referencedTable: $$MealsTableReferences
                              ._mealDaysRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$MealsTableReferences(
                                db,
                                table,
                                p0,
                              ).mealDaysRefs,
                          currentColumn: 'id',
                          referencedColumn: 'meal_id',
                          typedResults: items,
                        ),
                      if (mealMarksRefs)
                        await $_getPrefetchedDataByColumns<
                          MealRow,
                          $MealsTable,
                          MealMarkRow,
                          $MealMarksTable
                        >(
                          currentTable: table,
                          referencedTable: $$MealsTableReferences
                              ._mealMarksRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$MealsTableReferences(
                                db,
                                table,
                                p0,
                              ).mealMarksRefs,
                          currentColumn: 'id',
                          referencedColumn: 'meal_id',
                          typedResults: items,
                        ),
                      if (markHistoryRefs)
                        await $_getPrefetchedDataByColumns<
                          MealRow,
                          $MealsTable,
                          MarkHistoryRow,
                          $MarkHistoryTable
                        >(
                          currentTable: table,
                          referencedTable: $$MealsTableReferences
                              ._markHistoryRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$MealsTableReferences(
                                db,
                                table,
                                p0,
                              ).markHistoryRefs,
                          currentColumn: 'id',
                          referencedColumn: 'meal_id',
                          typedResults: items,
                        ),
                      if (holidayRulesRefs)
                        await $_getPrefetchedDataByColumns<
                          MealRow,
                          $MealsTable,
                          HolidayRuleRow,
                          $HolidayRulesTable
                        >(
                          currentTable: table,
                          referencedTable: $$MealsTableReferences
                              ._holidayRulesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$MealsTableReferences(
                                db,
                                table,
                                p0,
                              ).holidayRulesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'meal_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$MealsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MealsTable,
      MealRow,
      $$MealsTableFilterComposer,
      $$MealsTableOrderingComposer,
      $$MealsTableAnnotationComposer,
      $$MealsTableCreateCompanionBuilder,
      $$MealsTableUpdateCompanionBuilder,
      (MealRow, $$MealsTableReferences),
      MealRow,
      PrefetchHooks Function({
        bool mealDaysRefs,
        bool mealMarksRefs,
        bool markHistoryRefs,
        bool holidayRulesRefs,
      })
    >;
typedef $$MealDaysTableCreateCompanionBuilder = MealDaysCompanion Function({
  required String mealId,
  required int weekday,
  Value<String?> vendorId,
  Value<int?> minute,
  required bool isOff,
  Value<int> rowid,
});
typedef $$MealDaysTableUpdateCompanionBuilder = MealDaysCompanion Function({
  Value<String> mealId,
  Value<int> weekday,
  Value<String?> vendorId,
  Value<int?> minute,
  Value<bool> isOff,
  Value<int> rowid,
});

final class $$MealDaysTableReferences
    extends BaseReferences<_$AppDatabase, $MealDaysTable, MealDayRow> {
  $$MealDaysTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $MealsTable _mealIdTable(_$AppDatabase db) =>
      db.meals.createAlias('meal_days__meal_id__meals__id');

  $$MealsTableProcessedTableManager get mealId {
    final $_column = $_itemColumn<String>('meal_id')!;

    final manager = $$MealsTableTableManager(
      $_db,
      $_db.meals,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_mealIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $VendorsTable _vendorIdTable(_$AppDatabase db) =>
      db.vendors.createAlias('meal_days__vendor_id__vendors__id');

  $$VendorsTableProcessedTableManager? get vendorId {
    final $_column = $_itemColumn<String>('vendor_id');
    if ($_column == null) return null;
    final manager = $$VendorsTableTableManager(
      $_db,
      $_db.vendors,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_vendorIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$MealDaysTableFilterComposer
    extends Composer<_$AppDatabase, $MealDaysTable> {
  $$MealDaysTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get weekday => $composableBuilder(
    column: $table.weekday,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get minute => $composableBuilder(
    column: $table.minute,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isOff => $composableBuilder(
    column: $table.isOff,
    builder: (column) => ColumnFilters(column),
  );

  $$MealsTableFilterComposer get mealId {
    final $$MealsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.mealId,
      referencedTable: $db.meals,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MealsTableFilterComposer(
            $db: $db,
            $table: $db.meals,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$VendorsTableFilterComposer get vendorId {
    final $$VendorsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vendorId,
      referencedTable: $db.vendors,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VendorsTableFilterComposer(
            $db: $db,
            $table: $db.vendors,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MealDaysTableOrderingComposer
    extends Composer<_$AppDatabase, $MealDaysTable> {
  $$MealDaysTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get weekday => $composableBuilder(
    column: $table.weekday,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get minute => $composableBuilder(
    column: $table.minute,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isOff => $composableBuilder(
    column: $table.isOff,
    builder: (column) => ColumnOrderings(column),
  );

  $$MealsTableOrderingComposer get mealId {
    final $$MealsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.mealId,
      referencedTable: $db.meals,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MealsTableOrderingComposer(
            $db: $db,
            $table: $db.meals,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$VendorsTableOrderingComposer get vendorId {
    final $$VendorsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vendorId,
      referencedTable: $db.vendors,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VendorsTableOrderingComposer(
            $db: $db,
            $table: $db.vendors,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MealDaysTableAnnotationComposer
    extends Composer<_$AppDatabase, $MealDaysTable> {
  $$MealDaysTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get weekday =>
      $composableBuilder(column: $table.weekday, builder: (column) => column);

  GeneratedColumn<int> get minute =>
      $composableBuilder(column: $table.minute, builder: (column) => column);

  GeneratedColumn<bool> get isOff =>
      $composableBuilder(column: $table.isOff, builder: (column) => column);

  $$MealsTableAnnotationComposer get mealId {
    final $$MealsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.mealId,
      referencedTable: $db.meals,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MealsTableAnnotationComposer(
            $db: $db,
            $table: $db.meals,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$VendorsTableAnnotationComposer get vendorId {
    final $$VendorsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vendorId,
      referencedTable: $db.vendors,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VendorsTableAnnotationComposer(
            $db: $db,
            $table: $db.vendors,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MealDaysTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MealDaysTable,
          MealDayRow,
          $$MealDaysTableFilterComposer,
          $$MealDaysTableOrderingComposer,
          $$MealDaysTableAnnotationComposer,
          $$MealDaysTableCreateCompanionBuilder,
          $$MealDaysTableUpdateCompanionBuilder,
          (MealDayRow, $$MealDaysTableReferences),
          MealDayRow,
          PrefetchHooks Function({bool mealId, bool vendorId})
        > {
  $$MealDaysTableTableManager(_$AppDatabase db, $MealDaysTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MealDaysTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MealDaysTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MealDaysTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> mealId = const Value.absent(),
                Value<int> weekday = const Value.absent(),
                Value<String?> vendorId = const Value.absent(),
                Value<int?> minute = const Value.absent(),
                Value<bool> isOff = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MealDaysCompanion(
                mealId: mealId,
                weekday: weekday,
                vendorId: vendorId,
                minute: minute,
                isOff: isOff,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String mealId,
                required int weekday,
                Value<String?> vendorId = const Value.absent(),
                Value<int?> minute = const Value.absent(),
                required bool isOff,
                Value<int> rowid = const Value.absent(),
              }) => MealDaysCompanion.insert(
                mealId: mealId,
                weekday: weekday,
                vendorId: vendorId,
                minute: minute,
                isOff: isOff,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$MealDaysTable, MealDayRow>(table),
                  $$MealDaysTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({mealId = false, vendorId = false}) {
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
                    if (mealId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.mealId,
                        referencedTable: $$MealDaysTableReferences._mealIdTable(
                          db,
                        ),
                        referencedColumn: $$MealDaysTableReferences
                            ._mealIdTable(db)
                            .id,
                      ) as T;
                    }
                    if (vendorId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.vendorId,
                        referencedTable: $$MealDaysTableReferences
                            ._vendorIdTable(db),
                        referencedColumn: $$MealDaysTableReferences
                            ._vendorIdTable(db)
                            .id,
                      ) as T;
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

typedef $$MealDaysTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MealDaysTable,
      MealDayRow,
      $$MealDaysTableFilterComposer,
      $$MealDaysTableOrderingComposer,
      $$MealDaysTableAnnotationComposer,
      $$MealDaysTableCreateCompanionBuilder,
      $$MealDaysTableUpdateCompanionBuilder,
      (MealDayRow, $$MealDaysTableReferences),
      MealDayRow,
      PrefetchHooks Function({bool mealId, bool vendorId})
    >;
typedef $$MealMarksTableCreateCompanionBuilder = MealMarksCompanion Function({
  required String mealId,
  required DateTime date,
  required String status,
  Value<String?> vendorId,
  required int halfPlates,
  Value<int?> minute,
  Value<bool> isAutomatic,
  Value<int> rowid,
});
typedef $$MealMarksTableUpdateCompanionBuilder = MealMarksCompanion Function({
  Value<String> mealId,
  Value<DateTime> date,
  Value<String> status,
  Value<String?> vendorId,
  Value<int> halfPlates,
  Value<int?> minute,
  Value<bool> isAutomatic,
  Value<int> rowid,
});

final class $$MealMarksTableReferences
    extends BaseReferences<_$AppDatabase, $MealMarksTable, MealMarkRow> {
  $$MealMarksTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $MealsTable _mealIdTable(_$AppDatabase db) =>
      db.meals.createAlias('meal_marks__meal_id__meals__id');

  $$MealsTableProcessedTableManager get mealId {
    final $_column = $_itemColumn<String>('meal_id')!;

    final manager = $$MealsTableTableManager(
      $_db,
      $_db.meals,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_mealIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $VendorsTable _vendorIdTable(_$AppDatabase db) =>
      db.vendors.createAlias('meal_marks__vendor_id__vendors__id');

  $$VendorsTableProcessedTableManager? get vendorId {
    final $_column = $_itemColumn<String>('vendor_id');
    if ($_column == null) return null;
    final manager = $$VendorsTableTableManager(
      $_db,
      $_db.vendors,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_vendorIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$MealMarksTableFilterComposer
    extends Composer<_$AppDatabase, $MealMarksTable> {
  $$MealMarksTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnWithTypeConverterFilters<DateTime, DateTime, String> get date =>
      $composableBuilder(
        column: $table.date,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get halfPlates => $composableBuilder(
    column: $table.halfPlates,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get minute => $composableBuilder(
    column: $table.minute,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isAutomatic => $composableBuilder(
    column: $table.isAutomatic,
    builder: (column) => ColumnFilters(column),
  );

  $$MealsTableFilterComposer get mealId {
    final $$MealsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.mealId,
      referencedTable: $db.meals,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MealsTableFilterComposer(
            $db: $db,
            $table: $db.meals,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$VendorsTableFilterComposer get vendorId {
    final $$VendorsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vendorId,
      referencedTable: $db.vendors,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VendorsTableFilterComposer(
            $db: $db,
            $table: $db.vendors,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MealMarksTableOrderingComposer
    extends Composer<_$AppDatabase, $MealMarksTable> {
  $$MealMarksTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get halfPlates => $composableBuilder(
    column: $table.halfPlates,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get minute => $composableBuilder(
    column: $table.minute,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isAutomatic => $composableBuilder(
    column: $table.isAutomatic,
    builder: (column) => ColumnOrderings(column),
  );

  $$MealsTableOrderingComposer get mealId {
    final $$MealsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.mealId,
      referencedTable: $db.meals,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MealsTableOrderingComposer(
            $db: $db,
            $table: $db.meals,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$VendorsTableOrderingComposer get vendorId {
    final $$VendorsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vendorId,
      referencedTable: $db.vendors,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VendorsTableOrderingComposer(
            $db: $db,
            $table: $db.vendors,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MealMarksTableAnnotationComposer
    extends Composer<_$AppDatabase, $MealMarksTable> {
  $$MealMarksTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumnWithTypeConverter<DateTime, String> get date =>
      $composableBuilder(column: $table.date, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<int> get halfPlates => $composableBuilder(
    column: $table.halfPlates,
    builder: (column) => column,
  );

  GeneratedColumn<int> get minute =>
      $composableBuilder(column: $table.minute, builder: (column) => column);

  GeneratedColumn<bool> get isAutomatic => $composableBuilder(
    column: $table.isAutomatic,
    builder: (column) => column,
  );

  $$MealsTableAnnotationComposer get mealId {
    final $$MealsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.mealId,
      referencedTable: $db.meals,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MealsTableAnnotationComposer(
            $db: $db,
            $table: $db.meals,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$VendorsTableAnnotationComposer get vendorId {
    final $$VendorsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vendorId,
      referencedTable: $db.vendors,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VendorsTableAnnotationComposer(
            $db: $db,
            $table: $db.vendors,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MealMarksTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MealMarksTable,
          MealMarkRow,
          $$MealMarksTableFilterComposer,
          $$MealMarksTableOrderingComposer,
          $$MealMarksTableAnnotationComposer,
          $$MealMarksTableCreateCompanionBuilder,
          $$MealMarksTableUpdateCompanionBuilder,
          (MealMarkRow, $$MealMarksTableReferences),
          MealMarkRow,
          PrefetchHooks Function({bool mealId, bool vendorId})
        > {
  $$MealMarksTableTableManager(_$AppDatabase db, $MealMarksTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MealMarksTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MealMarksTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MealMarksTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> mealId = const Value.absent(),
                Value<DateTime> date = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String?> vendorId = const Value.absent(),
                Value<int> halfPlates = const Value.absent(),
                Value<int?> minute = const Value.absent(),
                Value<bool> isAutomatic = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MealMarksCompanion(
                mealId: mealId,
                date: date,
                status: status,
                vendorId: vendorId,
                halfPlates: halfPlates,
                minute: minute,
                isAutomatic: isAutomatic,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String mealId,
                required DateTime date,
                required String status,
                Value<String?> vendorId = const Value.absent(),
                required int halfPlates,
                Value<int?> minute = const Value.absent(),
                Value<bool> isAutomatic = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MealMarksCompanion.insert(
                mealId: mealId,
                date: date,
                status: status,
                vendorId: vendorId,
                halfPlates: halfPlates,
                minute: minute,
                isAutomatic: isAutomatic,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$MealMarksTable, MealMarkRow>(table),
                  $$MealMarksTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({mealId = false, vendorId = false}) {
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
                    if (mealId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.mealId,
                        referencedTable: $$MealMarksTableReferences
                            ._mealIdTable(db),
                        referencedColumn: $$MealMarksTableReferences
                            ._mealIdTable(db)
                            .id,
                      ) as T;
                    }
                    if (vendorId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.vendorId,
                        referencedTable: $$MealMarksTableReferences
                            ._vendorIdTable(db),
                        referencedColumn: $$MealMarksTableReferences
                            ._vendorIdTable(db)
                            .id,
                      ) as T;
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

typedef $$MealMarksTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MealMarksTable,
      MealMarkRow,
      $$MealMarksTableFilterComposer,
      $$MealMarksTableOrderingComposer,
      $$MealMarksTableAnnotationComposer,
      $$MealMarksTableCreateCompanionBuilder,
      $$MealMarksTableUpdateCompanionBuilder,
      (MealMarkRow, $$MealMarksTableReferences),
      MealMarkRow,
      PrefetchHooks Function({bool mealId, bool vendorId})
    >;
typedef $$MarkHistoryTableCreateCompanionBuilder =
    MarkHistoryCompanion Function({
      required String id,
      required String mealId,
      required DateTime date,
      required DateTime changedAt,
      required String status,
      Value<String?> vendorId,
      required int halfPlates,
      Value<int?> minute,
      Value<bool> isAutomatic,
      Value<String?> reason,
      Value<String?> note,
      Value<int> rowid,
    });
typedef $$MarkHistoryTableUpdateCompanionBuilder =
    MarkHistoryCompanion Function({
      Value<String> id,
      Value<String> mealId,
      Value<DateTime> date,
      Value<DateTime> changedAt,
      Value<String> status,
      Value<String?> vendorId,
      Value<int> halfPlates,
      Value<int?> minute,
      Value<bool> isAutomatic,
      Value<String?> reason,
      Value<String?> note,
      Value<int> rowid,
    });

final class $$MarkHistoryTableReferences
    extends BaseReferences<_$AppDatabase, $MarkHistoryTable, MarkHistoryRow> {
  $$MarkHistoryTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $MealsTable _mealIdTable(_$AppDatabase db) =>
      db.meals.createAlias('mark_history__meal_id__meals__id');

  $$MealsTableProcessedTableManager get mealId {
    final $_column = $_itemColumn<String>('meal_id')!;

    final manager = $$MealsTableTableManager(
      $_db,
      $_db.meals,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_mealIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $VendorsTable _vendorIdTable(_$AppDatabase db) =>
      db.vendors.createAlias('mark_history__vendor_id__vendors__id');

  $$VendorsTableProcessedTableManager? get vendorId {
    final $_column = $_itemColumn<String>('vendor_id');
    if ($_column == null) return null;
    final manager = $$VendorsTableTableManager(
      $_db,
      $_db.vendors,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_vendorIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$MarkHistoryTableFilterComposer
    extends Composer<_$AppDatabase, $MarkHistoryTable> {
  $$MarkHistoryTableFilterComposer({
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

  ColumnWithTypeConverterFilters<DateTime, DateTime, String> get date =>
      $composableBuilder(
        column: $table.date,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<DateTime> get changedAt => $composableBuilder(
    column: $table.changedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get halfPlates => $composableBuilder(
    column: $table.halfPlates,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get minute => $composableBuilder(
    column: $table.minute,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isAutomatic => $composableBuilder(
    column: $table.isAutomatic,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get reason => $composableBuilder(
    column: $table.reason,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  $$MealsTableFilterComposer get mealId {
    final $$MealsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.mealId,
      referencedTable: $db.meals,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MealsTableFilterComposer(
            $db: $db,
            $table: $db.meals,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$VendorsTableFilterComposer get vendorId {
    final $$VendorsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vendorId,
      referencedTable: $db.vendors,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VendorsTableFilterComposer(
            $db: $db,
            $table: $db.vendors,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MarkHistoryTableOrderingComposer
    extends Composer<_$AppDatabase, $MarkHistoryTable> {
  $$MarkHistoryTableOrderingComposer({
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

  ColumnOrderings<String> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get changedAt => $composableBuilder(
    column: $table.changedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get halfPlates => $composableBuilder(
    column: $table.halfPlates,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get minute => $composableBuilder(
    column: $table.minute,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isAutomatic => $composableBuilder(
    column: $table.isAutomatic,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get reason => $composableBuilder(
    column: $table.reason,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  $$MealsTableOrderingComposer get mealId {
    final $$MealsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.mealId,
      referencedTable: $db.meals,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MealsTableOrderingComposer(
            $db: $db,
            $table: $db.meals,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$VendorsTableOrderingComposer get vendorId {
    final $$VendorsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vendorId,
      referencedTable: $db.vendors,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VendorsTableOrderingComposer(
            $db: $db,
            $table: $db.vendors,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MarkHistoryTableAnnotationComposer
    extends Composer<_$AppDatabase, $MarkHistoryTable> {
  $$MarkHistoryTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumnWithTypeConverter<DateTime, String> get date =>
      $composableBuilder(column: $table.date, builder: (column) => column);

  GeneratedColumn<DateTime> get changedAt =>
      $composableBuilder(column: $table.changedAt, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<int> get halfPlates => $composableBuilder(
    column: $table.halfPlates,
    builder: (column) => column,
  );

  GeneratedColumn<int> get minute =>
      $composableBuilder(column: $table.minute, builder: (column) => column);

  GeneratedColumn<bool> get isAutomatic => $composableBuilder(
    column: $table.isAutomatic,
    builder: (column) => column,
  );

  GeneratedColumn<String> get reason =>
      $composableBuilder(column: $table.reason, builder: (column) => column);

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  $$MealsTableAnnotationComposer get mealId {
    final $$MealsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.mealId,
      referencedTable: $db.meals,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MealsTableAnnotationComposer(
            $db: $db,
            $table: $db.meals,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$VendorsTableAnnotationComposer get vendorId {
    final $$VendorsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vendorId,
      referencedTable: $db.vendors,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VendorsTableAnnotationComposer(
            $db: $db,
            $table: $db.vendors,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MarkHistoryTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MarkHistoryTable,
          MarkHistoryRow,
          $$MarkHistoryTableFilterComposer,
          $$MarkHistoryTableOrderingComposer,
          $$MarkHistoryTableAnnotationComposer,
          $$MarkHistoryTableCreateCompanionBuilder,
          $$MarkHistoryTableUpdateCompanionBuilder,
          (MarkHistoryRow, $$MarkHistoryTableReferences),
          MarkHistoryRow,
          PrefetchHooks Function({bool mealId, bool vendorId})
        > {
  $$MarkHistoryTableTableManager(_$AppDatabase db, $MarkHistoryTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MarkHistoryTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MarkHistoryTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MarkHistoryTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> mealId = const Value.absent(),
                Value<DateTime> date = const Value.absent(),
                Value<DateTime> changedAt = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String?> vendorId = const Value.absent(),
                Value<int> halfPlates = const Value.absent(),
                Value<int?> minute = const Value.absent(),
                Value<bool> isAutomatic = const Value.absent(),
                Value<String?> reason = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MarkHistoryCompanion(
                id: id,
                mealId: mealId,
                date: date,
                changedAt: changedAt,
                status: status,
                vendorId: vendorId,
                halfPlates: halfPlates,
                minute: minute,
                isAutomatic: isAutomatic,
                reason: reason,
                note: note,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String mealId,
                required DateTime date,
                required DateTime changedAt,
                required String status,
                Value<String?> vendorId = const Value.absent(),
                required int halfPlates,
                Value<int?> minute = const Value.absent(),
                Value<bool> isAutomatic = const Value.absent(),
                Value<String?> reason = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MarkHistoryCompanion.insert(
                id: id,
                mealId: mealId,
                date: date,
                changedAt: changedAt,
                status: status,
                vendorId: vendorId,
                halfPlates: halfPlates,
                minute: minute,
                isAutomatic: isAutomatic,
                reason: reason,
                note: note,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$MarkHistoryTable, MarkHistoryRow>(table),
                  $$MarkHistoryTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({mealId = false, vendorId = false}) {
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
                    if (mealId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.mealId,
                        referencedTable: $$MarkHistoryTableReferences
                            ._mealIdTable(db),
                        referencedColumn: $$MarkHistoryTableReferences
                            ._mealIdTable(db)
                            .id,
                      ) as T;
                    }
                    if (vendorId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.vendorId,
                        referencedTable: $$MarkHistoryTableReferences
                            ._vendorIdTable(db),
                        referencedColumn: $$MarkHistoryTableReferences
                            ._vendorIdTable(db)
                            .id,
                      ) as T;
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

typedef $$MarkHistoryTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MarkHistoryTable,
      MarkHistoryRow,
      $$MarkHistoryTableFilterComposer,
      $$MarkHistoryTableOrderingComposer,
      $$MarkHistoryTableAnnotationComposer,
      $$MarkHistoryTableCreateCompanionBuilder,
      $$MarkHistoryTableUpdateCompanionBuilder,
      (MarkHistoryRow, $$MarkHistoryTableReferences),
      MarkHistoryRow,
      PrefetchHooks Function({bool mealId, bool vendorId})
    >;
typedef $$HolidayRulesTableCreateCompanionBuilder =
    HolidayRulesCompanion Function({
      required String id,
      required String ownerId,
      Value<String?> mealId,
      Value<String?> vendorId,
      required String dates,
      Value<int?> minute,
      Value<int> rowid,
    });
typedef $$HolidayRulesTableUpdateCompanionBuilder =
    HolidayRulesCompanion Function({
      Value<String> id,
      Value<String> ownerId,
      Value<String?> mealId,
      Value<String?> vendorId,
      Value<String> dates,
      Value<int?> minute,
      Value<int> rowid,
    });

final class $$HolidayRulesTableReferences
    extends BaseReferences<_$AppDatabase, $HolidayRulesTable, HolidayRuleRow> {
  $$HolidayRulesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $MealsTable _mealIdTable(_$AppDatabase db) =>
      db.meals.createAlias('holiday_rules__meal_id__meals__id');

  $$MealsTableProcessedTableManager? get mealId {
    final $_column = $_itemColumn<String>('meal_id');
    if ($_column == null) return null;
    final manager = $$MealsTableTableManager(
      $_db,
      $_db.meals,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_mealIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $VendorsTable _vendorIdTable(_$AppDatabase db) =>
      db.vendors.createAlias('holiday_rules__vendor_id__vendors__id');

  $$VendorsTableProcessedTableManager? get vendorId {
    final $_column = $_itemColumn<String>('vendor_id');
    if ($_column == null) return null;
    final manager = $$VendorsTableTableManager(
      $_db,
      $_db.vendors,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_vendorIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$HolidayRulesTableFilterComposer
    extends Composer<_$AppDatabase, $HolidayRulesTable> {
  $$HolidayRulesTableFilterComposer({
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

  ColumnFilters<String> get ownerId => $composableBuilder(
    column: $table.ownerId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dates => $composableBuilder(
    column: $table.dates,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get minute => $composableBuilder(
    column: $table.minute,
    builder: (column) => ColumnFilters(column),
  );

  $$MealsTableFilterComposer get mealId {
    final $$MealsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.mealId,
      referencedTable: $db.meals,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MealsTableFilterComposer(
            $db: $db,
            $table: $db.meals,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$VendorsTableFilterComposer get vendorId {
    final $$VendorsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vendorId,
      referencedTable: $db.vendors,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VendorsTableFilterComposer(
            $db: $db,
            $table: $db.vendors,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$HolidayRulesTableOrderingComposer
    extends Composer<_$AppDatabase, $HolidayRulesTable> {
  $$HolidayRulesTableOrderingComposer({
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

  ColumnOrderings<String> get ownerId => $composableBuilder(
    column: $table.ownerId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dates => $composableBuilder(
    column: $table.dates,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get minute => $composableBuilder(
    column: $table.minute,
    builder: (column) => ColumnOrderings(column),
  );

  $$MealsTableOrderingComposer get mealId {
    final $$MealsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.mealId,
      referencedTable: $db.meals,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MealsTableOrderingComposer(
            $db: $db,
            $table: $db.meals,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$VendorsTableOrderingComposer get vendorId {
    final $$VendorsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vendorId,
      referencedTable: $db.vendors,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VendorsTableOrderingComposer(
            $db: $db,
            $table: $db.vendors,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$HolidayRulesTableAnnotationComposer
    extends Composer<_$AppDatabase, $HolidayRulesTable> {
  $$HolidayRulesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get ownerId =>
      $composableBuilder(column: $table.ownerId, builder: (column) => column);

  GeneratedColumn<String> get dates =>
      $composableBuilder(column: $table.dates, builder: (column) => column);

  GeneratedColumn<int> get minute =>
      $composableBuilder(column: $table.minute, builder: (column) => column);

  $$MealsTableAnnotationComposer get mealId {
    final $$MealsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.mealId,
      referencedTable: $db.meals,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MealsTableAnnotationComposer(
            $db: $db,
            $table: $db.meals,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$VendorsTableAnnotationComposer get vendorId {
    final $$VendorsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vendorId,
      referencedTable: $db.vendors,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VendorsTableAnnotationComposer(
            $db: $db,
            $table: $db.vendors,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$HolidayRulesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $HolidayRulesTable,
          HolidayRuleRow,
          $$HolidayRulesTableFilterComposer,
          $$HolidayRulesTableOrderingComposer,
          $$HolidayRulesTableAnnotationComposer,
          $$HolidayRulesTableCreateCompanionBuilder,
          $$HolidayRulesTableUpdateCompanionBuilder,
          (HolidayRuleRow, $$HolidayRulesTableReferences),
          HolidayRuleRow,
          PrefetchHooks Function({bool mealId, bool vendorId})
        > {
  $$HolidayRulesTableTableManager(_$AppDatabase db, $HolidayRulesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$HolidayRulesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$HolidayRulesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$HolidayRulesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> ownerId = const Value.absent(),
                Value<String?> mealId = const Value.absent(),
                Value<String?> vendorId = const Value.absent(),
                Value<String> dates = const Value.absent(),
                Value<int?> minute = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => HolidayRulesCompanion(
                id: id,
                ownerId: ownerId,
                mealId: mealId,
                vendorId: vendorId,
                dates: dates,
                minute: minute,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String ownerId,
                Value<String?> mealId = const Value.absent(),
                Value<String?> vendorId = const Value.absent(),
                required String dates,
                Value<int?> minute = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => HolidayRulesCompanion.insert(
                id: id,
                ownerId: ownerId,
                mealId: mealId,
                vendorId: vendorId,
                dates: dates,
                minute: minute,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$HolidayRulesTable, HolidayRuleRow>(table),
                  $$HolidayRulesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({mealId = false, vendorId = false}) {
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
                    if (mealId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.mealId,
                        referencedTable: $$HolidayRulesTableReferences
                            ._mealIdTable(db),
                        referencedColumn: $$HolidayRulesTableReferences
                            ._mealIdTable(db)
                            .id,
                      ) as T;
                    }
                    if (vendorId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.vendorId,
                        referencedTable: $$HolidayRulesTableReferences
                            ._vendorIdTable(db),
                        referencedColumn: $$HolidayRulesTableReferences
                            ._vendorIdTable(db)
                            .id,
                      ) as T;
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

typedef $$HolidayRulesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $HolidayRulesTable,
      HolidayRuleRow,
      $$HolidayRulesTableFilterComposer,
      $$HolidayRulesTableOrderingComposer,
      $$HolidayRulesTableAnnotationComposer,
      $$HolidayRulesTableCreateCompanionBuilder,
      $$HolidayRulesTableUpdateCompanionBuilder,
      (HolidayRuleRow, $$HolidayRulesTableReferences),
      HolidayRuleRow,
      PrefetchHooks Function({bool mealId, bool vendorId})
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$ProfilesTableTableManager get profiles =>
      $$ProfilesTableTableManager(_db, _db.profiles);
  $$VendorsTableTableManager get vendors =>
      $$VendorsTableTableManager(_db, _db.vendors);
  $$MealsTableTableManager get meals =>
      $$MealsTableTableManager(_db, _db.meals);
  $$MealDaysTableTableManager get mealDays =>
      $$MealDaysTableTableManager(_db, _db.mealDays);
  $$MealMarksTableTableManager get mealMarks =>
      $$MealMarksTableTableManager(_db, _db.mealMarks);
  $$MarkHistoryTableTableManager get markHistory =>
      $$MarkHistoryTableTableManager(_db, _db.markHistory);
  $$HolidayRulesTableTableManager get holidayRules =>
      $$HolidayRulesTableTableManager(_db, _db.holidayRules);
}
