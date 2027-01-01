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

class $ProfilePicturesTable extends ProfilePictures
    with TableInfo<$ProfilePicturesTable, ProfilePictureRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ProfilePicturesTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _bytesMeta = const VerificationMeta('bytes');
  @override
  late final GeneratedColumn<Uint8List> bytes = GeneratedColumn<Uint8List>(
    'bytes',
    aliasedName,
    true,
    type: DriftSqlType.blob,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isUnsentMeta = const VerificationMeta(
    'isUnsent',
  );
  @override
  late final GeneratedColumn<bool> isUnsent = GeneratedColumn<bool>(
    'is_unsent',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_unsent" IN (0, 1))',
    ),
  );
  static const VerificationMeta _versionMeta = const VerificationMeta(
    'version',
  );
  @override
  late final GeneratedColumn<String> version = GeneratedColumn<String>(
    'version',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [ownerId, bytes, isUnsent, version];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'profile_pictures';
  @override
  VerificationContext validateIntegrity(
    Insertable<ProfilePictureRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('owner_id')) {
      context.handle(
        _ownerIdMeta,
        ownerId.isAcceptableOrUnknown(data['owner_id']!, _ownerIdMeta),
      );
    } else if (isInserting) {
      context.missing(_ownerIdMeta);
    }
    if (data.containsKey('bytes')) {
      context.handle(
        _bytesMeta,
        bytes.isAcceptableOrUnknown(data['bytes']!, _bytesMeta),
      );
    }
    if (data.containsKey('is_unsent')) {
      context.handle(
        _isUnsentMeta,
        isUnsent.isAcceptableOrUnknown(data['is_unsent']!, _isUnsentMeta),
      );
    } else if (isInserting) {
      context.missing(_isUnsentMeta);
    }
    if (data.containsKey('version')) {
      context.handle(
        _versionMeta,
        version.isAcceptableOrUnknown(data['version']!, _versionMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {ownerId};
  @override
  ProfilePictureRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ProfilePictureRow(
      ownerId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}owner_id'],
      )!,
      bytes: attachedDatabase.typeMapping.read(
        DriftSqlType.blob,
        data['${effectivePrefix}bytes'],
      ),
      isUnsent: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_unsent'],
      )!,
      version: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}version'],
      ),
    );
  }

  @override
  $ProfilePicturesTable createAlias(String alias) {
    return $ProfilePicturesTable(attachedDatabase, alias);
  }
}

class ProfilePictureRow extends DataClass
    implements Insertable<ProfilePictureRow> {
  final String ownerId;

  /// Null once the user has removed it, until the account knows.
  final Uint8List? bytes;

  /// Whether the user changed it since the account last had it.
  final bool isUnsent;

  /// Which of the account's pictures it is. Null if it was never there.
  final String? version;
  const ProfilePictureRow({
    required this.ownerId,
    this.bytes,
    required this.isUnsent,
    this.version,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['owner_id'] = Variable<String>(ownerId);
    if (!nullToAbsent || bytes != null) {
      map['bytes'] = Variable<Uint8List>(bytes);
    }
    map['is_unsent'] = Variable<bool>(isUnsent);
    if (!nullToAbsent || version != null) {
      map['version'] = Variable<String>(version);
    }
    return map;
  }

  ProfilePicturesCompanion toCompanion(bool nullToAbsent) {
    return ProfilePicturesCompanion(
      ownerId: Value(ownerId),
      bytes: bytes == null && nullToAbsent
          ? const Value.absent()
          : Value(bytes),
      isUnsent: Value(isUnsent),
      version: version == null && nullToAbsent
          ? const Value.absent()
          : Value(version),
    );
  }

  factory ProfilePictureRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ProfilePictureRow(
      ownerId: serializer.fromJson<String>(json['ownerId']),
      bytes: serializer.fromJson<Uint8List?>(json['bytes']),
      isUnsent: serializer.fromJson<bool>(json['isUnsent']),
      version: serializer.fromJson<String?>(json['version']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'ownerId': serializer.toJson<String>(ownerId),
      'bytes': serializer.toJson<Uint8List?>(bytes),
      'isUnsent': serializer.toJson<bool>(isUnsent),
      'version': serializer.toJson<String?>(version),
    };
  }

  ProfilePictureRow copyWith({
    String? ownerId,
    Value<Uint8List?> bytes = const Value.absent(),
    bool? isUnsent,
    Value<String?> version = const Value.absent(),
  }) => ProfilePictureRow(
    ownerId: ownerId ?? this.ownerId,
    bytes: bytes.present ? bytes.value : this.bytes,
    isUnsent: isUnsent ?? this.isUnsent,
    version: version.present ? version.value : this.version,
  );
  ProfilePictureRow copyWithCompanion(ProfilePicturesCompanion data) {
    return ProfilePictureRow(
      ownerId: data.ownerId.present ? data.ownerId.value : this.ownerId,
      bytes: data.bytes.present ? data.bytes.value : this.bytes,
      isUnsent: data.isUnsent.present ? data.isUnsent.value : this.isUnsent,
      version: data.version.present ? data.version.value : this.version,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ProfilePictureRow(')
          ..write('ownerId: $ownerId, ')
          ..write('bytes: $bytes, ')
          ..write('isUnsent: $isUnsent, ')
          ..write('version: $version')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(ownerId, $driftBlobEquality.hash(bytes), isUnsent, version);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ProfilePictureRow &&
          other.ownerId == this.ownerId &&
          $driftBlobEquality.equals(other.bytes, this.bytes) &&
          other.isUnsent == this.isUnsent &&
          other.version == this.version);
}

class ProfilePicturesCompanion extends UpdateCompanion<ProfilePictureRow> {
  final Value<String> ownerId;
  final Value<Uint8List?> bytes;
  final Value<bool> isUnsent;
  final Value<String?> version;
  final Value<int> rowid;
  const ProfilePicturesCompanion({
    this.ownerId = const Value.absent(),
    this.bytes = const Value.absent(),
    this.isUnsent = const Value.absent(),
    this.version = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ProfilePicturesCompanion.insert({
    required String ownerId,
    this.bytes = const Value.absent(),
    required bool isUnsent,
    this.version = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : ownerId = Value(ownerId),
       isUnsent = Value(isUnsent);
  static Insertable<ProfilePictureRow> custom({
    Expression<String>? ownerId,
    Expression<Uint8List>? bytes,
    Expression<bool>? isUnsent,
    Expression<String>? version,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (ownerId != null) 'owner_id': ownerId,
      if (bytes != null) 'bytes': bytes,
      if (isUnsent != null) 'is_unsent': isUnsent,
      if (version != null) 'version': version,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ProfilePicturesCompanion copyWith({
    Value<String>? ownerId,
    Value<Uint8List?>? bytes,
    Value<bool>? isUnsent,
    Value<String?>? version,
    Value<int>? rowid,
  }) {
    return ProfilePicturesCompanion(
      ownerId: ownerId ?? this.ownerId,
      bytes: bytes ?? this.bytes,
      isUnsent: isUnsent ?? this.isUnsent,
      version: version ?? this.version,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (ownerId.present) {
      map['owner_id'] = Variable<String>(ownerId.value);
    }
    if (bytes.present) {
      map['bytes'] = Variable<Uint8List>(bytes.value);
    }
    if (isUnsent.present) {
      map['is_unsent'] = Variable<bool>(isUnsent.value);
    }
    if (version.present) {
      map['version'] = Variable<String>(version.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ProfilePicturesCompanion(')
          ..write('ownerId: $ownerId, ')
          ..write('bytes: $bytes, ')
          ..write('isUnsent: $isUnsent, ')
          ..write('version: $version, ')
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
  static const VerificationMeta _notifiesWhenMarkedMeta =
      const VerificationMeta('notifiesWhenMarked');
  @override
  late final GeneratedColumn<bool> notifiesWhenMarked = GeneratedColumn<bool>(
    'notifies_when_marked',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("notifies_when_marked" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _colorMeta = const VerificationMeta('color');
  @override
  late final GeneratedColumn<String> color = GeneratedColumn<String>(
    'color',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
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
    notifiesWhenMarked,
    color,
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
    if (data.containsKey('notifies_when_marked')) {
      context.handle(
        _notifiesWhenMarkedMeta,
        notifiesWhenMarked.isAcceptableOrUnknown(
          data['notifies_when_marked']!,
          _notifiesWhenMarkedMeta,
        ),
      );
    }
    if (data.containsKey('color')) {
      context.handle(
        _colorMeta,
        color.isAcceptableOrUnknown(data['color']!, _colorMeta),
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
      notifiesWhenMarked: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}notifies_when_marked'],
      )!,
      color: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}color'],
      ),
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

  /// Tells the user once it is marked automatically.
  final bool notifiesWhenMarked;

  /// Null if the app chooses it.
  final String? color;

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
    required this.notifiesWhenMarked,
    this.color,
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
    map['notifies_when_marked'] = Variable<bool>(notifiesWhenMarked);
    if (!nullToAbsent || color != null) {
      map['color'] = Variable<String>(color);
    }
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
      notifiesWhenMarked: Value(notifiesWhenMarked),
      color: color == null && nullToAbsent
          ? const Value.absent()
          : Value(color),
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
      notifiesWhenMarked: serializer.fromJson<bool>(json['notifiesWhenMarked']),
      color: serializer.fromJson<String?>(json['color']),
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
      'notifiesWhenMarked': serializer.toJson<bool>(notifiesWhenMarked),
      'color': serializer.toJson<String?>(color),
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
    bool? notifiesWhenMarked,
    Value<String?> color = const Value.absent(),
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
    notifiesWhenMarked: notifiesWhenMarked ?? this.notifiesWhenMarked,
    color: color.present ? color.value : this.color,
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
      notifiesWhenMarked: data.notifiesWhenMarked.present
          ? data.notifiesWhenMarked.value
          : this.notifiesWhenMarked,
      color: data.color.present ? data.color.value : this.color,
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
          ..write('notifiesWhenMarked: $notifiesWhenMarked, ')
          ..write('color: $color, ')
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
    notifiesWhenMarked,
    color,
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
          other.notifiesWhenMarked == this.notifiesWhenMarked &&
          other.color == this.color &&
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
  final Value<bool> notifiesWhenMarked;
  final Value<String?> color;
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
    this.notifiesWhenMarked = const Value.absent(),
    this.color = const Value.absent(),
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
    this.notifiesWhenMarked = const Value.absent(),
    this.color = const Value.absent(),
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
    Expression<bool>? notifiesWhenMarked,
    Expression<String>? color,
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
      if (notifiesWhenMarked != null)
        'notifies_when_marked': notifiesWhenMarked,
      if (color != null) 'color': color,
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
    Value<bool>? notifiesWhenMarked,
    Value<String?>? color,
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
      notifiesWhenMarked: notifiesWhenMarked ?? this.notifiesWhenMarked,
      color: color ?? this.color,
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
    if (notifiesWhenMarked.present) {
      map['notifies_when_marked'] = Variable<bool>(notifiesWhenMarked.value);
    }
    if (color.present) {
      map['color'] = Variable<String>(color.value);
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
          ..write('notifiesWhenMarked: $notifiesWhenMarked, ')
          ..write('color: $color, ')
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
  static const VerificationMeta _pricePaiseMeta = const VerificationMeta(
    'pricePaise',
  );
  @override
  late final GeneratedColumn<int> pricePaise = GeneratedColumn<int>(
    'price_paise',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isChargedMeta = const VerificationMeta(
    'isCharged',
  );
  @override
  late final GeneratedColumn<bool> isCharged = GeneratedColumn<bool>(
    'is_charged',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_charged" IN (0, 1))',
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
    pricePaise,
    isCharged,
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
    if (data.containsKey('price_paise')) {
      context.handle(
        _pricePaiseMeta,
        pricePaise.isAcceptableOrUnknown(data['price_paise']!, _pricePaiseMeta),
      );
    }
    if (data.containsKey('is_charged')) {
      context.handle(
        _isChargedMeta,
        isCharged.isAcceptableOrUnknown(data['is_charged']!, _isChargedMeta),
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
      pricePaise: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}price_paise'],
      ),
      isCharged: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_charged'],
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

  /// The price of a plate, if it was not the usual one.
  final int? pricePaise;

  /// Skipped, but still to be paid for.
  final bool isCharged;
  const MealMarkRow({
    required this.mealId,
    required this.date,
    required this.status,
    this.vendorId,
    required this.halfPlates,
    this.minute,
    required this.isAutomatic,
    this.pricePaise,
    required this.isCharged,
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
    if (!nullToAbsent || pricePaise != null) {
      map['price_paise'] = Variable<int>(pricePaise);
    }
    map['is_charged'] = Variable<bool>(isCharged);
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
      pricePaise: pricePaise == null && nullToAbsent
          ? const Value.absent()
          : Value(pricePaise),
      isCharged: Value(isCharged),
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
      pricePaise: serializer.fromJson<int?>(json['pricePaise']),
      isCharged: serializer.fromJson<bool>(json['isCharged']),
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
      'pricePaise': serializer.toJson<int?>(pricePaise),
      'isCharged': serializer.toJson<bool>(isCharged),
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
    Value<int?> pricePaise = const Value.absent(),
    bool? isCharged,
  }) => MealMarkRow(
    mealId: mealId ?? this.mealId,
    date: date ?? this.date,
    status: status ?? this.status,
    vendorId: vendorId.present ? vendorId.value : this.vendorId,
    halfPlates: halfPlates ?? this.halfPlates,
    minute: minute.present ? minute.value : this.minute,
    isAutomatic: isAutomatic ?? this.isAutomatic,
    pricePaise: pricePaise.present ? pricePaise.value : this.pricePaise,
    isCharged: isCharged ?? this.isCharged,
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
      pricePaise: data.pricePaise.present
          ? data.pricePaise.value
          : this.pricePaise,
      isCharged: data.isCharged.present ? data.isCharged.value : this.isCharged,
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
          ..write('isAutomatic: $isAutomatic, ')
          ..write('pricePaise: $pricePaise, ')
          ..write('isCharged: $isCharged')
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
    pricePaise,
    isCharged,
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
          other.isAutomatic == this.isAutomatic &&
          other.pricePaise == this.pricePaise &&
          other.isCharged == this.isCharged);
}

class MealMarksCompanion extends UpdateCompanion<MealMarkRow> {
  final Value<String> mealId;
  final Value<DateTime> date;
  final Value<String> status;
  final Value<String?> vendorId;
  final Value<int> halfPlates;
  final Value<int?> minute;
  final Value<bool> isAutomatic;
  final Value<int?> pricePaise;
  final Value<bool> isCharged;
  final Value<int> rowid;
  const MealMarksCompanion({
    this.mealId = const Value.absent(),
    this.date = const Value.absent(),
    this.status = const Value.absent(),
    this.vendorId = const Value.absent(),
    this.halfPlates = const Value.absent(),
    this.minute = const Value.absent(),
    this.isAutomatic = const Value.absent(),
    this.pricePaise = const Value.absent(),
    this.isCharged = const Value.absent(),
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
    this.pricePaise = const Value.absent(),
    this.isCharged = const Value.absent(),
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
    Expression<int>? pricePaise,
    Expression<bool>? isCharged,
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
      if (pricePaise != null) 'price_paise': pricePaise,
      if (isCharged != null) 'is_charged': isCharged,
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
    Value<int?>? pricePaise,
    Value<bool>? isCharged,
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
      pricePaise: pricePaise ?? this.pricePaise,
      isCharged: isCharged ?? this.isCharged,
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
    if (pricePaise.present) {
      map['price_paise'] = Variable<int>(pricePaise.value);
    }
    if (isCharged.present) {
      map['is_charged'] = Variable<bool>(isCharged.value);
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
          ..write('pricePaise: $pricePaise, ')
          ..write('isCharged: $isCharged, ')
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
  static const VerificationMeta _pricePaiseMeta = const VerificationMeta(
    'pricePaise',
  );
  @override
  late final GeneratedColumn<int> pricePaise = GeneratedColumn<int>(
    'price_paise',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isChargedMeta = const VerificationMeta(
    'isCharged',
  );
  @override
  late final GeneratedColumn<bool> isCharged = GeneratedColumn<bool>(
    'is_charged',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_charged" IN (0, 1))',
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
    pricePaise,
    isCharged,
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
    if (data.containsKey('price_paise')) {
      context.handle(
        _pricePaiseMeta,
        pricePaise.isAcceptableOrUnknown(data['price_paise']!, _pricePaiseMeta),
      );
    }
    if (data.containsKey('is_charged')) {
      context.handle(
        _isChargedMeta,
        isCharged.isAcceptableOrUnknown(data['is_charged']!, _isChargedMeta),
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
      pricePaise: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}price_paise'],
      ),
      isCharged: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_charged'],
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

  /// The price of a plate, if it was not the usual one.
  final int? pricePaise;

  /// Skipped, but still to be paid for.
  final bool isCharged;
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
    this.pricePaise,
    required this.isCharged,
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
    if (!nullToAbsent || pricePaise != null) {
      map['price_paise'] = Variable<int>(pricePaise);
    }
    map['is_charged'] = Variable<bool>(isCharged);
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
      pricePaise: pricePaise == null && nullToAbsent
          ? const Value.absent()
          : Value(pricePaise),
      isCharged: Value(isCharged),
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
      pricePaise: serializer.fromJson<int?>(json['pricePaise']),
      isCharged: serializer.fromJson<bool>(json['isCharged']),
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
      'pricePaise': serializer.toJson<int?>(pricePaise),
      'isCharged': serializer.toJson<bool>(isCharged),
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
    Value<int?> pricePaise = const Value.absent(),
    bool? isCharged,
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
    pricePaise: pricePaise.present ? pricePaise.value : this.pricePaise,
    isCharged: isCharged ?? this.isCharged,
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
      pricePaise: data.pricePaise.present
          ? data.pricePaise.value
          : this.pricePaise,
      isCharged: data.isCharged.present ? data.isCharged.value : this.isCharged,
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
          ..write('pricePaise: $pricePaise, ')
          ..write('isCharged: $isCharged, ')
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
    pricePaise,
    isCharged,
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
          other.pricePaise == this.pricePaise &&
          other.isCharged == this.isCharged &&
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
  final Value<int?> pricePaise;
  final Value<bool> isCharged;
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
    this.pricePaise = const Value.absent(),
    this.isCharged = const Value.absent(),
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
    this.pricePaise = const Value.absent(),
    this.isCharged = const Value.absent(),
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
    Expression<int>? pricePaise,
    Expression<bool>? isCharged,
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
      if (pricePaise != null) 'price_paise': pricePaise,
      if (isCharged != null) 'is_charged': isCharged,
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
    Value<int?>? pricePaise,
    Value<bool>? isCharged,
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
      pricePaise: pricePaise ?? this.pricePaise,
      isCharged: isCharged ?? this.isCharged,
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
    if (pricePaise.present) {
      map['price_paise'] = Variable<int>(pricePaise.value);
    }
    if (isCharged.present) {
      map['is_charged'] = Variable<bool>(isCharged.value);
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
          ..write('pricePaise: $pricePaise, ')
          ..write('isCharged: $isCharged, ')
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

class $VendorPricesTable extends VendorPrices
    with TableInfo<$VendorPricesTable, VendorPriceRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $VendorPricesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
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
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES vendors (id)',
    ),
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
  static const VerificationMeta _weekdayMeta = const VerificationMeta(
    'weekday',
  );
  @override
  late final GeneratedColumn<int> weekday = GeneratedColumn<int>(
    'weekday',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, String> startsOn =
      GeneratedColumn<String>(
        'starts_on',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<DateTime>($VendorPricesTable.$converterstartsOn);
  @override
  late final GeneratedColumnWithTypeConverter<DateTime?, String> endsOn =
      GeneratedColumn<String>(
        'ends_on',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      ).withConverter<DateTime?>($VendorPricesTable.$converterendsOnn);
  static const VerificationMeta _dishMeta = const VerificationMeta('dish');
  @override
  late final GeneratedColumn<String> dish = GeneratedColumn<String>(
    'dish',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _pricePaiseMeta = const VerificationMeta(
    'pricePaise',
  );
  @override
  late final GeneratedColumn<int> pricePaise = GeneratedColumn<int>(
    'price_paise',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    vendorId,
    mealId,
    weekday,
    startsOn,
    endsOn,
    dish,
    pricePaise,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'vendor_prices';
  @override
  VerificationContext validateIntegrity(
    Insertable<VendorPriceRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('vendor_id')) {
      context.handle(
        _vendorIdMeta,
        vendorId.isAcceptableOrUnknown(data['vendor_id']!, _vendorIdMeta),
      );
    } else if (isInserting) {
      context.missing(_vendorIdMeta);
    }
    if (data.containsKey('meal_id')) {
      context.handle(
        _mealIdMeta,
        mealId.isAcceptableOrUnknown(data['meal_id']!, _mealIdMeta),
      );
    }
    if (data.containsKey('weekday')) {
      context.handle(
        _weekdayMeta,
        weekday.isAcceptableOrUnknown(data['weekday']!, _weekdayMeta),
      );
    }
    if (data.containsKey('dish')) {
      context.handle(
        _dishMeta,
        dish.isAcceptableOrUnknown(data['dish']!, _dishMeta),
      );
    }
    if (data.containsKey('price_paise')) {
      context.handle(
        _pricePaiseMeta,
        pricePaise.isAcceptableOrUnknown(data['price_paise']!, _pricePaiseMeta),
      );
    } else if (isInserting) {
      context.missing(_pricePaiseMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  VendorPriceRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return VendorPriceRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      vendorId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}vendor_id'],
      )!,
      mealId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}meal_id'],
      ),
      weekday: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}weekday'],
      ),
      startsOn: $VendorPricesTable.$converterstartsOn.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}starts_on'],
        )!,
      ),
      endsOn: $VendorPricesTable.$converterendsOnn.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}ends_on'],
        ),
      ),
      dish: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}dish'],
      ),
      pricePaise: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}price_paise'],
      )!,
    );
  }

  @override
  $VendorPricesTable createAlias(String alias) {
    return $VendorPricesTable(attachedDatabase, alias);
  }

  static TypeConverter<DateTime, String> $converterstartsOn =
      const DateConverter();
  static TypeConverter<DateTime, String> $converterendsOn =
      const DateConverter();
  static TypeConverter<DateTime?, String?> $converterendsOnn =
      NullAwareTypeConverter.wrap($converterendsOn);
}

class VendorPriceRow extends DataClass implements Insertable<VendorPriceRow> {
  final String id;
  final String vendorId;

  /// Null for every meal without its own price.
  final String? mealId;

  /// From 1 for Monday. Null for every day without its own price.
  final int? weekday;
  final DateTime startsOn;

  /// The last day it applies, if any.
  final DateTime? endsOn;

  /// What is served.
  final String? dish;
  final int pricePaise;
  const VendorPriceRow({
    required this.id,
    required this.vendorId,
    this.mealId,
    this.weekday,
    required this.startsOn,
    this.endsOn,
    this.dish,
    required this.pricePaise,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['vendor_id'] = Variable<String>(vendorId);
    if (!nullToAbsent || mealId != null) {
      map['meal_id'] = Variable<String>(mealId);
    }
    if (!nullToAbsent || weekday != null) {
      map['weekday'] = Variable<int>(weekday);
    }
    {
      map['starts_on'] = Variable<String>(
        $VendorPricesTable.$converterstartsOn.toSql(startsOn),
      );
    }
    if (!nullToAbsent || endsOn != null) {
      map['ends_on'] = Variable<String>(
        $VendorPricesTable.$converterendsOnn.toSql(endsOn),
      );
    }
    if (!nullToAbsent || dish != null) {
      map['dish'] = Variable<String>(dish);
    }
    map['price_paise'] = Variable<int>(pricePaise);
    return map;
  }

  VendorPricesCompanion toCompanion(bool nullToAbsent) {
    return VendorPricesCompanion(
      id: Value(id),
      vendorId: Value(vendorId),
      mealId: mealId == null && nullToAbsent
          ? const Value.absent()
          : Value(mealId),
      weekday: weekday == null && nullToAbsent
          ? const Value.absent()
          : Value(weekday),
      startsOn: Value(startsOn),
      endsOn: endsOn == null && nullToAbsent
          ? const Value.absent()
          : Value(endsOn),
      dish: dish == null && nullToAbsent ? const Value.absent() : Value(dish),
      pricePaise: Value(pricePaise),
    );
  }

  factory VendorPriceRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return VendorPriceRow(
      id: serializer.fromJson<String>(json['id']),
      vendorId: serializer.fromJson<String>(json['vendorId']),
      mealId: serializer.fromJson<String?>(json['mealId']),
      weekday: serializer.fromJson<int?>(json['weekday']),
      startsOn: serializer.fromJson<DateTime>(json['startsOn']),
      endsOn: serializer.fromJson<DateTime?>(json['endsOn']),
      dish: serializer.fromJson<String?>(json['dish']),
      pricePaise: serializer.fromJson<int>(json['pricePaise']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'vendorId': serializer.toJson<String>(vendorId),
      'mealId': serializer.toJson<String?>(mealId),
      'weekday': serializer.toJson<int?>(weekday),
      'startsOn': serializer.toJson<DateTime>(startsOn),
      'endsOn': serializer.toJson<DateTime?>(endsOn),
      'dish': serializer.toJson<String?>(dish),
      'pricePaise': serializer.toJson<int>(pricePaise),
    };
  }

  VendorPriceRow copyWith({
    String? id,
    String? vendorId,
    Value<String?> mealId = const Value.absent(),
    Value<int?> weekday = const Value.absent(),
    DateTime? startsOn,
    Value<DateTime?> endsOn = const Value.absent(),
    Value<String?> dish = const Value.absent(),
    int? pricePaise,
  }) => VendorPriceRow(
    id: id ?? this.id,
    vendorId: vendorId ?? this.vendorId,
    mealId: mealId.present ? mealId.value : this.mealId,
    weekday: weekday.present ? weekday.value : this.weekday,
    startsOn: startsOn ?? this.startsOn,
    endsOn: endsOn.present ? endsOn.value : this.endsOn,
    dish: dish.present ? dish.value : this.dish,
    pricePaise: pricePaise ?? this.pricePaise,
  );
  VendorPriceRow copyWithCompanion(VendorPricesCompanion data) {
    return VendorPriceRow(
      id: data.id.present ? data.id.value : this.id,
      vendorId: data.vendorId.present ? data.vendorId.value : this.vendorId,
      mealId: data.mealId.present ? data.mealId.value : this.mealId,
      weekday: data.weekday.present ? data.weekday.value : this.weekday,
      startsOn: data.startsOn.present ? data.startsOn.value : this.startsOn,
      endsOn: data.endsOn.present ? data.endsOn.value : this.endsOn,
      dish: data.dish.present ? data.dish.value : this.dish,
      pricePaise: data.pricePaise.present
          ? data.pricePaise.value
          : this.pricePaise,
    );
  }

  @override
  String toString() {
    return (StringBuffer('VendorPriceRow(')
          ..write('id: $id, ')
          ..write('vendorId: $vendorId, ')
          ..write('mealId: $mealId, ')
          ..write('weekday: $weekday, ')
          ..write('startsOn: $startsOn, ')
          ..write('endsOn: $endsOn, ')
          ..write('dish: $dish, ')
          ..write('pricePaise: $pricePaise')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    vendorId,
    mealId,
    weekday,
    startsOn,
    endsOn,
    dish,
    pricePaise,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is VendorPriceRow &&
          other.id == this.id &&
          other.vendorId == this.vendorId &&
          other.mealId == this.mealId &&
          other.weekday == this.weekday &&
          other.startsOn == this.startsOn &&
          other.endsOn == this.endsOn &&
          other.dish == this.dish &&
          other.pricePaise == this.pricePaise);
}

class VendorPricesCompanion extends UpdateCompanion<VendorPriceRow> {
  final Value<String> id;
  final Value<String> vendorId;
  final Value<String?> mealId;
  final Value<int?> weekday;
  final Value<DateTime> startsOn;
  final Value<DateTime?> endsOn;
  final Value<String?> dish;
  final Value<int> pricePaise;
  final Value<int> rowid;
  const VendorPricesCompanion({
    this.id = const Value.absent(),
    this.vendorId = const Value.absent(),
    this.mealId = const Value.absent(),
    this.weekday = const Value.absent(),
    this.startsOn = const Value.absent(),
    this.endsOn = const Value.absent(),
    this.dish = const Value.absent(),
    this.pricePaise = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  VendorPricesCompanion.insert({
    required String id,
    required String vendorId,
    this.mealId = const Value.absent(),
    this.weekday = const Value.absent(),
    required DateTime startsOn,
    this.endsOn = const Value.absent(),
    this.dish = const Value.absent(),
    required int pricePaise,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       vendorId = Value(vendorId),
       startsOn = Value(startsOn),
       pricePaise = Value(pricePaise);
  static Insertable<VendorPriceRow> custom({
    Expression<String>? id,
    Expression<String>? vendorId,
    Expression<String>? mealId,
    Expression<int>? weekday,
    Expression<String>? startsOn,
    Expression<String>? endsOn,
    Expression<String>? dish,
    Expression<int>? pricePaise,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (vendorId != null) 'vendor_id': vendorId,
      if (mealId != null) 'meal_id': mealId,
      if (weekday != null) 'weekday': weekday,
      if (startsOn != null) 'starts_on': startsOn,
      if (endsOn != null) 'ends_on': endsOn,
      if (dish != null) 'dish': dish,
      if (pricePaise != null) 'price_paise': pricePaise,
      if (rowid != null) 'rowid': rowid,
    });
  }

  VendorPricesCompanion copyWith({
    Value<String>? id,
    Value<String>? vendorId,
    Value<String?>? mealId,
    Value<int?>? weekday,
    Value<DateTime>? startsOn,
    Value<DateTime?>? endsOn,
    Value<String?>? dish,
    Value<int>? pricePaise,
    Value<int>? rowid,
  }) {
    return VendorPricesCompanion(
      id: id ?? this.id,
      vendorId: vendorId ?? this.vendorId,
      mealId: mealId ?? this.mealId,
      weekday: weekday ?? this.weekday,
      startsOn: startsOn ?? this.startsOn,
      endsOn: endsOn ?? this.endsOn,
      dish: dish ?? this.dish,
      pricePaise: pricePaise ?? this.pricePaise,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (vendorId.present) {
      map['vendor_id'] = Variable<String>(vendorId.value);
    }
    if (mealId.present) {
      map['meal_id'] = Variable<String>(mealId.value);
    }
    if (weekday.present) {
      map['weekday'] = Variable<int>(weekday.value);
    }
    if (startsOn.present) {
      map['starts_on'] = Variable<String>(
        $VendorPricesTable.$converterstartsOn.toSql(startsOn.value),
      );
    }
    if (endsOn.present) {
      map['ends_on'] = Variable<String>(
        $VendorPricesTable.$converterendsOnn.toSql(endsOn.value),
      );
    }
    if (dish.present) {
      map['dish'] = Variable<String>(dish.value);
    }
    if (pricePaise.present) {
      map['price_paise'] = Variable<int>(pricePaise.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('VendorPricesCompanion(')
          ..write('id: $id, ')
          ..write('vendorId: $vendorId, ')
          ..write('mealId: $mealId, ')
          ..write('weekday: $weekday, ')
          ..write('startsOn: $startsOn, ')
          ..write('endsOn: $endsOn, ')
          ..write('dish: $dish, ')
          ..write('pricePaise: $pricePaise, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PaymentTermsTableTable extends PaymentTermsTable
    with TableInfo<$PaymentTermsTableTable, PaymentTermsRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PaymentTermsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _vendorIdMeta = const VerificationMeta(
    'vendorId',
  );
  @override
  late final GeneratedColumn<String> vendorId = GeneratedColumn<String>(
    'vendor_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES vendors (id)',
    ),
  );
  static const VerificationMeta _chargingMeta = const VerificationMeta(
    'charging',
  );
  @override
  late final GeneratedColumn<String> charging = GeneratedColumn<String>(
    'charging',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fixedPaiseMeta = const VerificationMeta(
    'fixedPaise',
  );
  @override
  late final GeneratedColumn<int> fixedPaise = GeneratedColumn<int>(
    'fixed_paise',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _paysInAdvanceMeta = const VerificationMeta(
    'paysInAdvance',
  );
  @override
  late final GeneratedColumn<bool> paysInAdvance = GeneratedColumn<bool>(
    'pays_in_advance',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("pays_in_advance" IN (0, 1))',
    ),
  );
  static const VerificationMeta _cycleMeta = const VerificationMeta('cycle');
  @override
  late final GeneratedColumn<String> cycle = GeneratedColumn<String>(
    'cycle',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, String> billFrom =
      GeneratedColumn<String>(
        'bill_from',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<DateTime>($PaymentTermsTableTable.$converterbillFrom);
  static const VerificationMeta _cycleDaysMeta = const VerificationMeta(
    'cycleDays',
  );
  @override
  late final GeneratedColumn<int> cycleDays = GeneratedColumn<int>(
    'cycle_days',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, String> countFrom =
      GeneratedColumn<String>(
        'count_from',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<DateTime>($PaymentTermsTableTable.$convertercountFrom);
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, String> fixedFrom =
      GeneratedColumn<String>(
        'fixed_from',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<DateTime>($PaymentTermsTableTable.$converterfixedFrom);
  @override
  List<GeneratedColumn> get $columns => [
    vendorId,
    charging,
    fixedPaise,
    paysInAdvance,
    cycle,
    billFrom,
    cycleDays,
    countFrom,
    fixedFrom,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'payment_terms';
  @override
  VerificationContext validateIntegrity(
    Insertable<PaymentTermsRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('vendor_id')) {
      context.handle(
        _vendorIdMeta,
        vendorId.isAcceptableOrUnknown(data['vendor_id']!, _vendorIdMeta),
      );
    } else if (isInserting) {
      context.missing(_vendorIdMeta);
    }
    if (data.containsKey('charging')) {
      context.handle(
        _chargingMeta,
        charging.isAcceptableOrUnknown(data['charging']!, _chargingMeta),
      );
    } else if (isInserting) {
      context.missing(_chargingMeta);
    }
    if (data.containsKey('fixed_paise')) {
      context.handle(
        _fixedPaiseMeta,
        fixedPaise.isAcceptableOrUnknown(data['fixed_paise']!, _fixedPaiseMeta),
      );
    }
    if (data.containsKey('pays_in_advance')) {
      context.handle(
        _paysInAdvanceMeta,
        paysInAdvance.isAcceptableOrUnknown(
          data['pays_in_advance']!,
          _paysInAdvanceMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_paysInAdvanceMeta);
    }
    if (data.containsKey('cycle')) {
      context.handle(
        _cycleMeta,
        cycle.isAcceptableOrUnknown(data['cycle']!, _cycleMeta),
      );
    } else if (isInserting) {
      context.missing(_cycleMeta);
    }
    if (data.containsKey('cycle_days')) {
      context.handle(
        _cycleDaysMeta,
        cycleDays.isAcceptableOrUnknown(data['cycle_days']!, _cycleDaysMeta),
      );
    } else if (isInserting) {
      context.missing(_cycleDaysMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {vendorId};
  @override
  PaymentTermsRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PaymentTermsRow(
      vendorId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}vendor_id'],
      )!,
      charging: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}charging'],
      )!,
      fixedPaise: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}fixed_paise'],
      ),
      paysInAdvance: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}pays_in_advance'],
      )!,
      cycle: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}cycle'],
      )!,
      billFrom: $PaymentTermsTableTable.$converterbillFrom.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}bill_from'],
        )!,
      ),
      cycleDays: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}cycle_days'],
      )!,
      countFrom: $PaymentTermsTableTable.$convertercountFrom.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}count_from'],
        )!,
      ),
      fixedFrom: $PaymentTermsTableTable.$converterfixedFrom.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}fixed_from'],
        )!,
      ),
    );
  }

  @override
  $PaymentTermsTableTable createAlias(String alias) {
    return $PaymentTermsTableTable(attachedDatabase, alias);
  }

  static TypeConverter<DateTime, String> $converterbillFrom =
      const DateConverter();
  static TypeConverter<DateTime, String> $convertercountFrom =
      const DateConverter();
  static TypeConverter<DateTime, String> $converterfixedFrom =
      const DateConverter();
}

class PaymentTermsRow extends DataClass implements Insertable<PaymentTermsRow> {
  final String vendorId;
  final String charging;

  /// The amount of each bill, if it is fixed.
  final int? fixedPaise;
  final bool paysInAdvance;
  final String cycle;

  /// Any day on which a bill starts.
  final DateTime billFrom;
  final int cycleDays;

  /// Meals before it do not count.
  final DateTime countFrom;

  /// Bills that start before it have their fixed amount already.
  final DateTime fixedFrom;
  const PaymentTermsRow({
    required this.vendorId,
    required this.charging,
    this.fixedPaise,
    required this.paysInAdvance,
    required this.cycle,
    required this.billFrom,
    required this.cycleDays,
    required this.countFrom,
    required this.fixedFrom,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['vendor_id'] = Variable<String>(vendorId);
    map['charging'] = Variable<String>(charging);
    if (!nullToAbsent || fixedPaise != null) {
      map['fixed_paise'] = Variable<int>(fixedPaise);
    }
    map['pays_in_advance'] = Variable<bool>(paysInAdvance);
    map['cycle'] = Variable<String>(cycle);
    {
      map['bill_from'] = Variable<String>(
        $PaymentTermsTableTable.$converterbillFrom.toSql(billFrom),
      );
    }
    map['cycle_days'] = Variable<int>(cycleDays);
    {
      map['count_from'] = Variable<String>(
        $PaymentTermsTableTable.$convertercountFrom.toSql(countFrom),
      );
    }
    {
      map['fixed_from'] = Variable<String>(
        $PaymentTermsTableTable.$converterfixedFrom.toSql(fixedFrom),
      );
    }
    return map;
  }

  PaymentTermsTableCompanion toCompanion(bool nullToAbsent) {
    return PaymentTermsTableCompanion(
      vendorId: Value(vendorId),
      charging: Value(charging),
      fixedPaise: fixedPaise == null && nullToAbsent
          ? const Value.absent()
          : Value(fixedPaise),
      paysInAdvance: Value(paysInAdvance),
      cycle: Value(cycle),
      billFrom: Value(billFrom),
      cycleDays: Value(cycleDays),
      countFrom: Value(countFrom),
      fixedFrom: Value(fixedFrom),
    );
  }

  factory PaymentTermsRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PaymentTermsRow(
      vendorId: serializer.fromJson<String>(json['vendorId']),
      charging: serializer.fromJson<String>(json['charging']),
      fixedPaise: serializer.fromJson<int?>(json['fixedPaise']),
      paysInAdvance: serializer.fromJson<bool>(json['paysInAdvance']),
      cycle: serializer.fromJson<String>(json['cycle']),
      billFrom: serializer.fromJson<DateTime>(json['billFrom']),
      cycleDays: serializer.fromJson<int>(json['cycleDays']),
      countFrom: serializer.fromJson<DateTime>(json['countFrom']),
      fixedFrom: serializer.fromJson<DateTime>(json['fixedFrom']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'vendorId': serializer.toJson<String>(vendorId),
      'charging': serializer.toJson<String>(charging),
      'fixedPaise': serializer.toJson<int?>(fixedPaise),
      'paysInAdvance': serializer.toJson<bool>(paysInAdvance),
      'cycle': serializer.toJson<String>(cycle),
      'billFrom': serializer.toJson<DateTime>(billFrom),
      'cycleDays': serializer.toJson<int>(cycleDays),
      'countFrom': serializer.toJson<DateTime>(countFrom),
      'fixedFrom': serializer.toJson<DateTime>(fixedFrom),
    };
  }

  PaymentTermsRow copyWith({
    String? vendorId,
    String? charging,
    Value<int?> fixedPaise = const Value.absent(),
    bool? paysInAdvance,
    String? cycle,
    DateTime? billFrom,
    int? cycleDays,
    DateTime? countFrom,
    DateTime? fixedFrom,
  }) => PaymentTermsRow(
    vendorId: vendorId ?? this.vendorId,
    charging: charging ?? this.charging,
    fixedPaise: fixedPaise.present ? fixedPaise.value : this.fixedPaise,
    paysInAdvance: paysInAdvance ?? this.paysInAdvance,
    cycle: cycle ?? this.cycle,
    billFrom: billFrom ?? this.billFrom,
    cycleDays: cycleDays ?? this.cycleDays,
    countFrom: countFrom ?? this.countFrom,
    fixedFrom: fixedFrom ?? this.fixedFrom,
  );
  PaymentTermsRow copyWithCompanion(PaymentTermsTableCompanion data) {
    return PaymentTermsRow(
      vendorId: data.vendorId.present ? data.vendorId.value : this.vendorId,
      charging: data.charging.present ? data.charging.value : this.charging,
      fixedPaise: data.fixedPaise.present
          ? data.fixedPaise.value
          : this.fixedPaise,
      paysInAdvance: data.paysInAdvance.present
          ? data.paysInAdvance.value
          : this.paysInAdvance,
      cycle: data.cycle.present ? data.cycle.value : this.cycle,
      billFrom: data.billFrom.present ? data.billFrom.value : this.billFrom,
      cycleDays: data.cycleDays.present ? data.cycleDays.value : this.cycleDays,
      countFrom: data.countFrom.present ? data.countFrom.value : this.countFrom,
      fixedFrom: data.fixedFrom.present ? data.fixedFrom.value : this.fixedFrom,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PaymentTermsRow(')
          ..write('vendorId: $vendorId, ')
          ..write('charging: $charging, ')
          ..write('fixedPaise: $fixedPaise, ')
          ..write('paysInAdvance: $paysInAdvance, ')
          ..write('cycle: $cycle, ')
          ..write('billFrom: $billFrom, ')
          ..write('cycleDays: $cycleDays, ')
          ..write('countFrom: $countFrom, ')
          ..write('fixedFrom: $fixedFrom')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    vendorId,
    charging,
    fixedPaise,
    paysInAdvance,
    cycle,
    billFrom,
    cycleDays,
    countFrom,
    fixedFrom,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PaymentTermsRow &&
          other.vendorId == this.vendorId &&
          other.charging == this.charging &&
          other.fixedPaise == this.fixedPaise &&
          other.paysInAdvance == this.paysInAdvance &&
          other.cycle == this.cycle &&
          other.billFrom == this.billFrom &&
          other.cycleDays == this.cycleDays &&
          other.countFrom == this.countFrom &&
          other.fixedFrom == this.fixedFrom);
}

class PaymentTermsTableCompanion extends UpdateCompanion<PaymentTermsRow> {
  final Value<String> vendorId;
  final Value<String> charging;
  final Value<int?> fixedPaise;
  final Value<bool> paysInAdvance;
  final Value<String> cycle;
  final Value<DateTime> billFrom;
  final Value<int> cycleDays;
  final Value<DateTime> countFrom;
  final Value<DateTime> fixedFrom;
  final Value<int> rowid;
  const PaymentTermsTableCompanion({
    this.vendorId = const Value.absent(),
    this.charging = const Value.absent(),
    this.fixedPaise = const Value.absent(),
    this.paysInAdvance = const Value.absent(),
    this.cycle = const Value.absent(),
    this.billFrom = const Value.absent(),
    this.cycleDays = const Value.absent(),
    this.countFrom = const Value.absent(),
    this.fixedFrom = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PaymentTermsTableCompanion.insert({
    required String vendorId,
    required String charging,
    this.fixedPaise = const Value.absent(),
    required bool paysInAdvance,
    required String cycle,
    required DateTime billFrom,
    required int cycleDays,
    required DateTime countFrom,
    required DateTime fixedFrom,
    this.rowid = const Value.absent(),
  }) : vendorId = Value(vendorId),
       charging = Value(charging),
       paysInAdvance = Value(paysInAdvance),
       cycle = Value(cycle),
       billFrom = Value(billFrom),
       cycleDays = Value(cycleDays),
       countFrom = Value(countFrom),
       fixedFrom = Value(fixedFrom);
  static Insertable<PaymentTermsRow> custom({
    Expression<String>? vendorId,
    Expression<String>? charging,
    Expression<int>? fixedPaise,
    Expression<bool>? paysInAdvance,
    Expression<String>? cycle,
    Expression<String>? billFrom,
    Expression<int>? cycleDays,
    Expression<String>? countFrom,
    Expression<String>? fixedFrom,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (vendorId != null) 'vendor_id': vendorId,
      if (charging != null) 'charging': charging,
      if (fixedPaise != null) 'fixed_paise': fixedPaise,
      if (paysInAdvance != null) 'pays_in_advance': paysInAdvance,
      if (cycle != null) 'cycle': cycle,
      if (billFrom != null) 'bill_from': billFrom,
      if (cycleDays != null) 'cycle_days': cycleDays,
      if (countFrom != null) 'count_from': countFrom,
      if (fixedFrom != null) 'fixed_from': fixedFrom,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PaymentTermsTableCompanion copyWith({
    Value<String>? vendorId,
    Value<String>? charging,
    Value<int?>? fixedPaise,
    Value<bool>? paysInAdvance,
    Value<String>? cycle,
    Value<DateTime>? billFrom,
    Value<int>? cycleDays,
    Value<DateTime>? countFrom,
    Value<DateTime>? fixedFrom,
    Value<int>? rowid,
  }) {
    return PaymentTermsTableCompanion(
      vendorId: vendorId ?? this.vendorId,
      charging: charging ?? this.charging,
      fixedPaise: fixedPaise ?? this.fixedPaise,
      paysInAdvance: paysInAdvance ?? this.paysInAdvance,
      cycle: cycle ?? this.cycle,
      billFrom: billFrom ?? this.billFrom,
      cycleDays: cycleDays ?? this.cycleDays,
      countFrom: countFrom ?? this.countFrom,
      fixedFrom: fixedFrom ?? this.fixedFrom,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (vendorId.present) {
      map['vendor_id'] = Variable<String>(vendorId.value);
    }
    if (charging.present) {
      map['charging'] = Variable<String>(charging.value);
    }
    if (fixedPaise.present) {
      map['fixed_paise'] = Variable<int>(fixedPaise.value);
    }
    if (paysInAdvance.present) {
      map['pays_in_advance'] = Variable<bool>(paysInAdvance.value);
    }
    if (cycle.present) {
      map['cycle'] = Variable<String>(cycle.value);
    }
    if (billFrom.present) {
      map['bill_from'] = Variable<String>(
        $PaymentTermsTableTable.$converterbillFrom.toSql(billFrom.value),
      );
    }
    if (cycleDays.present) {
      map['cycle_days'] = Variable<int>(cycleDays.value);
    }
    if (countFrom.present) {
      map['count_from'] = Variable<String>(
        $PaymentTermsTableTable.$convertercountFrom.toSql(countFrom.value),
      );
    }
    if (fixedFrom.present) {
      map['fixed_from'] = Variable<String>(
        $PaymentTermsTableTable.$converterfixedFrom.toSql(fixedFrom.value),
      );
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PaymentTermsTableCompanion(')
          ..write('vendorId: $vendorId, ')
          ..write('charging: $charging, ')
          ..write('fixedPaise: $fixedPaise, ')
          ..write('paysInAdvance: $paysInAdvance, ')
          ..write('cycle: $cycle, ')
          ..write('billFrom: $billFrom, ')
          ..write('cycleDays: $cycleDays, ')
          ..write('countFrom: $countFrom, ')
          ..write('fixedFrom: $fixedFrom, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PastBillPlansTable extends PastBillPlans
    with TableInfo<$PastBillPlansTable, PastBillPlanRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PastBillPlansTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _vendorIdMeta = const VerificationMeta(
    'vendorId',
  );
  @override
  late final GeneratedColumn<String> vendorId = GeneratedColumn<String>(
    'vendor_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES vendors (id)',
    ),
  );
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, String> until =
      GeneratedColumn<String>(
        'until',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<DateTime>($PastBillPlansTable.$converteruntil);
  static const VerificationMeta _cycleMeta = const VerificationMeta('cycle');
  @override
  late final GeneratedColumn<String> cycle = GeneratedColumn<String>(
    'cycle',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, String> billFrom =
      GeneratedColumn<String>(
        'bill_from',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<DateTime>($PastBillPlansTable.$converterbillFrom);
  static const VerificationMeta _cycleDaysMeta = const VerificationMeta(
    'cycleDays',
  );
  @override
  late final GeneratedColumn<int> cycleDays = GeneratedColumn<int>(
    'cycle_days',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    vendorId,
    until,
    cycle,
    billFrom,
    cycleDays,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'past_bill_plans';
  @override
  VerificationContext validateIntegrity(
    Insertable<PastBillPlanRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('vendor_id')) {
      context.handle(
        _vendorIdMeta,
        vendorId.isAcceptableOrUnknown(data['vendor_id']!, _vendorIdMeta),
      );
    } else if (isInserting) {
      context.missing(_vendorIdMeta);
    }
    if (data.containsKey('cycle')) {
      context.handle(
        _cycleMeta,
        cycle.isAcceptableOrUnknown(data['cycle']!, _cycleMeta),
      );
    } else if (isInserting) {
      context.missing(_cycleMeta);
    }
    if (data.containsKey('cycle_days')) {
      context.handle(
        _cycleDaysMeta,
        cycleDays.isAcceptableOrUnknown(data['cycle_days']!, _cycleDaysMeta),
      );
    } else if (isInserting) {
      context.missing(_cycleDaysMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {vendorId, until};
  @override
  PastBillPlanRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PastBillPlanRow(
      vendorId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}vendor_id'],
      )!,
      until: $PastBillPlansTable.$converteruntil.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}until'],
        )!,
      ),
      cycle: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}cycle'],
      )!,
      billFrom: $PastBillPlansTable.$converterbillFrom.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}bill_from'],
        )!,
      ),
      cycleDays: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}cycle_days'],
      )!,
    );
  }

  @override
  $PastBillPlansTable createAlias(String alias) {
    return $PastBillPlansTable(attachedDatabase, alias);
  }

  static TypeConverter<DateTime, String> $converteruntil =
      const DateConverter();
  static TypeConverter<DateTime, String> $converterbillFrom =
      const DateConverter();
}

class PastBillPlanRow extends DataClass implements Insertable<PastBillPlanRow> {
  final String vendorId;

  /// The last day of its last bill.
  final DateTime until;
  final String cycle;

  /// Any day on which a bill starts.
  final DateTime billFrom;
  final int cycleDays;
  const PastBillPlanRow({
    required this.vendorId,
    required this.until,
    required this.cycle,
    required this.billFrom,
    required this.cycleDays,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['vendor_id'] = Variable<String>(vendorId);
    {
      map['until'] = Variable<String>(
        $PastBillPlansTable.$converteruntil.toSql(until),
      );
    }
    map['cycle'] = Variable<String>(cycle);
    {
      map['bill_from'] = Variable<String>(
        $PastBillPlansTable.$converterbillFrom.toSql(billFrom),
      );
    }
    map['cycle_days'] = Variable<int>(cycleDays);
    return map;
  }

  PastBillPlansCompanion toCompanion(bool nullToAbsent) {
    return PastBillPlansCompanion(
      vendorId: Value(vendorId),
      until: Value(until),
      cycle: Value(cycle),
      billFrom: Value(billFrom),
      cycleDays: Value(cycleDays),
    );
  }

  factory PastBillPlanRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PastBillPlanRow(
      vendorId: serializer.fromJson<String>(json['vendorId']),
      until: serializer.fromJson<DateTime>(json['until']),
      cycle: serializer.fromJson<String>(json['cycle']),
      billFrom: serializer.fromJson<DateTime>(json['billFrom']),
      cycleDays: serializer.fromJson<int>(json['cycleDays']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'vendorId': serializer.toJson<String>(vendorId),
      'until': serializer.toJson<DateTime>(until),
      'cycle': serializer.toJson<String>(cycle),
      'billFrom': serializer.toJson<DateTime>(billFrom),
      'cycleDays': serializer.toJson<int>(cycleDays),
    };
  }

  PastBillPlanRow copyWith({
    String? vendorId,
    DateTime? until,
    String? cycle,
    DateTime? billFrom,
    int? cycleDays,
  }) => PastBillPlanRow(
    vendorId: vendorId ?? this.vendorId,
    until: until ?? this.until,
    cycle: cycle ?? this.cycle,
    billFrom: billFrom ?? this.billFrom,
    cycleDays: cycleDays ?? this.cycleDays,
  );
  PastBillPlanRow copyWithCompanion(PastBillPlansCompanion data) {
    return PastBillPlanRow(
      vendorId: data.vendorId.present ? data.vendorId.value : this.vendorId,
      until: data.until.present ? data.until.value : this.until,
      cycle: data.cycle.present ? data.cycle.value : this.cycle,
      billFrom: data.billFrom.present ? data.billFrom.value : this.billFrom,
      cycleDays: data.cycleDays.present ? data.cycleDays.value : this.cycleDays,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PastBillPlanRow(')
          ..write('vendorId: $vendorId, ')
          ..write('until: $until, ')
          ..write('cycle: $cycle, ')
          ..write('billFrom: $billFrom, ')
          ..write('cycleDays: $cycleDays')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(vendorId, until, cycle, billFrom, cycleDays);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PastBillPlanRow &&
          other.vendorId == this.vendorId &&
          other.until == this.until &&
          other.cycle == this.cycle &&
          other.billFrom == this.billFrom &&
          other.cycleDays == this.cycleDays);
}

class PastBillPlansCompanion extends UpdateCompanion<PastBillPlanRow> {
  final Value<String> vendorId;
  final Value<DateTime> until;
  final Value<String> cycle;
  final Value<DateTime> billFrom;
  final Value<int> cycleDays;
  final Value<int> rowid;
  const PastBillPlansCompanion({
    this.vendorId = const Value.absent(),
    this.until = const Value.absent(),
    this.cycle = const Value.absent(),
    this.billFrom = const Value.absent(),
    this.cycleDays = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PastBillPlansCompanion.insert({
    required String vendorId,
    required DateTime until,
    required String cycle,
    required DateTime billFrom,
    required int cycleDays,
    this.rowid = const Value.absent(),
  }) : vendorId = Value(vendorId),
       until = Value(until),
       cycle = Value(cycle),
       billFrom = Value(billFrom),
       cycleDays = Value(cycleDays);
  static Insertable<PastBillPlanRow> custom({
    Expression<String>? vendorId,
    Expression<String>? until,
    Expression<String>? cycle,
    Expression<String>? billFrom,
    Expression<int>? cycleDays,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (vendorId != null) 'vendor_id': vendorId,
      if (until != null) 'until': until,
      if (cycle != null) 'cycle': cycle,
      if (billFrom != null) 'bill_from': billFrom,
      if (cycleDays != null) 'cycle_days': cycleDays,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PastBillPlansCompanion copyWith({
    Value<String>? vendorId,
    Value<DateTime>? until,
    Value<String>? cycle,
    Value<DateTime>? billFrom,
    Value<int>? cycleDays,
    Value<int>? rowid,
  }) {
    return PastBillPlansCompanion(
      vendorId: vendorId ?? this.vendorId,
      until: until ?? this.until,
      cycle: cycle ?? this.cycle,
      billFrom: billFrom ?? this.billFrom,
      cycleDays: cycleDays ?? this.cycleDays,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (vendorId.present) {
      map['vendor_id'] = Variable<String>(vendorId.value);
    }
    if (until.present) {
      map['until'] = Variable<String>(
        $PastBillPlansTable.$converteruntil.toSql(until.value),
      );
    }
    if (cycle.present) {
      map['cycle'] = Variable<String>(cycle.value);
    }
    if (billFrom.present) {
      map['bill_from'] = Variable<String>(
        $PastBillPlansTable.$converterbillFrom.toSql(billFrom.value),
      );
    }
    if (cycleDays.present) {
      map['cycle_days'] = Variable<int>(cycleDays.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PastBillPlansCompanion(')
          ..write('vendorId: $vendorId, ')
          ..write('until: $until, ')
          ..write('cycle: $cycle, ')
          ..write('billFrom: $billFrom, ')
          ..write('cycleDays: $cycleDays, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $VendorEntriesTable extends VendorEntries
    with TableInfo<$VendorEntriesTable, VendorEntryRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $VendorEntriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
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
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES vendors (id)',
    ),
  );
  static const VerificationMeta _kindMeta = const VerificationMeta('kind');
  @override
  late final GeneratedColumn<String> kind = GeneratedColumn<String>(
    'kind',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _amountPaiseMeta = const VerificationMeta(
    'amountPaise',
  );
  @override
  late final GeneratedColumn<int> amountPaise = GeneratedColumn<int>(
    'amount_paise',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, String> date =
      GeneratedColumn<String>(
        'date',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<DateTime>($VendorEntriesTable.$converterdate);
  @override
  late final GeneratedColumnWithTypeConverter<DateTime?, String> useFrom =
      GeneratedColumn<String>(
        'use_from',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      ).withConverter<DateTime?>($VendorEntriesTable.$converteruseFromn);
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
    vendorId,
    kind,
    amountPaise,
    date,
    useFrom,
    note,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'vendor_entries';
  @override
  VerificationContext validateIntegrity(
    Insertable<VendorEntryRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('vendor_id')) {
      context.handle(
        _vendorIdMeta,
        vendorId.isAcceptableOrUnknown(data['vendor_id']!, _vendorIdMeta),
      );
    } else if (isInserting) {
      context.missing(_vendorIdMeta);
    }
    if (data.containsKey('kind')) {
      context.handle(
        _kindMeta,
        kind.isAcceptableOrUnknown(data['kind']!, _kindMeta),
      );
    } else if (isInserting) {
      context.missing(_kindMeta);
    }
    if (data.containsKey('amount_paise')) {
      context.handle(
        _amountPaiseMeta,
        amountPaise.isAcceptableOrUnknown(
          data['amount_paise']!,
          _amountPaiseMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_amountPaiseMeta);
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
  VendorEntryRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return VendorEntryRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      vendorId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}vendor_id'],
      )!,
      kind: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kind'],
      )!,
      amountPaise: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}amount_paise'],
      )!,
      date: $VendorEntriesTable.$converterdate.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}date'],
        )!,
      ),
      useFrom: $VendorEntriesTable.$converteruseFromn.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}use_from'],
        ),
      ),
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      ),
    );
  }

  @override
  $VendorEntriesTable createAlias(String alias) {
    return $VendorEntriesTable(attachedDatabase, alias);
  }

  static TypeConverter<DateTime, String> $converterdate = const DateConverter();
  static TypeConverter<DateTime, String> $converteruseFrom =
      const DateConverter();
  static TypeConverter<DateTime?, String?> $converteruseFromn =
      NullAwareTypeConverter.wrap($converteruseFrom);
}

class VendorEntryRow extends DataClass implements Insertable<VendorEntryRow> {
  final String id;
  final String vendorId;
  final String kind;
  final int amountPaise;
  final DateTime date;

  /// A payment for meals from this date on only.
  final DateTime? useFrom;
  final String? note;
  const VendorEntryRow({
    required this.id,
    required this.vendorId,
    required this.kind,
    required this.amountPaise,
    required this.date,
    this.useFrom,
    this.note,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['vendor_id'] = Variable<String>(vendorId);
    map['kind'] = Variable<String>(kind);
    map['amount_paise'] = Variable<int>(amountPaise);
    {
      map['date'] = Variable<String>(
        $VendorEntriesTable.$converterdate.toSql(date),
      );
    }
    if (!nullToAbsent || useFrom != null) {
      map['use_from'] = Variable<String>(
        $VendorEntriesTable.$converteruseFromn.toSql(useFrom),
      );
    }
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    return map;
  }

  VendorEntriesCompanion toCompanion(bool nullToAbsent) {
    return VendorEntriesCompanion(
      id: Value(id),
      vendorId: Value(vendorId),
      kind: Value(kind),
      amountPaise: Value(amountPaise),
      date: Value(date),
      useFrom: useFrom == null && nullToAbsent
          ? const Value.absent()
          : Value(useFrom),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
    );
  }

  factory VendorEntryRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return VendorEntryRow(
      id: serializer.fromJson<String>(json['id']),
      vendorId: serializer.fromJson<String>(json['vendorId']),
      kind: serializer.fromJson<String>(json['kind']),
      amountPaise: serializer.fromJson<int>(json['amountPaise']),
      date: serializer.fromJson<DateTime>(json['date']),
      useFrom: serializer.fromJson<DateTime?>(json['useFrom']),
      note: serializer.fromJson<String?>(json['note']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'vendorId': serializer.toJson<String>(vendorId),
      'kind': serializer.toJson<String>(kind),
      'amountPaise': serializer.toJson<int>(amountPaise),
      'date': serializer.toJson<DateTime>(date),
      'useFrom': serializer.toJson<DateTime?>(useFrom),
      'note': serializer.toJson<String?>(note),
    };
  }

  VendorEntryRow copyWith({
    String? id,
    String? vendorId,
    String? kind,
    int? amountPaise,
    DateTime? date,
    Value<DateTime?> useFrom = const Value.absent(),
    Value<String?> note = const Value.absent(),
  }) => VendorEntryRow(
    id: id ?? this.id,
    vendorId: vendorId ?? this.vendorId,
    kind: kind ?? this.kind,
    amountPaise: amountPaise ?? this.amountPaise,
    date: date ?? this.date,
    useFrom: useFrom.present ? useFrom.value : this.useFrom,
    note: note.present ? note.value : this.note,
  );
  VendorEntryRow copyWithCompanion(VendorEntriesCompanion data) {
    return VendorEntryRow(
      id: data.id.present ? data.id.value : this.id,
      vendorId: data.vendorId.present ? data.vendorId.value : this.vendorId,
      kind: data.kind.present ? data.kind.value : this.kind,
      amountPaise: data.amountPaise.present
          ? data.amountPaise.value
          : this.amountPaise,
      date: data.date.present ? data.date.value : this.date,
      useFrom: data.useFrom.present ? data.useFrom.value : this.useFrom,
      note: data.note.present ? data.note.value : this.note,
    );
  }

  @override
  String toString() {
    return (StringBuffer('VendorEntryRow(')
          ..write('id: $id, ')
          ..write('vendorId: $vendorId, ')
          ..write('kind: $kind, ')
          ..write('amountPaise: $amountPaise, ')
          ..write('date: $date, ')
          ..write('useFrom: $useFrom, ')
          ..write('note: $note')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, vendorId, kind, amountPaise, date, useFrom, note);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is VendorEntryRow &&
          other.id == this.id &&
          other.vendorId == this.vendorId &&
          other.kind == this.kind &&
          other.amountPaise == this.amountPaise &&
          other.date == this.date &&
          other.useFrom == this.useFrom &&
          other.note == this.note);
}

class VendorEntriesCompanion extends UpdateCompanion<VendorEntryRow> {
  final Value<String> id;
  final Value<String> vendorId;
  final Value<String> kind;
  final Value<int> amountPaise;
  final Value<DateTime> date;
  final Value<DateTime?> useFrom;
  final Value<String?> note;
  final Value<int> rowid;
  const VendorEntriesCompanion({
    this.id = const Value.absent(),
    this.vendorId = const Value.absent(),
    this.kind = const Value.absent(),
    this.amountPaise = const Value.absent(),
    this.date = const Value.absent(),
    this.useFrom = const Value.absent(),
    this.note = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  VendorEntriesCompanion.insert({
    required String id,
    required String vendorId,
    required String kind,
    required int amountPaise,
    required DateTime date,
    this.useFrom = const Value.absent(),
    this.note = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       vendorId = Value(vendorId),
       kind = Value(kind),
       amountPaise = Value(amountPaise),
       date = Value(date);
  static Insertable<VendorEntryRow> custom({
    Expression<String>? id,
    Expression<String>? vendorId,
    Expression<String>? kind,
    Expression<int>? amountPaise,
    Expression<String>? date,
    Expression<String>? useFrom,
    Expression<String>? note,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (vendorId != null) 'vendor_id': vendorId,
      if (kind != null) 'kind': kind,
      if (amountPaise != null) 'amount_paise': amountPaise,
      if (date != null) 'date': date,
      if (useFrom != null) 'use_from': useFrom,
      if (note != null) 'note': note,
      if (rowid != null) 'rowid': rowid,
    });
  }

  VendorEntriesCompanion copyWith({
    Value<String>? id,
    Value<String>? vendorId,
    Value<String>? kind,
    Value<int>? amountPaise,
    Value<DateTime>? date,
    Value<DateTime?>? useFrom,
    Value<String?>? note,
    Value<int>? rowid,
  }) {
    return VendorEntriesCompanion(
      id: id ?? this.id,
      vendorId: vendorId ?? this.vendorId,
      kind: kind ?? this.kind,
      amountPaise: amountPaise ?? this.amountPaise,
      date: date ?? this.date,
      useFrom: useFrom ?? this.useFrom,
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
    if (vendorId.present) {
      map['vendor_id'] = Variable<String>(vendorId.value);
    }
    if (kind.present) {
      map['kind'] = Variable<String>(kind.value);
    }
    if (amountPaise.present) {
      map['amount_paise'] = Variable<int>(amountPaise.value);
    }
    if (date.present) {
      map['date'] = Variable<String>(
        $VendorEntriesTable.$converterdate.toSql(date.value),
      );
    }
    if (useFrom.present) {
      map['use_from'] = Variable<String>(
        $VendorEntriesTable.$converteruseFromn.toSql(useFrom.value),
      );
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
    return (StringBuffer('VendorEntriesCompanion(')
          ..write('id: $id, ')
          ..write('vendorId: $vendorId, ')
          ..write('kind: $kind, ')
          ..write('amountPaise: $amountPaise, ')
          ..write('date: $date, ')
          ..write('useFrom: $useFrom, ')
          ..write('note: $note, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SyncAccountsTable extends SyncAccounts
    with TableInfo<$SyncAccountsTable, SyncAccountRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SyncAccountsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _isOnMeta = const VerificationMeta('isOn');
  @override
  late final GeneratedColumn<bool> isOn = GeneratedColumn<bool>(
    'is_on',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_on" IN (0, 1))',
    ),
  );
  static const VerificationMeta _frequencyMeta = const VerificationMeta(
    'frequency',
  );
  @override
  late final GeneratedColumn<String> frequency = GeneratedColumn<String>(
    'frequency',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _revisionMeta = const VerificationMeta(
    'revision',
  );
  @override
  late final GeneratedColumn<int> revision = GeneratedColumn<int>(
    'revision',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _syncedAtMeta = const VerificationMeta(
    'syncedAt',
  );
  @override
  late final GeneratedColumn<DateTime> syncedAt = GeneratedColumn<DateTime>(
    'synced_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _reservedUntilMeta = const VerificationMeta(
    'reservedUntil',
  );
  @override
  late final GeneratedColumn<DateTime> reservedUntil =
      GeneratedColumn<DateTime>(
        'reserved_until',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  @override
  List<GeneratedColumn> get $columns => [
    ownerId,
    isOn,
    frequency,
    revision,
    syncedAt,
    reservedUntil,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sync_accounts';
  @override
  VerificationContext validateIntegrity(
    Insertable<SyncAccountRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('owner_id')) {
      context.handle(
        _ownerIdMeta,
        ownerId.isAcceptableOrUnknown(data['owner_id']!, _ownerIdMeta),
      );
    } else if (isInserting) {
      context.missing(_ownerIdMeta);
    }
    if (data.containsKey('is_on')) {
      context.handle(
        _isOnMeta,
        isOn.isAcceptableOrUnknown(data['is_on']!, _isOnMeta),
      );
    } else if (isInserting) {
      context.missing(_isOnMeta);
    }
    if (data.containsKey('frequency')) {
      context.handle(
        _frequencyMeta,
        frequency.isAcceptableOrUnknown(data['frequency']!, _frequencyMeta),
      );
    } else if (isInserting) {
      context.missing(_frequencyMeta);
    }
    if (data.containsKey('revision')) {
      context.handle(
        _revisionMeta,
        revision.isAcceptableOrUnknown(data['revision']!, _revisionMeta),
      );
    }
    if (data.containsKey('synced_at')) {
      context.handle(
        _syncedAtMeta,
        syncedAt.isAcceptableOrUnknown(data['synced_at']!, _syncedAtMeta),
      );
    }
    if (data.containsKey('reserved_until')) {
      context.handle(
        _reservedUntilMeta,
        reservedUntil.isAcceptableOrUnknown(
          data['reserved_until']!,
          _reservedUntilMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {ownerId};
  @override
  SyncAccountRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SyncAccountRow(
      ownerId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}owner_id'],
      )!,
      isOn: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_on'],
      )!,
      frequency: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}frequency'],
      )!,
      revision: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}revision'],
      )!,
      syncedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}synced_at'],
      ),
      reservedUntil: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}reserved_until'],
      ),
    );
  }

  @override
  $SyncAccountsTable createAlias(String alias) {
    return $SyncAccountsTable(attachedDatabase, alias);
  }
}

class SyncAccountRow extends DataClass implements Insertable<SyncAccountRow> {
  final String ownerId;
  final bool isOn;
  final String frequency;

  /// The server's number of the last change this device has.
  final int revision;
  final DateTime? syncedAt;

  /// Until then no one else may sync, unless whoever does finishes earlier.
  final DateTime? reservedUntil;
  const SyncAccountRow({
    required this.ownerId,
    required this.isOn,
    required this.frequency,
    required this.revision,
    this.syncedAt,
    this.reservedUntil,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['owner_id'] = Variable<String>(ownerId);
    map['is_on'] = Variable<bool>(isOn);
    map['frequency'] = Variable<String>(frequency);
    map['revision'] = Variable<int>(revision);
    if (!nullToAbsent || syncedAt != null) {
      map['synced_at'] = Variable<DateTime>(syncedAt);
    }
    if (!nullToAbsent || reservedUntil != null) {
      map['reserved_until'] = Variable<DateTime>(reservedUntil);
    }
    return map;
  }

  SyncAccountsCompanion toCompanion(bool nullToAbsent) {
    return SyncAccountsCompanion(
      ownerId: Value(ownerId),
      isOn: Value(isOn),
      frequency: Value(frequency),
      revision: Value(revision),
      syncedAt: syncedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(syncedAt),
      reservedUntil: reservedUntil == null && nullToAbsent
          ? const Value.absent()
          : Value(reservedUntil),
    );
  }

  factory SyncAccountRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SyncAccountRow(
      ownerId: serializer.fromJson<String>(json['ownerId']),
      isOn: serializer.fromJson<bool>(json['isOn']),
      frequency: serializer.fromJson<String>(json['frequency']),
      revision: serializer.fromJson<int>(json['revision']),
      syncedAt: serializer.fromJson<DateTime?>(json['syncedAt']),
      reservedUntil: serializer.fromJson<DateTime?>(json['reservedUntil']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'ownerId': serializer.toJson<String>(ownerId),
      'isOn': serializer.toJson<bool>(isOn),
      'frequency': serializer.toJson<String>(frequency),
      'revision': serializer.toJson<int>(revision),
      'syncedAt': serializer.toJson<DateTime?>(syncedAt),
      'reservedUntil': serializer.toJson<DateTime?>(reservedUntil),
    };
  }

  SyncAccountRow copyWith({
    String? ownerId,
    bool? isOn,
    String? frequency,
    int? revision,
    Value<DateTime?> syncedAt = const Value.absent(),
    Value<DateTime?> reservedUntil = const Value.absent(),
  }) => SyncAccountRow(
    ownerId: ownerId ?? this.ownerId,
    isOn: isOn ?? this.isOn,
    frequency: frequency ?? this.frequency,
    revision: revision ?? this.revision,
    syncedAt: syncedAt.present ? syncedAt.value : this.syncedAt,
    reservedUntil: reservedUntil.present
        ? reservedUntil.value
        : this.reservedUntil,
  );
  SyncAccountRow copyWithCompanion(SyncAccountsCompanion data) {
    return SyncAccountRow(
      ownerId: data.ownerId.present ? data.ownerId.value : this.ownerId,
      isOn: data.isOn.present ? data.isOn.value : this.isOn,
      frequency: data.frequency.present ? data.frequency.value : this.frequency,
      revision: data.revision.present ? data.revision.value : this.revision,
      syncedAt: data.syncedAt.present ? data.syncedAt.value : this.syncedAt,
      reservedUntil: data.reservedUntil.present
          ? data.reservedUntil.value
          : this.reservedUntil,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SyncAccountRow(')
          ..write('ownerId: $ownerId, ')
          ..write('isOn: $isOn, ')
          ..write('frequency: $frequency, ')
          ..write('revision: $revision, ')
          ..write('syncedAt: $syncedAt, ')
          ..write('reservedUntil: $reservedUntil')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(ownerId, isOn, frequency, revision, syncedAt, reservedUntil);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SyncAccountRow &&
          other.ownerId == this.ownerId &&
          other.isOn == this.isOn &&
          other.frequency == this.frequency &&
          other.revision == this.revision &&
          other.syncedAt == this.syncedAt &&
          other.reservedUntil == this.reservedUntil);
}

class SyncAccountsCompanion extends UpdateCompanion<SyncAccountRow> {
  final Value<String> ownerId;
  final Value<bool> isOn;
  final Value<String> frequency;
  final Value<int> revision;
  final Value<DateTime?> syncedAt;
  final Value<DateTime?> reservedUntil;
  final Value<int> rowid;
  const SyncAccountsCompanion({
    this.ownerId = const Value.absent(),
    this.isOn = const Value.absent(),
    this.frequency = const Value.absent(),
    this.revision = const Value.absent(),
    this.syncedAt = const Value.absent(),
    this.reservedUntil = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SyncAccountsCompanion.insert({
    required String ownerId,
    required bool isOn,
    required String frequency,
    this.revision = const Value.absent(),
    this.syncedAt = const Value.absent(),
    this.reservedUntil = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : ownerId = Value(ownerId),
       isOn = Value(isOn),
       frequency = Value(frequency);
  static Insertable<SyncAccountRow> custom({
    Expression<String>? ownerId,
    Expression<bool>? isOn,
    Expression<String>? frequency,
    Expression<int>? revision,
    Expression<DateTime>? syncedAt,
    Expression<DateTime>? reservedUntil,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (ownerId != null) 'owner_id': ownerId,
      if (isOn != null) 'is_on': isOn,
      if (frequency != null) 'frequency': frequency,
      if (revision != null) 'revision': revision,
      if (syncedAt != null) 'synced_at': syncedAt,
      if (reservedUntil != null) 'reserved_until': reservedUntil,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SyncAccountsCompanion copyWith({
    Value<String>? ownerId,
    Value<bool>? isOn,
    Value<String>? frequency,
    Value<int>? revision,
    Value<DateTime?>? syncedAt,
    Value<DateTime?>? reservedUntil,
    Value<int>? rowid,
  }) {
    return SyncAccountsCompanion(
      ownerId: ownerId ?? this.ownerId,
      isOn: isOn ?? this.isOn,
      frequency: frequency ?? this.frequency,
      revision: revision ?? this.revision,
      syncedAt: syncedAt ?? this.syncedAt,
      reservedUntil: reservedUntil ?? this.reservedUntil,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (ownerId.present) {
      map['owner_id'] = Variable<String>(ownerId.value);
    }
    if (isOn.present) {
      map['is_on'] = Variable<bool>(isOn.value);
    }
    if (frequency.present) {
      map['frequency'] = Variable<String>(frequency.value);
    }
    if (revision.present) {
      map['revision'] = Variable<int>(revision.value);
    }
    if (syncedAt.present) {
      map['synced_at'] = Variable<DateTime>(syncedAt.value);
    }
    if (reservedUntil.present) {
      map['reserved_until'] = Variable<DateTime>(reservedUntil.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SyncAccountsCompanion(')
          ..write('ownerId: $ownerId, ')
          ..write('isOn: $isOn, ')
          ..write('frequency: $frequency, ')
          ..write('revision: $revision, ')
          ..write('syncedAt: $syncedAt, ')
          ..write('reservedUntil: $reservedUntil, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SyncRowsTable extends SyncRows with TableInfo<$SyncRowsTable, SyncRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SyncRowsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _kindMeta = const VerificationMeta('kind');
  @override
  late final GeneratedColumn<String> kind = GeneratedColumn<String>(
    'kind',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _keyMeta = const VerificationMeta('key');
  @override
  late final GeneratedColumn<String> key = GeneratedColumn<String>(
    'key',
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
  static const VerificationMeta _revisionMeta = const VerificationMeta(
    'revision',
  );
  @override
  late final GeneratedColumn<int> revision = GeneratedColumn<int>(
    'revision',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _changeNumberMeta = const VerificationMeta(
    'changeNumber',
  );
  @override
  late final GeneratedColumn<int> changeNumber = GeneratedColumn<int>(
    'change_number',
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
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_automatic" IN (0, 1))',
    ),
  );
  static const VerificationMeta _changedAtMeta = const VerificationMeta(
    'changedAt',
  );
  @override
  late final GeneratedColumn<int> changedAt = GeneratedColumn<int>(
    'changed_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _errorMeta = const VerificationMeta('error');
  @override
  late final GeneratedColumn<String> error = GeneratedColumn<String>(
    'error',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    kind,
    key,
    ownerId,
    revision,
    changeNumber,
    isAutomatic,
    changedAt,
    error,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sync_rows';
  @override
  VerificationContext validateIntegrity(
    Insertable<SyncRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('kind')) {
      context.handle(
        _kindMeta,
        kind.isAcceptableOrUnknown(data['kind']!, _kindMeta),
      );
    } else if (isInserting) {
      context.missing(_kindMeta);
    }
    if (data.containsKey('key')) {
      context.handle(
        _keyMeta,
        key.isAcceptableOrUnknown(data['key']!, _keyMeta),
      );
    } else if (isInserting) {
      context.missing(_keyMeta);
    }
    if (data.containsKey('owner_id')) {
      context.handle(
        _ownerIdMeta,
        ownerId.isAcceptableOrUnknown(data['owner_id']!, _ownerIdMeta),
      );
    } else if (isInserting) {
      context.missing(_ownerIdMeta);
    }
    if (data.containsKey('revision')) {
      context.handle(
        _revisionMeta,
        revision.isAcceptableOrUnknown(data['revision']!, _revisionMeta),
      );
    }
    if (data.containsKey('change_number')) {
      context.handle(
        _changeNumberMeta,
        changeNumber.isAcceptableOrUnknown(
          data['change_number']!,
          _changeNumberMeta,
        ),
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
    } else if (isInserting) {
      context.missing(_isAutomaticMeta);
    }
    if (data.containsKey('changed_at')) {
      context.handle(
        _changedAtMeta,
        changedAt.isAcceptableOrUnknown(data['changed_at']!, _changedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_changedAtMeta);
    }
    if (data.containsKey('error')) {
      context.handle(
        _errorMeta,
        error.isAcceptableOrUnknown(data['error']!, _errorMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {kind, key};
  @override
  SyncRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SyncRow(
      kind: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kind'],
      )!,
      key: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}key'],
      )!,
      ownerId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}owner_id'],
      )!,
      revision: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}revision'],
      )!,
      changeNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}change_number'],
      ),
      isAutomatic: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_automatic'],
      )!,
      changedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}changed_at'],
      )!,
      error: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}error'],
      ),
    );
  }

  @override
  $SyncRowsTable createAlias(String alias) {
    return $SyncRowsTable(attachedDatabase, alias);
  }
}

class SyncRow extends DataClass implements Insertable<SyncRow> {
  /// The name of its table.
  final String kind;

  /// Its primary key.
  final String key;
  final String ownerId;

  /// The server's number of the version it is based on, or 0 if there is none.
  final int revision;

  /// Its place in the queue. Null if the server has this version.
  final int? changeNumber;

  /// Changed by the app rather than the user.
  final bool isAutomatic;

  /// In milliseconds, because the later of two changes wins.
  final int changedAt;

  /// Why the server refused it. It waits until it changes or the app opens.
  final String? error;
  const SyncRow({
    required this.kind,
    required this.key,
    required this.ownerId,
    required this.revision,
    this.changeNumber,
    required this.isAutomatic,
    required this.changedAt,
    this.error,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['kind'] = Variable<String>(kind);
    map['key'] = Variable<String>(key);
    map['owner_id'] = Variable<String>(ownerId);
    map['revision'] = Variable<int>(revision);
    if (!nullToAbsent || changeNumber != null) {
      map['change_number'] = Variable<int>(changeNumber);
    }
    map['is_automatic'] = Variable<bool>(isAutomatic);
    map['changed_at'] = Variable<int>(changedAt);
    if (!nullToAbsent || error != null) {
      map['error'] = Variable<String>(error);
    }
    return map;
  }

  SyncRowsCompanion toCompanion(bool nullToAbsent) {
    return SyncRowsCompanion(
      kind: Value(kind),
      key: Value(key),
      ownerId: Value(ownerId),
      revision: Value(revision),
      changeNumber: changeNumber == null && nullToAbsent
          ? const Value.absent()
          : Value(changeNumber),
      isAutomatic: Value(isAutomatic),
      changedAt: Value(changedAt),
      error: error == null && nullToAbsent
          ? const Value.absent()
          : Value(error),
    );
  }

  factory SyncRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SyncRow(
      kind: serializer.fromJson<String>(json['kind']),
      key: serializer.fromJson<String>(json['key']),
      ownerId: serializer.fromJson<String>(json['ownerId']),
      revision: serializer.fromJson<int>(json['revision']),
      changeNumber: serializer.fromJson<int?>(json['changeNumber']),
      isAutomatic: serializer.fromJson<bool>(json['isAutomatic']),
      changedAt: serializer.fromJson<int>(json['changedAt']),
      error: serializer.fromJson<String?>(json['error']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'kind': serializer.toJson<String>(kind),
      'key': serializer.toJson<String>(key),
      'ownerId': serializer.toJson<String>(ownerId),
      'revision': serializer.toJson<int>(revision),
      'changeNumber': serializer.toJson<int?>(changeNumber),
      'isAutomatic': serializer.toJson<bool>(isAutomatic),
      'changedAt': serializer.toJson<int>(changedAt),
      'error': serializer.toJson<String?>(error),
    };
  }

  SyncRow copyWith({
    String? kind,
    String? key,
    String? ownerId,
    int? revision,
    Value<int?> changeNumber = const Value.absent(),
    bool? isAutomatic,
    int? changedAt,
    Value<String?> error = const Value.absent(),
  }) => SyncRow(
    kind: kind ?? this.kind,
    key: key ?? this.key,
    ownerId: ownerId ?? this.ownerId,
    revision: revision ?? this.revision,
    changeNumber: changeNumber.present ? changeNumber.value : this.changeNumber,
    isAutomatic: isAutomatic ?? this.isAutomatic,
    changedAt: changedAt ?? this.changedAt,
    error: error.present ? error.value : this.error,
  );
  SyncRow copyWithCompanion(SyncRowsCompanion data) {
    return SyncRow(
      kind: data.kind.present ? data.kind.value : this.kind,
      key: data.key.present ? data.key.value : this.key,
      ownerId: data.ownerId.present ? data.ownerId.value : this.ownerId,
      revision: data.revision.present ? data.revision.value : this.revision,
      changeNumber: data.changeNumber.present
          ? data.changeNumber.value
          : this.changeNumber,
      isAutomatic: data.isAutomatic.present
          ? data.isAutomatic.value
          : this.isAutomatic,
      changedAt: data.changedAt.present ? data.changedAt.value : this.changedAt,
      error: data.error.present ? data.error.value : this.error,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SyncRow(')
          ..write('kind: $kind, ')
          ..write('key: $key, ')
          ..write('ownerId: $ownerId, ')
          ..write('revision: $revision, ')
          ..write('changeNumber: $changeNumber, ')
          ..write('isAutomatic: $isAutomatic, ')
          ..write('changedAt: $changedAt, ')
          ..write('error: $error')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    kind,
    key,
    ownerId,
    revision,
    changeNumber,
    isAutomatic,
    changedAt,
    error,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SyncRow &&
          other.kind == this.kind &&
          other.key == this.key &&
          other.ownerId == this.ownerId &&
          other.revision == this.revision &&
          other.changeNumber == this.changeNumber &&
          other.isAutomatic == this.isAutomatic &&
          other.changedAt == this.changedAt &&
          other.error == this.error);
}

class SyncRowsCompanion extends UpdateCompanion<SyncRow> {
  final Value<String> kind;
  final Value<String> key;
  final Value<String> ownerId;
  final Value<int> revision;
  final Value<int?> changeNumber;
  final Value<bool> isAutomatic;
  final Value<int> changedAt;
  final Value<String?> error;
  final Value<int> rowid;
  const SyncRowsCompanion({
    this.kind = const Value.absent(),
    this.key = const Value.absent(),
    this.ownerId = const Value.absent(),
    this.revision = const Value.absent(),
    this.changeNumber = const Value.absent(),
    this.isAutomatic = const Value.absent(),
    this.changedAt = const Value.absent(),
    this.error = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SyncRowsCompanion.insert({
    required String kind,
    required String key,
    required String ownerId,
    this.revision = const Value.absent(),
    this.changeNumber = const Value.absent(),
    required bool isAutomatic,
    required int changedAt,
    this.error = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : kind = Value(kind),
       key = Value(key),
       ownerId = Value(ownerId),
       isAutomatic = Value(isAutomatic),
       changedAt = Value(changedAt);
  static Insertable<SyncRow> custom({
    Expression<String>? kind,
    Expression<String>? key,
    Expression<String>? ownerId,
    Expression<int>? revision,
    Expression<int>? changeNumber,
    Expression<bool>? isAutomatic,
    Expression<int>? changedAt,
    Expression<String>? error,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (kind != null) 'kind': kind,
      if (key != null) 'key': key,
      if (ownerId != null) 'owner_id': ownerId,
      if (revision != null) 'revision': revision,
      if (changeNumber != null) 'change_number': changeNumber,
      if (isAutomatic != null) 'is_automatic': isAutomatic,
      if (changedAt != null) 'changed_at': changedAt,
      if (error != null) 'error': error,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SyncRowsCompanion copyWith({
    Value<String>? kind,
    Value<String>? key,
    Value<String>? ownerId,
    Value<int>? revision,
    Value<int?>? changeNumber,
    Value<bool>? isAutomatic,
    Value<int>? changedAt,
    Value<String?>? error,
    Value<int>? rowid,
  }) {
    return SyncRowsCompanion(
      kind: kind ?? this.kind,
      key: key ?? this.key,
      ownerId: ownerId ?? this.ownerId,
      revision: revision ?? this.revision,
      changeNumber: changeNumber ?? this.changeNumber,
      isAutomatic: isAutomatic ?? this.isAutomatic,
      changedAt: changedAt ?? this.changedAt,
      error: error ?? this.error,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (kind.present) {
      map['kind'] = Variable<String>(kind.value);
    }
    if (key.present) {
      map['key'] = Variable<String>(key.value);
    }
    if (ownerId.present) {
      map['owner_id'] = Variable<String>(ownerId.value);
    }
    if (revision.present) {
      map['revision'] = Variable<int>(revision.value);
    }
    if (changeNumber.present) {
      map['change_number'] = Variable<int>(changeNumber.value);
    }
    if (isAutomatic.present) {
      map['is_automatic'] = Variable<bool>(isAutomatic.value);
    }
    if (changedAt.present) {
      map['changed_at'] = Variable<int>(changedAt.value);
    }
    if (error.present) {
      map['error'] = Variable<String>(error.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SyncRowsCompanion(')
          ..write('kind: $kind, ')
          ..write('key: $key, ')
          ..write('ownerId: $ownerId, ')
          ..write('revision: $revision, ')
          ..write('changeNumber: $changeNumber, ')
          ..write('isAutomatic: $isAutomatic, ')
          ..write('changedAt: $changedAt, ')
          ..write('error: $error, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SyncRunsTable extends SyncRuns
    with TableInfo<$SyncRunsTable, SyncRunRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SyncRunsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _causeMeta = const VerificationMeta('cause');
  @override
  late final GeneratedColumn<String> cause = GeneratedColumn<String>(
    'cause',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _attemptMeta = const VerificationMeta(
    'attempt',
  );
  @override
  late final GeneratedColumn<int> attempt = GeneratedColumn<int>(
    'attempt',
    aliasedName,
    false,
    type: DriftSqlType.int,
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
  static const VerificationMeta _startedAtMeta = const VerificationMeta(
    'startedAt',
  );
  @override
  late final GeneratedColumn<DateTime> startedAt = GeneratedColumn<DateTime>(
    'started_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _finishedAtMeta = const VerificationMeta(
    'finishedAt',
  );
  @override
  late final GeneratedColumn<DateTime> finishedAt = GeneratedColumn<DateTime>(
    'finished_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sentMeta = const VerificationMeta('sent');
  @override
  late final GeneratedColumn<int> sent = GeneratedColumn<int>(
    'sent',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _receivedMeta = const VerificationMeta(
    'received',
  );
  @override
  late final GeneratedColumn<int> received = GeneratedColumn<int>(
    'received',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _errorMeta = const VerificationMeta('error');
  @override
  late final GeneratedColumn<String> error = GeneratedColumn<String>(
    'error',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _retryAtMeta = const VerificationMeta(
    'retryAt',
  );
  @override
  late final GeneratedColumn<DateTime> retryAt = GeneratedColumn<DateTime>(
    'retry_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    ownerId,
    cause,
    attempt,
    createdAt,
    startedAt,
    finishedAt,
    sent,
    received,
    error,
    retryAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sync_runs';
  @override
  VerificationContext validateIntegrity(
    Insertable<SyncRunRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('owner_id')) {
      context.handle(
        _ownerIdMeta,
        ownerId.isAcceptableOrUnknown(data['owner_id']!, _ownerIdMeta),
      );
    } else if (isInserting) {
      context.missing(_ownerIdMeta);
    }
    if (data.containsKey('cause')) {
      context.handle(
        _causeMeta,
        cause.isAcceptableOrUnknown(data['cause']!, _causeMeta),
      );
    } else if (isInserting) {
      context.missing(_causeMeta);
    }
    if (data.containsKey('attempt')) {
      context.handle(
        _attemptMeta,
        attempt.isAcceptableOrUnknown(data['attempt']!, _attemptMeta),
      );
    } else if (isInserting) {
      context.missing(_attemptMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('started_at')) {
      context.handle(
        _startedAtMeta,
        startedAt.isAcceptableOrUnknown(data['started_at']!, _startedAtMeta),
      );
    }
    if (data.containsKey('finished_at')) {
      context.handle(
        _finishedAtMeta,
        finishedAt.isAcceptableOrUnknown(data['finished_at']!, _finishedAtMeta),
      );
    }
    if (data.containsKey('sent')) {
      context.handle(
        _sentMeta,
        sent.isAcceptableOrUnknown(data['sent']!, _sentMeta),
      );
    }
    if (data.containsKey('received')) {
      context.handle(
        _receivedMeta,
        received.isAcceptableOrUnknown(data['received']!, _receivedMeta),
      );
    }
    if (data.containsKey('error')) {
      context.handle(
        _errorMeta,
        error.isAcceptableOrUnknown(data['error']!, _errorMeta),
      );
    }
    if (data.containsKey('retry_at')) {
      context.handle(
        _retryAtMeta,
        retryAt.isAcceptableOrUnknown(data['retry_at']!, _retryAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SyncRunRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SyncRunRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      ownerId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}owner_id'],
      )!,
      cause: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}cause'],
      )!,
      attempt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}attempt'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      startedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}started_at'],
      ),
      finishedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}finished_at'],
      ),
      sent: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sent'],
      )!,
      received: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}received'],
      )!,
      error: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}error'],
      ),
      retryAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}retry_at'],
      ),
    );
  }

  @override
  $SyncRunsTable createAlias(String alias) {
    return $SyncRunsTable(attachedDatabase, alias);
  }
}

class SyncRunRow extends DataClass implements Insertable<SyncRunRow> {
  final int id;
  final String ownerId;

  /// What asked for it, such as a change or the user.
  final String cause;

  /// From 1, and one more each time it is tried again.
  final int attempt;
  final DateTime createdAt;
  final DateTime? startedAt;
  final DateTime? finishedAt;
  final int sent;
  final int received;
  final String? error;
  final DateTime? retryAt;
  const SyncRunRow({
    required this.id,
    required this.ownerId,
    required this.cause,
    required this.attempt,
    required this.createdAt,
    this.startedAt,
    this.finishedAt,
    required this.sent,
    required this.received,
    this.error,
    this.retryAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['owner_id'] = Variable<String>(ownerId);
    map['cause'] = Variable<String>(cause);
    map['attempt'] = Variable<int>(attempt);
    map['created_at'] = Variable<DateTime>(createdAt);
    if (!nullToAbsent || startedAt != null) {
      map['started_at'] = Variable<DateTime>(startedAt);
    }
    if (!nullToAbsent || finishedAt != null) {
      map['finished_at'] = Variable<DateTime>(finishedAt);
    }
    map['sent'] = Variable<int>(sent);
    map['received'] = Variable<int>(received);
    if (!nullToAbsent || error != null) {
      map['error'] = Variable<String>(error);
    }
    if (!nullToAbsent || retryAt != null) {
      map['retry_at'] = Variable<DateTime>(retryAt);
    }
    return map;
  }

  SyncRunsCompanion toCompanion(bool nullToAbsent) {
    return SyncRunsCompanion(
      id: Value(id),
      ownerId: Value(ownerId),
      cause: Value(cause),
      attempt: Value(attempt),
      createdAt: Value(createdAt),
      startedAt: startedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(startedAt),
      finishedAt: finishedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(finishedAt),
      sent: Value(sent),
      received: Value(received),
      error: error == null && nullToAbsent
          ? const Value.absent()
          : Value(error),
      retryAt: retryAt == null && nullToAbsent
          ? const Value.absent()
          : Value(retryAt),
    );
  }

  factory SyncRunRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SyncRunRow(
      id: serializer.fromJson<int>(json['id']),
      ownerId: serializer.fromJson<String>(json['ownerId']),
      cause: serializer.fromJson<String>(json['cause']),
      attempt: serializer.fromJson<int>(json['attempt']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      startedAt: serializer.fromJson<DateTime?>(json['startedAt']),
      finishedAt: serializer.fromJson<DateTime?>(json['finishedAt']),
      sent: serializer.fromJson<int>(json['sent']),
      received: serializer.fromJson<int>(json['received']),
      error: serializer.fromJson<String?>(json['error']),
      retryAt: serializer.fromJson<DateTime?>(json['retryAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'ownerId': serializer.toJson<String>(ownerId),
      'cause': serializer.toJson<String>(cause),
      'attempt': serializer.toJson<int>(attempt),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'startedAt': serializer.toJson<DateTime?>(startedAt),
      'finishedAt': serializer.toJson<DateTime?>(finishedAt),
      'sent': serializer.toJson<int>(sent),
      'received': serializer.toJson<int>(received),
      'error': serializer.toJson<String?>(error),
      'retryAt': serializer.toJson<DateTime?>(retryAt),
    };
  }

  SyncRunRow copyWith({
    int? id,
    String? ownerId,
    String? cause,
    int? attempt,
    DateTime? createdAt,
    Value<DateTime?> startedAt = const Value.absent(),
    Value<DateTime?> finishedAt = const Value.absent(),
    int? sent,
    int? received,
    Value<String?> error = const Value.absent(),
    Value<DateTime?> retryAt = const Value.absent(),
  }) => SyncRunRow(
    id: id ?? this.id,
    ownerId: ownerId ?? this.ownerId,
    cause: cause ?? this.cause,
    attempt: attempt ?? this.attempt,
    createdAt: createdAt ?? this.createdAt,
    startedAt: startedAt.present ? startedAt.value : this.startedAt,
    finishedAt: finishedAt.present ? finishedAt.value : this.finishedAt,
    sent: sent ?? this.sent,
    received: received ?? this.received,
    error: error.present ? error.value : this.error,
    retryAt: retryAt.present ? retryAt.value : this.retryAt,
  );
  SyncRunRow copyWithCompanion(SyncRunsCompanion data) {
    return SyncRunRow(
      id: data.id.present ? data.id.value : this.id,
      ownerId: data.ownerId.present ? data.ownerId.value : this.ownerId,
      cause: data.cause.present ? data.cause.value : this.cause,
      attempt: data.attempt.present ? data.attempt.value : this.attempt,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      startedAt: data.startedAt.present ? data.startedAt.value : this.startedAt,
      finishedAt: data.finishedAt.present
          ? data.finishedAt.value
          : this.finishedAt,
      sent: data.sent.present ? data.sent.value : this.sent,
      received: data.received.present ? data.received.value : this.received,
      error: data.error.present ? data.error.value : this.error,
      retryAt: data.retryAt.present ? data.retryAt.value : this.retryAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SyncRunRow(')
          ..write('id: $id, ')
          ..write('ownerId: $ownerId, ')
          ..write('cause: $cause, ')
          ..write('attempt: $attempt, ')
          ..write('createdAt: $createdAt, ')
          ..write('startedAt: $startedAt, ')
          ..write('finishedAt: $finishedAt, ')
          ..write('sent: $sent, ')
          ..write('received: $received, ')
          ..write('error: $error, ')
          ..write('retryAt: $retryAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    ownerId,
    cause,
    attempt,
    createdAt,
    startedAt,
    finishedAt,
    sent,
    received,
    error,
    retryAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SyncRunRow &&
          other.id == this.id &&
          other.ownerId == this.ownerId &&
          other.cause == this.cause &&
          other.attempt == this.attempt &&
          other.createdAt == this.createdAt &&
          other.startedAt == this.startedAt &&
          other.finishedAt == this.finishedAt &&
          other.sent == this.sent &&
          other.received == this.received &&
          other.error == this.error &&
          other.retryAt == this.retryAt);
}

class SyncRunsCompanion extends UpdateCompanion<SyncRunRow> {
  final Value<int> id;
  final Value<String> ownerId;
  final Value<String> cause;
  final Value<int> attempt;
  final Value<DateTime> createdAt;
  final Value<DateTime?> startedAt;
  final Value<DateTime?> finishedAt;
  final Value<int> sent;
  final Value<int> received;
  final Value<String?> error;
  final Value<DateTime?> retryAt;
  const SyncRunsCompanion({
    this.id = const Value.absent(),
    this.ownerId = const Value.absent(),
    this.cause = const Value.absent(),
    this.attempt = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.startedAt = const Value.absent(),
    this.finishedAt = const Value.absent(),
    this.sent = const Value.absent(),
    this.received = const Value.absent(),
    this.error = const Value.absent(),
    this.retryAt = const Value.absent(),
  });
  SyncRunsCompanion.insert({
    this.id = const Value.absent(),
    required String ownerId,
    required String cause,
    required int attempt,
    required DateTime createdAt,
    this.startedAt = const Value.absent(),
    this.finishedAt = const Value.absent(),
    this.sent = const Value.absent(),
    this.received = const Value.absent(),
    this.error = const Value.absent(),
    this.retryAt = const Value.absent(),
  }) : ownerId = Value(ownerId),
       cause = Value(cause),
       attempt = Value(attempt),
       createdAt = Value(createdAt);
  static Insertable<SyncRunRow> custom({
    Expression<int>? id,
    Expression<String>? ownerId,
    Expression<String>? cause,
    Expression<int>? attempt,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? startedAt,
    Expression<DateTime>? finishedAt,
    Expression<int>? sent,
    Expression<int>? received,
    Expression<String>? error,
    Expression<DateTime>? retryAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (ownerId != null) 'owner_id': ownerId,
      if (cause != null) 'cause': cause,
      if (attempt != null) 'attempt': attempt,
      if (createdAt != null) 'created_at': createdAt,
      if (startedAt != null) 'started_at': startedAt,
      if (finishedAt != null) 'finished_at': finishedAt,
      if (sent != null) 'sent': sent,
      if (received != null) 'received': received,
      if (error != null) 'error': error,
      if (retryAt != null) 'retry_at': retryAt,
    });
  }

  SyncRunsCompanion copyWith({
    Value<int>? id,
    Value<String>? ownerId,
    Value<String>? cause,
    Value<int>? attempt,
    Value<DateTime>? createdAt,
    Value<DateTime?>? startedAt,
    Value<DateTime?>? finishedAt,
    Value<int>? sent,
    Value<int>? received,
    Value<String?>? error,
    Value<DateTime?>? retryAt,
  }) {
    return SyncRunsCompanion(
      id: id ?? this.id,
      ownerId: ownerId ?? this.ownerId,
      cause: cause ?? this.cause,
      attempt: attempt ?? this.attempt,
      createdAt: createdAt ?? this.createdAt,
      startedAt: startedAt ?? this.startedAt,
      finishedAt: finishedAt ?? this.finishedAt,
      sent: sent ?? this.sent,
      received: received ?? this.received,
      error: error ?? this.error,
      retryAt: retryAt ?? this.retryAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (ownerId.present) {
      map['owner_id'] = Variable<String>(ownerId.value);
    }
    if (cause.present) {
      map['cause'] = Variable<String>(cause.value);
    }
    if (attempt.present) {
      map['attempt'] = Variable<int>(attempt.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (startedAt.present) {
      map['started_at'] = Variable<DateTime>(startedAt.value);
    }
    if (finishedAt.present) {
      map['finished_at'] = Variable<DateTime>(finishedAt.value);
    }
    if (sent.present) {
      map['sent'] = Variable<int>(sent.value);
    }
    if (received.present) {
      map['received'] = Variable<int>(received.value);
    }
    if (error.present) {
      map['error'] = Variable<String>(error.value);
    }
    if (retryAt.present) {
      map['retry_at'] = Variable<DateTime>(retryAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SyncRunsCompanion(')
          ..write('id: $id, ')
          ..write('ownerId: $ownerId, ')
          ..write('cause: $cause, ')
          ..write('attempt: $attempt, ')
          ..write('createdAt: $createdAt, ')
          ..write('startedAt: $startedAt, ')
          ..write('finishedAt: $finishedAt, ')
          ..write('sent: $sent, ')
          ..write('received: $received, ')
          ..write('error: $error, ')
          ..write('retryAt: $retryAt')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $ProfilesTable profiles = $ProfilesTable(this);
  late final $ProfilePicturesTable profilePictures = $ProfilePicturesTable(
    this,
  );
  late final $VendorsTable vendors = $VendorsTable(this);
  late final $MealsTable meals = $MealsTable(this);
  late final $MealDaysTable mealDays = $MealDaysTable(this);
  late final $MealMarksTable mealMarks = $MealMarksTable(this);
  late final $MarkHistoryTable markHistory = $MarkHistoryTable(this);
  late final $HolidayRulesTable holidayRules = $HolidayRulesTable(this);
  late final $VendorPricesTable vendorPrices = $VendorPricesTable(this);
  late final $PaymentTermsTableTable paymentTermsTable =
      $PaymentTermsTableTable(this);
  late final $PastBillPlansTable pastBillPlans = $PastBillPlansTable(this);
  late final $VendorEntriesTable vendorEntries = $VendorEntriesTable(this);
  late final $SyncAccountsTable syncAccounts = $SyncAccountsTable(this);
  late final $SyncRowsTable syncRows = $SyncRowsTable(this);
  late final $SyncRunsTable syncRuns = $SyncRunsTable(this);
  late final Index markHistoryMealDate = Index(
    'mark_history_meal_date',
    'CREATE INDEX mark_history_meal_date ON mark_history (meal_id, date)',
  );
  late final Index syncRowsChangeNumber = Index(
    'sync_rows_change_number',
    'CREATE INDEX sync_rows_change_number ON sync_rows (change_number)',
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    profiles,
    profilePictures,
    vendors,
    meals,
    mealDays,
    mealMarks,
    markHistory,
    holidayRules,
    vendorPrices,
    paymentTermsTable,
    pastBillPlans,
    vendorEntries,
    syncAccounts,
    syncRows,
    syncRuns,
    markHistoryMealDate,
    syncRowsChangeNumber,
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
typedef $$ProfilePicturesTableCreateCompanionBuilder =
    ProfilePicturesCompanion Function({
      required String ownerId,
      Value<Uint8List?> bytes,
      required bool isUnsent,
      Value<String?> version,
      Value<int> rowid,
    });
typedef $$ProfilePicturesTableUpdateCompanionBuilder =
    ProfilePicturesCompanion Function({
      Value<String> ownerId,
      Value<Uint8List?> bytes,
      Value<bool> isUnsent,
      Value<String?> version,
      Value<int> rowid,
    });

class $$ProfilePicturesTableFilterComposer
    extends Composer<_$AppDatabase, $ProfilePicturesTable> {
  $$ProfilePicturesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get ownerId => $composableBuilder(
    column: $table.ownerId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<Uint8List> get bytes => $composableBuilder(
    column: $table.bytes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isUnsent => $composableBuilder(
    column: $table.isUnsent,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ProfilePicturesTableOrderingComposer
    extends Composer<_$AppDatabase, $ProfilePicturesTable> {
  $$ProfilePicturesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get ownerId => $composableBuilder(
    column: $table.ownerId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<Uint8List> get bytes => $composableBuilder(
    column: $table.bytes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isUnsent => $composableBuilder(
    column: $table.isUnsent,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ProfilePicturesTableAnnotationComposer
    extends Composer<_$AppDatabase, $ProfilePicturesTable> {
  $$ProfilePicturesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get ownerId =>
      $composableBuilder(column: $table.ownerId, builder: (column) => column);

  GeneratedColumn<Uint8List> get bytes =>
      $composableBuilder(column: $table.bytes, builder: (column) => column);

  GeneratedColumn<bool> get isUnsent =>
      $composableBuilder(column: $table.isUnsent, builder: (column) => column);

  GeneratedColumn<String> get version =>
      $composableBuilder(column: $table.version, builder: (column) => column);
}

class $$ProfilePicturesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ProfilePicturesTable,
          ProfilePictureRow,
          $$ProfilePicturesTableFilterComposer,
          $$ProfilePicturesTableOrderingComposer,
          $$ProfilePicturesTableAnnotationComposer,
          $$ProfilePicturesTableCreateCompanionBuilder,
          $$ProfilePicturesTableUpdateCompanionBuilder,
          (
            ProfilePictureRow,
            BaseReferences<
              _$AppDatabase,
              $ProfilePicturesTable,
              ProfilePictureRow
            >,
          ),
          ProfilePictureRow,
          PrefetchHooks Function()
        > {
  $$ProfilePicturesTableTableManager(
    _$AppDatabase db,
    $ProfilePicturesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ProfilePicturesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ProfilePicturesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ProfilePicturesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> ownerId = const Value.absent(),
                Value<Uint8List?> bytes = const Value.absent(),
                Value<bool> isUnsent = const Value.absent(),
                Value<String?> version = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ProfilePicturesCompanion(
                ownerId: ownerId,
                bytes: bytes,
                isUnsent: isUnsent,
                version: version,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String ownerId,
                Value<Uint8List?> bytes = const Value.absent(),
                required bool isUnsent,
                Value<String?> version = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ProfilePicturesCompanion.insert(
                ownerId: ownerId,
                bytes: bytes,
                isUnsent: isUnsent,
                version: version,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ProfilePicturesTable, ProfilePictureRow>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $ProfilePicturesTable,
                    ProfilePictureRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ProfilePicturesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ProfilePicturesTable,
      ProfilePictureRow,
      $$ProfilePicturesTableFilterComposer,
      $$ProfilePicturesTableOrderingComposer,
      $$ProfilePicturesTableAnnotationComposer,
      $$ProfilePicturesTableCreateCompanionBuilder,
      $$ProfilePicturesTableUpdateCompanionBuilder,
      (
        ProfilePictureRow,
        BaseReferences<_$AppDatabase, $ProfilePicturesTable, ProfilePictureRow>,
      ),
      ProfilePictureRow,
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

  static MultiTypedResultKey<$VendorPricesTable, List<VendorPriceRow>>
  _vendorPricesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.vendorPrices,
    aliasName: 'vendors__id__vendor_prices__vendor_id',
  );

  $$VendorPricesTableProcessedTableManager get vendorPricesRefs {
    final manager = $$VendorPricesTableTableManager(
      $_db,
      $_db.vendorPrices,
    ).filter((f) => f.vendorId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_vendorPricesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$PaymentTermsTableTable, List<PaymentTermsRow>>
  _paymentTermsTableRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.paymentTermsTable,
        aliasName: 'vendors__id__payment_terms__vendor_id',
      );

  $$PaymentTermsTableTableProcessedTableManager get paymentTermsTableRefs {
    final manager = $$PaymentTermsTableTableTableManager(
      $_db,
      $_db.paymentTermsTable,
    ).filter((f) => f.vendorId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _paymentTermsTableRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$PastBillPlansTable, List<PastBillPlanRow>>
  _pastBillPlansRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.pastBillPlans,
    aliasName: 'vendors__id__past_bill_plans__vendor_id',
  );

  $$PastBillPlansTableProcessedTableManager get pastBillPlansRefs {
    final manager = $$PastBillPlansTableTableManager(
      $_db,
      $_db.pastBillPlans,
    ).filter((f) => f.vendorId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_pastBillPlansRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$VendorEntriesTable, List<VendorEntryRow>>
  _vendorEntriesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.vendorEntries,
    aliasName: 'vendors__id__vendor_entries__vendor_id',
  );

  $$VendorEntriesTableProcessedTableManager get vendorEntriesRefs {
    final manager = $$VendorEntriesTableTableManager(
      $_db,
      $_db.vendorEntries,
    ).filter((f) => f.vendorId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_vendorEntriesRefsTable($_db));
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

  Expression<bool> vendorPricesRefs(
    Expression<bool> Function($$VendorPricesTableFilterComposer f) f,
  ) {
    final $$VendorPricesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.vendorPrices,
      getReferencedColumn: (t) => t.vendorId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VendorPricesTableFilterComposer(
            $db: $db,
            $table: $db.vendorPrices,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> paymentTermsTableRefs(
    Expression<bool> Function($$PaymentTermsTableTableFilterComposer f) f,
  ) {
    final $$PaymentTermsTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.paymentTermsTable,
      getReferencedColumn: (t) => t.vendorId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PaymentTermsTableTableFilterComposer(
            $db: $db,
            $table: $db.paymentTermsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> pastBillPlansRefs(
    Expression<bool> Function($$PastBillPlansTableFilterComposer f) f,
  ) {
    final $$PastBillPlansTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.pastBillPlans,
      getReferencedColumn: (t) => t.vendorId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PastBillPlansTableFilterComposer(
            $db: $db,
            $table: $db.pastBillPlans,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> vendorEntriesRefs(
    Expression<bool> Function($$VendorEntriesTableFilterComposer f) f,
  ) {
    final $$VendorEntriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.vendorEntries,
      getReferencedColumn: (t) => t.vendorId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VendorEntriesTableFilterComposer(
            $db: $db,
            $table: $db.vendorEntries,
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

  Expression<T> vendorPricesRefs<T extends Object>(
    Expression<T> Function($$VendorPricesTableAnnotationComposer a) f,
  ) {
    final $$VendorPricesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.vendorPrices,
      getReferencedColumn: (t) => t.vendorId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VendorPricesTableAnnotationComposer(
            $db: $db,
            $table: $db.vendorPrices,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> paymentTermsTableRefs<T extends Object>(
    Expression<T> Function($$PaymentTermsTableTableAnnotationComposer a) f,
  ) {
    final $$PaymentTermsTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.paymentTermsTable,
          getReferencedColumn: (t) => t.vendorId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$PaymentTermsTableTableAnnotationComposer(
                $db: $db,
                $table: $db.paymentTermsTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> pastBillPlansRefs<T extends Object>(
    Expression<T> Function($$PastBillPlansTableAnnotationComposer a) f,
  ) {
    final $$PastBillPlansTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.pastBillPlans,
      getReferencedColumn: (t) => t.vendorId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PastBillPlansTableAnnotationComposer(
            $db: $db,
            $table: $db.pastBillPlans,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> vendorEntriesRefs<T extends Object>(
    Expression<T> Function($$VendorEntriesTableAnnotationComposer a) f,
  ) {
    final $$VendorEntriesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.vendorEntries,
      getReferencedColumn: (t) => t.vendorId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VendorEntriesTableAnnotationComposer(
            $db: $db,
            $table: $db.vendorEntries,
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
            bool vendorPricesRefs,
            bool paymentTermsTableRefs,
            bool pastBillPlansRefs,
            bool vendorEntriesRefs,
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
                vendorPricesRefs = false,
                paymentTermsTableRefs = false,
                pastBillPlansRefs = false,
                vendorEntriesRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (mealDaysRefs) db.mealDays,
                    if (mealMarksRefs) db.mealMarks,
                    if (markHistoryRefs) db.markHistory,
                    if (holidayRulesRefs) db.holidayRules,
                    if (vendorPricesRefs) db.vendorPrices,
                    if (paymentTermsTableRefs) db.paymentTermsTable,
                    if (pastBillPlansRefs) db.pastBillPlans,
                    if (vendorEntriesRefs) db.vendorEntries,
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
                      if (vendorPricesRefs)
                        await $_getPrefetchedDataByColumns<
                          VendorRow,
                          $VendorsTable,
                          VendorPriceRow,
                          $VendorPricesTable
                        >(
                          currentTable: table,
                          referencedTable: $$VendorsTableReferences
                              ._vendorPricesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$VendorsTableReferences(
                                db,
                                table,
                                p0,
                              ).vendorPricesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'vendor_id',
                          typedResults: items,
                        ),
                      if (paymentTermsTableRefs)
                        await $_getPrefetchedDataByColumns<
                          VendorRow,
                          $VendorsTable,
                          PaymentTermsRow,
                          $PaymentTermsTableTable
                        >(
                          currentTable: table,
                          referencedTable: $$VendorsTableReferences
                              ._paymentTermsTableRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$VendorsTableReferences(
                                db,
                                table,
                                p0,
                              ).paymentTermsTableRefs,
                          currentColumn: 'id',
                          referencedColumn: 'vendor_id',
                          typedResults: items,
                        ),
                      if (pastBillPlansRefs)
                        await $_getPrefetchedDataByColumns<
                          VendorRow,
                          $VendorsTable,
                          PastBillPlanRow,
                          $PastBillPlansTable
                        >(
                          currentTable: table,
                          referencedTable: $$VendorsTableReferences
                              ._pastBillPlansRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$VendorsTableReferences(
                                db,
                                table,
                                p0,
                              ).pastBillPlansRefs,
                          currentColumn: 'id',
                          referencedColumn: 'vendor_id',
                          typedResults: items,
                        ),
                      if (vendorEntriesRefs)
                        await $_getPrefetchedDataByColumns<
                          VendorRow,
                          $VendorsTable,
                          VendorEntryRow,
                          $VendorEntriesTable
                        >(
                          currentTable: table,
                          referencedTable: $$VendorsTableReferences
                              ._vendorEntriesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$VendorsTableReferences(
                                db,
                                table,
                                p0,
                              ).vendorEntriesRefs,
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
        bool vendorPricesRefs,
        bool paymentTermsTableRefs,
        bool pastBillPlansRefs,
        bool vendorEntriesRefs,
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
  Value<bool> notifiesWhenMarked,
  Value<String?> color,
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
  Value<bool> notifiesWhenMarked,
  Value<String?> color,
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

  static MultiTypedResultKey<$VendorPricesTable, List<VendorPriceRow>>
  _vendorPricesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.vendorPrices,
    aliasName: 'meals__id__vendor_prices__meal_id',
  );

  $$VendorPricesTableProcessedTableManager get vendorPricesRefs {
    final manager = $$VendorPricesTableTableManager(
      $_db,
      $_db.vendorPrices,
    ).filter((f) => f.mealId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_vendorPricesRefsTable($_db));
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

  ColumnFilters<bool> get notifiesWhenMarked => $composableBuilder(
    column: $table.notifiesWhenMarked,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get color => $composableBuilder(
    column: $table.color,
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

  Expression<bool> vendorPricesRefs(
    Expression<bool> Function($$VendorPricesTableFilterComposer f) f,
  ) {
    final $$VendorPricesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.vendorPrices,
      getReferencedColumn: (t) => t.mealId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VendorPricesTableFilterComposer(
            $db: $db,
            $table: $db.vendorPrices,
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

  ColumnOrderings<bool> get notifiesWhenMarked => $composableBuilder(
    column: $table.notifiesWhenMarked,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get color => $composableBuilder(
    column: $table.color,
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

  GeneratedColumn<bool> get notifiesWhenMarked => $composableBuilder(
    column: $table.notifiesWhenMarked,
    builder: (column) => column,
  );

  GeneratedColumn<String> get color =>
      $composableBuilder(column: $table.color, builder: (column) => column);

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

  Expression<T> vendorPricesRefs<T extends Object>(
    Expression<T> Function($$VendorPricesTableAnnotationComposer a) f,
  ) {
    final $$VendorPricesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.vendorPrices,
      getReferencedColumn: (t) => t.mealId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VendorPricesTableAnnotationComposer(
            $db: $db,
            $table: $db.vendorPrices,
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
            bool vendorPricesRefs,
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
                Value<bool> notifiesWhenMarked = const Value.absent(),
                Value<String?> color = const Value.absent(),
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
                notifiesWhenMarked: notifiesWhenMarked,
                color: color,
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
                Value<bool> notifiesWhenMarked = const Value.absent(),
                Value<String?> color = const Value.absent(),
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
                notifiesWhenMarked: notifiesWhenMarked,
                color: color,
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
                vendorPricesRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (mealDaysRefs) db.mealDays,
                    if (mealMarksRefs) db.mealMarks,
                    if (markHistoryRefs) db.markHistory,
                    if (holidayRulesRefs) db.holidayRules,
                    if (vendorPricesRefs) db.vendorPrices,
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
                      if (vendorPricesRefs)
                        await $_getPrefetchedDataByColumns<
                          MealRow,
                          $MealsTable,
                          VendorPriceRow,
                          $VendorPricesTable
                        >(
                          currentTable: table,
                          referencedTable: $$MealsTableReferences
                              ._vendorPricesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$MealsTableReferences(
                                db,
                                table,
                                p0,
                              ).vendorPricesRefs,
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
        bool vendorPricesRefs,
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
  Value<int?> pricePaise,
  Value<bool> isCharged,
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
  Value<int?> pricePaise,
  Value<bool> isCharged,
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

  ColumnFilters<int> get pricePaise => $composableBuilder(
    column: $table.pricePaise,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isCharged => $composableBuilder(
    column: $table.isCharged,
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

  ColumnOrderings<int> get pricePaise => $composableBuilder(
    column: $table.pricePaise,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isCharged => $composableBuilder(
    column: $table.isCharged,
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

  GeneratedColumn<int> get pricePaise => $composableBuilder(
    column: $table.pricePaise,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isCharged =>
      $composableBuilder(column: $table.isCharged, builder: (column) => column);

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
                Value<int?> pricePaise = const Value.absent(),
                Value<bool> isCharged = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MealMarksCompanion(
                mealId: mealId,
                date: date,
                status: status,
                vendorId: vendorId,
                halfPlates: halfPlates,
                minute: minute,
                isAutomatic: isAutomatic,
                pricePaise: pricePaise,
                isCharged: isCharged,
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
                Value<int?> pricePaise = const Value.absent(),
                Value<bool> isCharged = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MealMarksCompanion.insert(
                mealId: mealId,
                date: date,
                status: status,
                vendorId: vendorId,
                halfPlates: halfPlates,
                minute: minute,
                isAutomatic: isAutomatic,
                pricePaise: pricePaise,
                isCharged: isCharged,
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
      Value<int?> pricePaise,
      Value<bool> isCharged,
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
      Value<int?> pricePaise,
      Value<bool> isCharged,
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

  ColumnFilters<int> get pricePaise => $composableBuilder(
    column: $table.pricePaise,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isCharged => $composableBuilder(
    column: $table.isCharged,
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

  ColumnOrderings<int> get pricePaise => $composableBuilder(
    column: $table.pricePaise,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isCharged => $composableBuilder(
    column: $table.isCharged,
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

  GeneratedColumn<int> get pricePaise => $composableBuilder(
    column: $table.pricePaise,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isCharged =>
      $composableBuilder(column: $table.isCharged, builder: (column) => column);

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
                Value<int?> pricePaise = const Value.absent(),
                Value<bool> isCharged = const Value.absent(),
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
                pricePaise: pricePaise,
                isCharged: isCharged,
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
                Value<int?> pricePaise = const Value.absent(),
                Value<bool> isCharged = const Value.absent(),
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
                pricePaise: pricePaise,
                isCharged: isCharged,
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
typedef $$VendorPricesTableCreateCompanionBuilder =
    VendorPricesCompanion Function({
      required String id,
      required String vendorId,
      Value<String?> mealId,
      Value<int?> weekday,
      required DateTime startsOn,
      Value<DateTime?> endsOn,
      Value<String?> dish,
      required int pricePaise,
      Value<int> rowid,
    });
typedef $$VendorPricesTableUpdateCompanionBuilder =
    VendorPricesCompanion Function({
      Value<String> id,
      Value<String> vendorId,
      Value<String?> mealId,
      Value<int?> weekday,
      Value<DateTime> startsOn,
      Value<DateTime?> endsOn,
      Value<String?> dish,
      Value<int> pricePaise,
      Value<int> rowid,
    });

final class $$VendorPricesTableReferences
    extends BaseReferences<_$AppDatabase, $VendorPricesTable, VendorPriceRow> {
  $$VendorPricesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $VendorsTable _vendorIdTable(_$AppDatabase db) =>
      db.vendors.createAlias('vendor_prices__vendor_id__vendors__id');

  $$VendorsTableProcessedTableManager get vendorId {
    final $_column = $_itemColumn<String>('vendor_id')!;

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

  static $MealsTable _mealIdTable(_$AppDatabase db) =>
      db.meals.createAlias('vendor_prices__meal_id__meals__id');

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
}

class $$VendorPricesTableFilterComposer
    extends Composer<_$AppDatabase, $VendorPricesTable> {
  $$VendorPricesTableFilterComposer({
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

  ColumnFilters<int> get weekday => $composableBuilder(
    column: $table.weekday,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<DateTime, DateTime, String> get startsOn =>
      $composableBuilder(
        column: $table.startsOn,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnWithTypeConverterFilters<DateTime?, DateTime, String> get endsOn =>
      $composableBuilder(
        column: $table.endsOn,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<String> get dish => $composableBuilder(
    column: $table.dish,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get pricePaise => $composableBuilder(
    column: $table.pricePaise,
    builder: (column) => ColumnFilters(column),
  );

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
}

class $$VendorPricesTableOrderingComposer
    extends Composer<_$AppDatabase, $VendorPricesTable> {
  $$VendorPricesTableOrderingComposer({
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

  ColumnOrderings<int> get weekday => $composableBuilder(
    column: $table.weekday,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get startsOn => $composableBuilder(
    column: $table.startsOn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get endsOn => $composableBuilder(
    column: $table.endsOn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dish => $composableBuilder(
    column: $table.dish,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get pricePaise => $composableBuilder(
    column: $table.pricePaise,
    builder: (column) => ColumnOrderings(column),
  );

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
}

class $$VendorPricesTableAnnotationComposer
    extends Composer<_$AppDatabase, $VendorPricesTable> {
  $$VendorPricesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get weekday =>
      $composableBuilder(column: $table.weekday, builder: (column) => column);

  GeneratedColumnWithTypeConverter<DateTime, String> get startsOn =>
      $composableBuilder(column: $table.startsOn, builder: (column) => column);

  GeneratedColumnWithTypeConverter<DateTime?, String> get endsOn =>
      $composableBuilder(column: $table.endsOn, builder: (column) => column);

  GeneratedColumn<String> get dish =>
      $composableBuilder(column: $table.dish, builder: (column) => column);

  GeneratedColumn<int> get pricePaise => $composableBuilder(
    column: $table.pricePaise,
    builder: (column) => column,
  );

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
}

class $$VendorPricesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $VendorPricesTable,
          VendorPriceRow,
          $$VendorPricesTableFilterComposer,
          $$VendorPricesTableOrderingComposer,
          $$VendorPricesTableAnnotationComposer,
          $$VendorPricesTableCreateCompanionBuilder,
          $$VendorPricesTableUpdateCompanionBuilder,
          (VendorPriceRow, $$VendorPricesTableReferences),
          VendorPriceRow,
          PrefetchHooks Function({bool vendorId, bool mealId})
        > {
  $$VendorPricesTableTableManager(_$AppDatabase db, $VendorPricesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$VendorPricesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$VendorPricesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$VendorPricesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> vendorId = const Value.absent(),
                Value<String?> mealId = const Value.absent(),
                Value<int?> weekday = const Value.absent(),
                Value<DateTime> startsOn = const Value.absent(),
                Value<DateTime?> endsOn = const Value.absent(),
                Value<String?> dish = const Value.absent(),
                Value<int> pricePaise = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => VendorPricesCompanion(
                id: id,
                vendorId: vendorId,
                mealId: mealId,
                weekday: weekday,
                startsOn: startsOn,
                endsOn: endsOn,
                dish: dish,
                pricePaise: pricePaise,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String vendorId,
                Value<String?> mealId = const Value.absent(),
                Value<int?> weekday = const Value.absent(),
                required DateTime startsOn,
                Value<DateTime?> endsOn = const Value.absent(),
                Value<String?> dish = const Value.absent(),
                required int pricePaise,
                Value<int> rowid = const Value.absent(),
              }) => VendorPricesCompanion.insert(
                id: id,
                vendorId: vendorId,
                mealId: mealId,
                weekday: weekday,
                startsOn: startsOn,
                endsOn: endsOn,
                dish: dish,
                pricePaise: pricePaise,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$VendorPricesTable, VendorPriceRow>(table),
                  $$VendorPricesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({vendorId = false, mealId = false}) {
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
                    if (vendorId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.vendorId,
                        referencedTable: $$VendorPricesTableReferences
                            ._vendorIdTable(db),
                        referencedColumn: $$VendorPricesTableReferences
                            ._vendorIdTable(db)
                            .id,
                      ) as T;
                    }
                    if (mealId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.mealId,
                        referencedTable: $$VendorPricesTableReferences
                            ._mealIdTable(db),
                        referencedColumn: $$VendorPricesTableReferences
                            ._mealIdTable(db)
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

typedef $$VendorPricesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $VendorPricesTable,
      VendorPriceRow,
      $$VendorPricesTableFilterComposer,
      $$VendorPricesTableOrderingComposer,
      $$VendorPricesTableAnnotationComposer,
      $$VendorPricesTableCreateCompanionBuilder,
      $$VendorPricesTableUpdateCompanionBuilder,
      (VendorPriceRow, $$VendorPricesTableReferences),
      VendorPriceRow,
      PrefetchHooks Function({bool vendorId, bool mealId})
    >;
typedef $$PaymentTermsTableTableCreateCompanionBuilder =
    PaymentTermsTableCompanion Function({
      required String vendorId,
      required String charging,
      Value<int?> fixedPaise,
      required bool paysInAdvance,
      required String cycle,
      required DateTime billFrom,
      required int cycleDays,
      required DateTime countFrom,
      required DateTime fixedFrom,
      Value<int> rowid,
    });
typedef $$PaymentTermsTableTableUpdateCompanionBuilder =
    PaymentTermsTableCompanion Function({
      Value<String> vendorId,
      Value<String> charging,
      Value<int?> fixedPaise,
      Value<bool> paysInAdvance,
      Value<String> cycle,
      Value<DateTime> billFrom,
      Value<int> cycleDays,
      Value<DateTime> countFrom,
      Value<DateTime> fixedFrom,
      Value<int> rowid,
    });

final class $$PaymentTermsTableTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $PaymentTermsTableTable,
          PaymentTermsRow
        > {
  $$PaymentTermsTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $VendorsTable _vendorIdTable(_$AppDatabase db) =>
      db.vendors.createAlias('payment_terms__vendor_id__vendors__id');

  $$VendorsTableProcessedTableManager get vendorId {
    final $_column = $_itemColumn<String>('vendor_id')!;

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

class $$PaymentTermsTableTableFilterComposer
    extends Composer<_$AppDatabase, $PaymentTermsTableTable> {
  $$PaymentTermsTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get charging => $composableBuilder(
    column: $table.charging,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get fixedPaise => $composableBuilder(
    column: $table.fixedPaise,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get paysInAdvance => $composableBuilder(
    column: $table.paysInAdvance,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get cycle => $composableBuilder(
    column: $table.cycle,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<DateTime, DateTime, String> get billFrom =>
      $composableBuilder(
        column: $table.billFrom,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<int> get cycleDays => $composableBuilder(
    column: $table.cycleDays,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<DateTime, DateTime, String> get countFrom =>
      $composableBuilder(
        column: $table.countFrom,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnWithTypeConverterFilters<DateTime, DateTime, String> get fixedFrom =>
      $composableBuilder(
        column: $table.fixedFrom,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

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

class $$PaymentTermsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $PaymentTermsTableTable> {
  $$PaymentTermsTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get charging => $composableBuilder(
    column: $table.charging,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get fixedPaise => $composableBuilder(
    column: $table.fixedPaise,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get paysInAdvance => $composableBuilder(
    column: $table.paysInAdvance,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get cycle => $composableBuilder(
    column: $table.cycle,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get billFrom => $composableBuilder(
    column: $table.billFrom,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get cycleDays => $composableBuilder(
    column: $table.cycleDays,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get countFrom => $composableBuilder(
    column: $table.countFrom,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fixedFrom => $composableBuilder(
    column: $table.fixedFrom,
    builder: (column) => ColumnOrderings(column),
  );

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

class $$PaymentTermsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $PaymentTermsTableTable> {
  $$PaymentTermsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get charging =>
      $composableBuilder(column: $table.charging, builder: (column) => column);

  GeneratedColumn<int> get fixedPaise => $composableBuilder(
    column: $table.fixedPaise,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get paysInAdvance => $composableBuilder(
    column: $table.paysInAdvance,
    builder: (column) => column,
  );

  GeneratedColumn<String> get cycle =>
      $composableBuilder(column: $table.cycle, builder: (column) => column);

  GeneratedColumnWithTypeConverter<DateTime, String> get billFrom =>
      $composableBuilder(column: $table.billFrom, builder: (column) => column);

  GeneratedColumn<int> get cycleDays =>
      $composableBuilder(column: $table.cycleDays, builder: (column) => column);

  GeneratedColumnWithTypeConverter<DateTime, String> get countFrom =>
      $composableBuilder(column: $table.countFrom, builder: (column) => column);

  GeneratedColumnWithTypeConverter<DateTime, String> get fixedFrom =>
      $composableBuilder(column: $table.fixedFrom, builder: (column) => column);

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

class $$PaymentTermsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PaymentTermsTableTable,
          PaymentTermsRow,
          $$PaymentTermsTableTableFilterComposer,
          $$PaymentTermsTableTableOrderingComposer,
          $$PaymentTermsTableTableAnnotationComposer,
          $$PaymentTermsTableTableCreateCompanionBuilder,
          $$PaymentTermsTableTableUpdateCompanionBuilder,
          (PaymentTermsRow, $$PaymentTermsTableTableReferences),
          PaymentTermsRow,
          PrefetchHooks Function({bool vendorId})
        > {
  $$PaymentTermsTableTableTableManager(
    _$AppDatabase db,
    $PaymentTermsTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PaymentTermsTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PaymentTermsTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PaymentTermsTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> vendorId = const Value.absent(),
                Value<String> charging = const Value.absent(),
                Value<int?> fixedPaise = const Value.absent(),
                Value<bool> paysInAdvance = const Value.absent(),
                Value<String> cycle = const Value.absent(),
                Value<DateTime> billFrom = const Value.absent(),
                Value<int> cycleDays = const Value.absent(),
                Value<DateTime> countFrom = const Value.absent(),
                Value<DateTime> fixedFrom = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PaymentTermsTableCompanion(
                vendorId: vendorId,
                charging: charging,
                fixedPaise: fixedPaise,
                paysInAdvance: paysInAdvance,
                cycle: cycle,
                billFrom: billFrom,
                cycleDays: cycleDays,
                countFrom: countFrom,
                fixedFrom: fixedFrom,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String vendorId,
                required String charging,
                Value<int?> fixedPaise = const Value.absent(),
                required bool paysInAdvance,
                required String cycle,
                required DateTime billFrom,
                required int cycleDays,
                required DateTime countFrom,
                required DateTime fixedFrom,
                Value<int> rowid = const Value.absent(),
              }) => PaymentTermsTableCompanion.insert(
                vendorId: vendorId,
                charging: charging,
                fixedPaise: fixedPaise,
                paysInAdvance: paysInAdvance,
                cycle: cycle,
                billFrom: billFrom,
                cycleDays: cycleDays,
                countFrom: countFrom,
                fixedFrom: fixedFrom,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PaymentTermsTableTable, PaymentTermsRow>(table),
                  $$PaymentTermsTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({vendorId = false}) {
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
                    if (vendorId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.vendorId,
                        referencedTable: $$PaymentTermsTableTableReferences
                            ._vendorIdTable(db),
                        referencedColumn: $$PaymentTermsTableTableReferences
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

typedef $$PaymentTermsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PaymentTermsTableTable,
      PaymentTermsRow,
      $$PaymentTermsTableTableFilterComposer,
      $$PaymentTermsTableTableOrderingComposer,
      $$PaymentTermsTableTableAnnotationComposer,
      $$PaymentTermsTableTableCreateCompanionBuilder,
      $$PaymentTermsTableTableUpdateCompanionBuilder,
      (PaymentTermsRow, $$PaymentTermsTableTableReferences),
      PaymentTermsRow,
      PrefetchHooks Function({bool vendorId})
    >;
typedef $$PastBillPlansTableCreateCompanionBuilder =
    PastBillPlansCompanion Function({
      required String vendorId,
      required DateTime until,
      required String cycle,
      required DateTime billFrom,
      required int cycleDays,
      Value<int> rowid,
    });
typedef $$PastBillPlansTableUpdateCompanionBuilder =
    PastBillPlansCompanion Function({
      Value<String> vendorId,
      Value<DateTime> until,
      Value<String> cycle,
      Value<DateTime> billFrom,
      Value<int> cycleDays,
      Value<int> rowid,
    });

final class $$PastBillPlansTableReferences
    extends
        BaseReferences<_$AppDatabase, $PastBillPlansTable, PastBillPlanRow> {
  $$PastBillPlansTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $VendorsTable _vendorIdTable(_$AppDatabase db) =>
      db.vendors.createAlias('past_bill_plans__vendor_id__vendors__id');

  $$VendorsTableProcessedTableManager get vendorId {
    final $_column = $_itemColumn<String>('vendor_id')!;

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

class $$PastBillPlansTableFilterComposer
    extends Composer<_$AppDatabase, $PastBillPlansTable> {
  $$PastBillPlansTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnWithTypeConverterFilters<DateTime, DateTime, String> get until =>
      $composableBuilder(
        column: $table.until,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<String> get cycle => $composableBuilder(
    column: $table.cycle,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<DateTime, DateTime, String> get billFrom =>
      $composableBuilder(
        column: $table.billFrom,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<int> get cycleDays => $composableBuilder(
    column: $table.cycleDays,
    builder: (column) => ColumnFilters(column),
  );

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

class $$PastBillPlansTableOrderingComposer
    extends Composer<_$AppDatabase, $PastBillPlansTable> {
  $$PastBillPlansTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get until => $composableBuilder(
    column: $table.until,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get cycle => $composableBuilder(
    column: $table.cycle,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get billFrom => $composableBuilder(
    column: $table.billFrom,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get cycleDays => $composableBuilder(
    column: $table.cycleDays,
    builder: (column) => ColumnOrderings(column),
  );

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

class $$PastBillPlansTableAnnotationComposer
    extends Composer<_$AppDatabase, $PastBillPlansTable> {
  $$PastBillPlansTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumnWithTypeConverter<DateTime, String> get until =>
      $composableBuilder(column: $table.until, builder: (column) => column);

  GeneratedColumn<String> get cycle =>
      $composableBuilder(column: $table.cycle, builder: (column) => column);

  GeneratedColumnWithTypeConverter<DateTime, String> get billFrom =>
      $composableBuilder(column: $table.billFrom, builder: (column) => column);

  GeneratedColumn<int> get cycleDays =>
      $composableBuilder(column: $table.cycleDays, builder: (column) => column);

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

class $$PastBillPlansTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PastBillPlansTable,
          PastBillPlanRow,
          $$PastBillPlansTableFilterComposer,
          $$PastBillPlansTableOrderingComposer,
          $$PastBillPlansTableAnnotationComposer,
          $$PastBillPlansTableCreateCompanionBuilder,
          $$PastBillPlansTableUpdateCompanionBuilder,
          (PastBillPlanRow, $$PastBillPlansTableReferences),
          PastBillPlanRow,
          PrefetchHooks Function({bool vendorId})
        > {
  $$PastBillPlansTableTableManager(_$AppDatabase db, $PastBillPlansTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PastBillPlansTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PastBillPlansTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PastBillPlansTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> vendorId = const Value.absent(),
                Value<DateTime> until = const Value.absent(),
                Value<String> cycle = const Value.absent(),
                Value<DateTime> billFrom = const Value.absent(),
                Value<int> cycleDays = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PastBillPlansCompanion(
                vendorId: vendorId,
                until: until,
                cycle: cycle,
                billFrom: billFrom,
                cycleDays: cycleDays,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String vendorId,
                required DateTime until,
                required String cycle,
                required DateTime billFrom,
                required int cycleDays,
                Value<int> rowid = const Value.absent(),
              }) => PastBillPlansCompanion.insert(
                vendorId: vendorId,
                until: until,
                cycle: cycle,
                billFrom: billFrom,
                cycleDays: cycleDays,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PastBillPlansTable, PastBillPlanRow>(table),
                  $$PastBillPlansTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({vendorId = false}) {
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
                    if (vendorId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.vendorId,
                        referencedTable: $$PastBillPlansTableReferences
                            ._vendorIdTable(db),
                        referencedColumn: $$PastBillPlansTableReferences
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

typedef $$PastBillPlansTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PastBillPlansTable,
      PastBillPlanRow,
      $$PastBillPlansTableFilterComposer,
      $$PastBillPlansTableOrderingComposer,
      $$PastBillPlansTableAnnotationComposer,
      $$PastBillPlansTableCreateCompanionBuilder,
      $$PastBillPlansTableUpdateCompanionBuilder,
      (PastBillPlanRow, $$PastBillPlansTableReferences),
      PastBillPlanRow,
      PrefetchHooks Function({bool vendorId})
    >;
typedef $$VendorEntriesTableCreateCompanionBuilder =
    VendorEntriesCompanion Function({
      required String id,
      required String vendorId,
      required String kind,
      required int amountPaise,
      required DateTime date,
      Value<DateTime?> useFrom,
      Value<String?> note,
      Value<int> rowid,
    });
typedef $$VendorEntriesTableUpdateCompanionBuilder =
    VendorEntriesCompanion Function({
      Value<String> id,
      Value<String> vendorId,
      Value<String> kind,
      Value<int> amountPaise,
      Value<DateTime> date,
      Value<DateTime?> useFrom,
      Value<String?> note,
      Value<int> rowid,
    });

final class $$VendorEntriesTableReferences
    extends BaseReferences<_$AppDatabase, $VendorEntriesTable, VendorEntryRow> {
  $$VendorEntriesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $VendorsTable _vendorIdTable(_$AppDatabase db) =>
      db.vendors.createAlias('vendor_entries__vendor_id__vendors__id');

  $$VendorsTableProcessedTableManager get vendorId {
    final $_column = $_itemColumn<String>('vendor_id')!;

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

class $$VendorEntriesTableFilterComposer
    extends Composer<_$AppDatabase, $VendorEntriesTable> {
  $$VendorEntriesTableFilterComposer({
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

  ColumnFilters<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get amountPaise => $composableBuilder(
    column: $table.amountPaise,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<DateTime, DateTime, String> get date =>
      $composableBuilder(
        column: $table.date,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnWithTypeConverterFilters<DateTime?, DateTime, String> get useFrom =>
      $composableBuilder(
        column: $table.useFrom,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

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

class $$VendorEntriesTableOrderingComposer
    extends Composer<_$AppDatabase, $VendorEntriesTable> {
  $$VendorEntriesTableOrderingComposer({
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

  ColumnOrderings<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get amountPaise => $composableBuilder(
    column: $table.amountPaise,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get useFrom => $composableBuilder(
    column: $table.useFrom,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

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

class $$VendorEntriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $VendorEntriesTable> {
  $$VendorEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get kind =>
      $composableBuilder(column: $table.kind, builder: (column) => column);

  GeneratedColumn<int> get amountPaise => $composableBuilder(
    column: $table.amountPaise,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<DateTime, String> get date =>
      $composableBuilder(column: $table.date, builder: (column) => column);

  GeneratedColumnWithTypeConverter<DateTime?, String> get useFrom =>
      $composableBuilder(column: $table.useFrom, builder: (column) => column);

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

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

class $$VendorEntriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $VendorEntriesTable,
          VendorEntryRow,
          $$VendorEntriesTableFilterComposer,
          $$VendorEntriesTableOrderingComposer,
          $$VendorEntriesTableAnnotationComposer,
          $$VendorEntriesTableCreateCompanionBuilder,
          $$VendorEntriesTableUpdateCompanionBuilder,
          (VendorEntryRow, $$VendorEntriesTableReferences),
          VendorEntryRow,
          PrefetchHooks Function({bool vendorId})
        > {
  $$VendorEntriesTableTableManager(_$AppDatabase db, $VendorEntriesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$VendorEntriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$VendorEntriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$VendorEntriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> vendorId = const Value.absent(),
                Value<String> kind = const Value.absent(),
                Value<int> amountPaise = const Value.absent(),
                Value<DateTime> date = const Value.absent(),
                Value<DateTime?> useFrom = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => VendorEntriesCompanion(
                id: id,
                vendorId: vendorId,
                kind: kind,
                amountPaise: amountPaise,
                date: date,
                useFrom: useFrom,
                note: note,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String vendorId,
                required String kind,
                required int amountPaise,
                required DateTime date,
                Value<DateTime?> useFrom = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => VendorEntriesCompanion.insert(
                id: id,
                vendorId: vendorId,
                kind: kind,
                amountPaise: amountPaise,
                date: date,
                useFrom: useFrom,
                note: note,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$VendorEntriesTable, VendorEntryRow>(table),
                  $$VendorEntriesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({vendorId = false}) {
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
                    if (vendorId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.vendorId,
                        referencedTable: $$VendorEntriesTableReferences
                            ._vendorIdTable(db),
                        referencedColumn: $$VendorEntriesTableReferences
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

typedef $$VendorEntriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $VendorEntriesTable,
      VendorEntryRow,
      $$VendorEntriesTableFilterComposer,
      $$VendorEntriesTableOrderingComposer,
      $$VendorEntriesTableAnnotationComposer,
      $$VendorEntriesTableCreateCompanionBuilder,
      $$VendorEntriesTableUpdateCompanionBuilder,
      (VendorEntryRow, $$VendorEntriesTableReferences),
      VendorEntryRow,
      PrefetchHooks Function({bool vendorId})
    >;
typedef $$SyncAccountsTableCreateCompanionBuilder =
    SyncAccountsCompanion Function({
      required String ownerId,
      required bool isOn,
      required String frequency,
      Value<int> revision,
      Value<DateTime?> syncedAt,
      Value<DateTime?> reservedUntil,
      Value<int> rowid,
    });
typedef $$SyncAccountsTableUpdateCompanionBuilder =
    SyncAccountsCompanion Function({
      Value<String> ownerId,
      Value<bool> isOn,
      Value<String> frequency,
      Value<int> revision,
      Value<DateTime?> syncedAt,
      Value<DateTime?> reservedUntil,
      Value<int> rowid,
    });

class $$SyncAccountsTableFilterComposer
    extends Composer<_$AppDatabase, $SyncAccountsTable> {
  $$SyncAccountsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get ownerId => $composableBuilder(
    column: $table.ownerId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isOn => $composableBuilder(
    column: $table.isOn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get frequency => $composableBuilder(
    column: $table.frequency,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get revision => $composableBuilder(
    column: $table.revision,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get syncedAt => $composableBuilder(
    column: $table.syncedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get reservedUntil => $composableBuilder(
    column: $table.reservedUntil,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SyncAccountsTableOrderingComposer
    extends Composer<_$AppDatabase, $SyncAccountsTable> {
  $$SyncAccountsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get ownerId => $composableBuilder(
    column: $table.ownerId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isOn => $composableBuilder(
    column: $table.isOn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get frequency => $composableBuilder(
    column: $table.frequency,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get revision => $composableBuilder(
    column: $table.revision,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get syncedAt => $composableBuilder(
    column: $table.syncedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get reservedUntil => $composableBuilder(
    column: $table.reservedUntil,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SyncAccountsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SyncAccountsTable> {
  $$SyncAccountsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get ownerId =>
      $composableBuilder(column: $table.ownerId, builder: (column) => column);

  GeneratedColumn<bool> get isOn =>
      $composableBuilder(column: $table.isOn, builder: (column) => column);

  GeneratedColumn<String> get frequency =>
      $composableBuilder(column: $table.frequency, builder: (column) => column);

  GeneratedColumn<int> get revision =>
      $composableBuilder(column: $table.revision, builder: (column) => column);

  GeneratedColumn<DateTime> get syncedAt =>
      $composableBuilder(column: $table.syncedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get reservedUntil => $composableBuilder(
    column: $table.reservedUntil,
    builder: (column) => column,
  );
}

class $$SyncAccountsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SyncAccountsTable,
          SyncAccountRow,
          $$SyncAccountsTableFilterComposer,
          $$SyncAccountsTableOrderingComposer,
          $$SyncAccountsTableAnnotationComposer,
          $$SyncAccountsTableCreateCompanionBuilder,
          $$SyncAccountsTableUpdateCompanionBuilder,
          (
            SyncAccountRow,
            BaseReferences<_$AppDatabase, $SyncAccountsTable, SyncAccountRow>,
          ),
          SyncAccountRow,
          PrefetchHooks Function()
        > {
  $$SyncAccountsTableTableManager(_$AppDatabase db, $SyncAccountsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SyncAccountsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SyncAccountsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SyncAccountsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> ownerId = const Value.absent(),
                Value<bool> isOn = const Value.absent(),
                Value<String> frequency = const Value.absent(),
                Value<int> revision = const Value.absent(),
                Value<DateTime?> syncedAt = const Value.absent(),
                Value<DateTime?> reservedUntil = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SyncAccountsCompanion(
                ownerId: ownerId,
                isOn: isOn,
                frequency: frequency,
                revision: revision,
                syncedAt: syncedAt,
                reservedUntil: reservedUntil,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String ownerId,
                required bool isOn,
                required String frequency,
                Value<int> revision = const Value.absent(),
                Value<DateTime?> syncedAt = const Value.absent(),
                Value<DateTime?> reservedUntil = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SyncAccountsCompanion.insert(
                ownerId: ownerId,
                isOn: isOn,
                frequency: frequency,
                revision: revision,
                syncedAt: syncedAt,
                reservedUntil: reservedUntil,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SyncAccountsTable, SyncAccountRow>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $SyncAccountsTable,
                    SyncAccountRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SyncAccountsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SyncAccountsTable,
      SyncAccountRow,
      $$SyncAccountsTableFilterComposer,
      $$SyncAccountsTableOrderingComposer,
      $$SyncAccountsTableAnnotationComposer,
      $$SyncAccountsTableCreateCompanionBuilder,
      $$SyncAccountsTableUpdateCompanionBuilder,
      (
        SyncAccountRow,
        BaseReferences<_$AppDatabase, $SyncAccountsTable, SyncAccountRow>,
      ),
      SyncAccountRow,
      PrefetchHooks Function()
    >;
typedef $$SyncRowsTableCreateCompanionBuilder = SyncRowsCompanion Function({
  required String kind,
  required String key,
  required String ownerId,
  Value<int> revision,
  Value<int?> changeNumber,
  required bool isAutomatic,
  required int changedAt,
  Value<String?> error,
  Value<int> rowid,
});
typedef $$SyncRowsTableUpdateCompanionBuilder = SyncRowsCompanion Function({
  Value<String> kind,
  Value<String> key,
  Value<String> ownerId,
  Value<int> revision,
  Value<int?> changeNumber,
  Value<bool> isAutomatic,
  Value<int> changedAt,
  Value<String?> error,
  Value<int> rowid,
});

class $$SyncRowsTableFilterComposer
    extends Composer<_$AppDatabase, $SyncRowsTable> {
  $$SyncRowsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get ownerId => $composableBuilder(
    column: $table.ownerId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get revision => $composableBuilder(
    column: $table.revision,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get changeNumber => $composableBuilder(
    column: $table.changeNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isAutomatic => $composableBuilder(
    column: $table.isAutomatic,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get changedAt => $composableBuilder(
    column: $table.changedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get error => $composableBuilder(
    column: $table.error,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SyncRowsTableOrderingComposer
    extends Composer<_$AppDatabase, $SyncRowsTable> {
  $$SyncRowsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get ownerId => $composableBuilder(
    column: $table.ownerId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get revision => $composableBuilder(
    column: $table.revision,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get changeNumber => $composableBuilder(
    column: $table.changeNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isAutomatic => $composableBuilder(
    column: $table.isAutomatic,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get changedAt => $composableBuilder(
    column: $table.changedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get error => $composableBuilder(
    column: $table.error,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SyncRowsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SyncRowsTable> {
  $$SyncRowsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get kind =>
      $composableBuilder(column: $table.kind, builder: (column) => column);

  GeneratedColumn<String> get key =>
      $composableBuilder(column: $table.key, builder: (column) => column);

  GeneratedColumn<String> get ownerId =>
      $composableBuilder(column: $table.ownerId, builder: (column) => column);

  GeneratedColumn<int> get revision =>
      $composableBuilder(column: $table.revision, builder: (column) => column);

  GeneratedColumn<int> get changeNumber => $composableBuilder(
    column: $table.changeNumber,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isAutomatic => $composableBuilder(
    column: $table.isAutomatic,
    builder: (column) => column,
  );

  GeneratedColumn<int> get changedAt =>
      $composableBuilder(column: $table.changedAt, builder: (column) => column);

  GeneratedColumn<String> get error =>
      $composableBuilder(column: $table.error, builder: (column) => column);
}

class $$SyncRowsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SyncRowsTable,
          SyncRow,
          $$SyncRowsTableFilterComposer,
          $$SyncRowsTableOrderingComposer,
          $$SyncRowsTableAnnotationComposer,
          $$SyncRowsTableCreateCompanionBuilder,
          $$SyncRowsTableUpdateCompanionBuilder,
          (SyncRow, BaseReferences<_$AppDatabase, $SyncRowsTable, SyncRow>),
          SyncRow,
          PrefetchHooks Function()
        > {
  $$SyncRowsTableTableManager(_$AppDatabase db, $SyncRowsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SyncRowsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SyncRowsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SyncRowsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> kind = const Value.absent(),
                Value<String> key = const Value.absent(),
                Value<String> ownerId = const Value.absent(),
                Value<int> revision = const Value.absent(),
                Value<int?> changeNumber = const Value.absent(),
                Value<bool> isAutomatic = const Value.absent(),
                Value<int> changedAt = const Value.absent(),
                Value<String?> error = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SyncRowsCompanion(
                kind: kind,
                key: key,
                ownerId: ownerId,
                revision: revision,
                changeNumber: changeNumber,
                isAutomatic: isAutomatic,
                changedAt: changedAt,
                error: error,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String kind,
                required String key,
                required String ownerId,
                Value<int> revision = const Value.absent(),
                Value<int?> changeNumber = const Value.absent(),
                required bool isAutomatic,
                required int changedAt,
                Value<String?> error = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SyncRowsCompanion.insert(
                kind: kind,
                key: key,
                ownerId: ownerId,
                revision: revision,
                changeNumber: changeNumber,
                isAutomatic: isAutomatic,
                changedAt: changedAt,
                error: error,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SyncRowsTable, SyncRow>(table),
                  BaseReferences<_$AppDatabase, $SyncRowsTable, SyncRow>(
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

typedef $$SyncRowsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SyncRowsTable,
      SyncRow,
      $$SyncRowsTableFilterComposer,
      $$SyncRowsTableOrderingComposer,
      $$SyncRowsTableAnnotationComposer,
      $$SyncRowsTableCreateCompanionBuilder,
      $$SyncRowsTableUpdateCompanionBuilder,
      (SyncRow, BaseReferences<_$AppDatabase, $SyncRowsTable, SyncRow>),
      SyncRow,
      PrefetchHooks Function()
    >;
typedef $$SyncRunsTableCreateCompanionBuilder = SyncRunsCompanion Function({
  Value<int> id,
  required String ownerId,
  required String cause,
  required int attempt,
  required DateTime createdAt,
  Value<DateTime?> startedAt,
  Value<DateTime?> finishedAt,
  Value<int> sent,
  Value<int> received,
  Value<String?> error,
  Value<DateTime?> retryAt,
});
typedef $$SyncRunsTableUpdateCompanionBuilder = SyncRunsCompanion Function({
  Value<int> id,
  Value<String> ownerId,
  Value<String> cause,
  Value<int> attempt,
  Value<DateTime> createdAt,
  Value<DateTime?> startedAt,
  Value<DateTime?> finishedAt,
  Value<int> sent,
  Value<int> received,
  Value<String?> error,
  Value<DateTime?> retryAt,
});

class $$SyncRunsTableFilterComposer
    extends Composer<_$AppDatabase, $SyncRunsTable> {
  $$SyncRunsTableFilterComposer({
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

  ColumnFilters<String> get ownerId => $composableBuilder(
    column: $table.ownerId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get cause => $composableBuilder(
    column: $table.cause,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get attempt => $composableBuilder(
    column: $table.attempt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get startedAt => $composableBuilder(
    column: $table.startedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get finishedAt => $composableBuilder(
    column: $table.finishedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sent => $composableBuilder(
    column: $table.sent,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get received => $composableBuilder(
    column: $table.received,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get error => $composableBuilder(
    column: $table.error,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get retryAt => $composableBuilder(
    column: $table.retryAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SyncRunsTableOrderingComposer
    extends Composer<_$AppDatabase, $SyncRunsTable> {
  $$SyncRunsTableOrderingComposer({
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

  ColumnOrderings<String> get ownerId => $composableBuilder(
    column: $table.ownerId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get cause => $composableBuilder(
    column: $table.cause,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get attempt => $composableBuilder(
    column: $table.attempt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get startedAt => $composableBuilder(
    column: $table.startedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get finishedAt => $composableBuilder(
    column: $table.finishedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sent => $composableBuilder(
    column: $table.sent,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get received => $composableBuilder(
    column: $table.received,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get error => $composableBuilder(
    column: $table.error,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get retryAt => $composableBuilder(
    column: $table.retryAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SyncRunsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SyncRunsTable> {
  $$SyncRunsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get ownerId =>
      $composableBuilder(column: $table.ownerId, builder: (column) => column);

  GeneratedColumn<String> get cause =>
      $composableBuilder(column: $table.cause, builder: (column) => column);

  GeneratedColumn<int> get attempt =>
      $composableBuilder(column: $table.attempt, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get startedAt =>
      $composableBuilder(column: $table.startedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get finishedAt => $composableBuilder(
    column: $table.finishedAt,
    builder: (column) => column,
  );

  GeneratedColumn<int> get sent =>
      $composableBuilder(column: $table.sent, builder: (column) => column);

  GeneratedColumn<int> get received =>
      $composableBuilder(column: $table.received, builder: (column) => column);

  GeneratedColumn<String> get error =>
      $composableBuilder(column: $table.error, builder: (column) => column);

  GeneratedColumn<DateTime> get retryAt =>
      $composableBuilder(column: $table.retryAt, builder: (column) => column);
}

class $$SyncRunsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SyncRunsTable,
          SyncRunRow,
          $$SyncRunsTableFilterComposer,
          $$SyncRunsTableOrderingComposer,
          $$SyncRunsTableAnnotationComposer,
          $$SyncRunsTableCreateCompanionBuilder,
          $$SyncRunsTableUpdateCompanionBuilder,
          (
            SyncRunRow,
            BaseReferences<_$AppDatabase, $SyncRunsTable, SyncRunRow>,
          ),
          SyncRunRow,
          PrefetchHooks Function()
        > {
  $$SyncRunsTableTableManager(_$AppDatabase db, $SyncRunsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SyncRunsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SyncRunsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SyncRunsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> ownerId = const Value.absent(),
                Value<String> cause = const Value.absent(),
                Value<int> attempt = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime?> startedAt = const Value.absent(),
                Value<DateTime?> finishedAt = const Value.absent(),
                Value<int> sent = const Value.absent(),
                Value<int> received = const Value.absent(),
                Value<String?> error = const Value.absent(),
                Value<DateTime?> retryAt = const Value.absent(),
              }) => SyncRunsCompanion(
                id: id,
                ownerId: ownerId,
                cause: cause,
                attempt: attempt,
                createdAt: createdAt,
                startedAt: startedAt,
                finishedAt: finishedAt,
                sent: sent,
                received: received,
                error: error,
                retryAt: retryAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String ownerId,
                required String cause,
                required int attempt,
                required DateTime createdAt,
                Value<DateTime?> startedAt = const Value.absent(),
                Value<DateTime?> finishedAt = const Value.absent(),
                Value<int> sent = const Value.absent(),
                Value<int> received = const Value.absent(),
                Value<String?> error = const Value.absent(),
                Value<DateTime?> retryAt = const Value.absent(),
              }) => SyncRunsCompanion.insert(
                id: id,
                ownerId: ownerId,
                cause: cause,
                attempt: attempt,
                createdAt: createdAt,
                startedAt: startedAt,
                finishedAt: finishedAt,
                sent: sent,
                received: received,
                error: error,
                retryAt: retryAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SyncRunsTable, SyncRunRow>(table),
                  BaseReferences<_$AppDatabase, $SyncRunsTable, SyncRunRow>(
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

typedef $$SyncRunsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SyncRunsTable,
      SyncRunRow,
      $$SyncRunsTableFilterComposer,
      $$SyncRunsTableOrderingComposer,
      $$SyncRunsTableAnnotationComposer,
      $$SyncRunsTableCreateCompanionBuilder,
      $$SyncRunsTableUpdateCompanionBuilder,
      (SyncRunRow, BaseReferences<_$AppDatabase, $SyncRunsTable, SyncRunRow>),
      SyncRunRow,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$ProfilesTableTableManager get profiles =>
      $$ProfilesTableTableManager(_db, _db.profiles);
  $$ProfilePicturesTableTableManager get profilePictures =>
      $$ProfilePicturesTableTableManager(_db, _db.profilePictures);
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
  $$VendorPricesTableTableManager get vendorPrices =>
      $$VendorPricesTableTableManager(_db, _db.vendorPrices);
  $$PaymentTermsTableTableTableManager get paymentTermsTable =>
      $$PaymentTermsTableTableTableManager(_db, _db.paymentTermsTable);
  $$PastBillPlansTableTableManager get pastBillPlans =>
      $$PastBillPlansTableTableManager(_db, _db.pastBillPlans);
  $$VendorEntriesTableTableManager get vendorEntries =>
      $$VendorEntriesTableTableManager(_db, _db.vendorEntries);
  $$SyncAccountsTableTableManager get syncAccounts =>
      $$SyncAccountsTableTableManager(_db, _db.syncAccounts);
  $$SyncRowsTableTableManager get syncRows =>
      $$SyncRowsTableTableManager(_db, _db.syncRows);
  $$SyncRunsTableTableManager get syncRuns =>
      $$SyncRunsTableTableManager(_db, _db.syncRuns);
}
