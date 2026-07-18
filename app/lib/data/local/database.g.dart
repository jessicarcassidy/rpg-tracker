// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// ignore_for_file: type=lint
class $CharactersTable extends Characters
    with TableInfo<$CharactersTable, Character> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CharactersTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _syncStatusMeta = const VerificationMeta(
    'syncStatus',
  );
  @override
  late final GeneratedColumn<int> syncStatus = GeneratedColumn<int>(
    'sync_status',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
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
  @override
  late final GeneratedColumnWithTypeConverter<StatBlock, String> baseStats =
      GeneratedColumn<String>(
        'base_stats',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<StatBlock>($CharactersTable.$converterbaseStats);
  static const VerificationMeta _currentTierMeta = const VerificationMeta(
    'currentTier',
  );
  @override
  late final GeneratedColumn<int> currentTier = GeneratedColumn<int>(
    'current_tier',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _levelMeta = const VerificationMeta('level');
  @override
  late final GeneratedColumn<int> level = GeneratedColumn<int>(
    'level',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _classIdMeta = const VerificationMeta(
    'classId',
  );
  @override
  late final GeneratedColumn<String> classId = GeneratedColumn<String>(
    'class_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<CharacterType, String> type =
      GeneratedColumn<String>(
        'type',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('normal'),
      ).withConverter<CharacterType>($CharactersTable.$convertertype);
  @override
  late final GeneratedColumnWithTypeConverter<List<String>, String> titleIds =
      GeneratedColumn<String>(
        'title_ids',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('[]'),
      ).withConverter<List<String>>($CharactersTable.$convertertitleIds);
  @override
  late final GeneratedColumnWithTypeConverter<List<String>, String>
  equippedItems = GeneratedColumn<String>(
    'equipped_items',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  ).withConverter<List<String>>($CharactersTable.$converterequippedItems);
  @override
  late final GeneratedColumnWithTypeConverter<List<AssignedAbility>, String>
  abilities = GeneratedColumn<String>(
    'abilities',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  ).withConverter<List<AssignedAbility>>($CharactersTable.$converterabilities);
  static const VerificationMeta _speciesIdMeta = const VerificationMeta(
    'speciesId',
  );
  @override
  late final GeneratedColumn<String> speciesId = GeneratedColumn<String>(
    'species_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<Demographics, String>
  demographics = GeneratedColumn<String>(
    'demographics',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('{}'),
  ).withConverter<Demographics>($CharactersTable.$converterdemographics);
  @override
  late final GeneratedColumnWithTypeConverter<List<LootEntry>, String> loot =
      GeneratedColumn<String>(
        'loot',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('[]'),
      ).withConverter<List<LootEntry>>($CharactersTable.$converterloot);
  @override
  late final GeneratedColumnWithTypeConverter<List<HomeHistoryEntry>, String>
  homeHistory =
      GeneratedColumn<String>(
        'home_history',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('[]'),
      ).withConverter<List<HomeHistoryEntry>>(
        $CharactersTable.$converterhomeHistory,
      );
  @override
  late final GeneratedColumnWithTypeConverter<List<PlaceEvent>, String> places =
      GeneratedColumn<String>(
        'places',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('[]'),
      ).withConverter<List<PlaceEvent>>($CharactersTable.$converterplaces);
  static const VerificationMeta _introducedBookIdMeta = const VerificationMeta(
    'introducedBookId',
  );
  @override
  late final GeneratedColumn<String> introducedBookId = GeneratedColumn<String>(
    'introduced_book_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _introducedChapterMeta = const VerificationMeta(
    'introducedChapter',
  );
  @override
  late final GeneratedColumn<String> introducedChapter =
      GeneratedColumn<String>(
        'introduced_chapter',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  @override
  late final GeneratedColumnWithTypeConverter<WritingStyle?, String>
  writingStyle = GeneratedColumn<String>(
    'writing_style',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  ).withConverter<WritingStyle?>($CharactersTable.$converterwritingStylen);
  @override
  List<GeneratedColumn> get $columns => [
    id,
    createdAt,
    updatedAt,
    syncStatus,
    name,
    baseStats,
    currentTier,
    level,
    classId,
    type,
    titleIds,
    equippedItems,
    abilities,
    speciesId,
    demographics,
    loot,
    homeHistory,
    places,
    introducedBookId,
    introducedChapter,
    writingStyle,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'characters';
  @override
  VerificationContext validateIntegrity(
    Insertable<Character> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('sync_status')) {
      context.handle(
        _syncStatusMeta,
        syncStatus.isAcceptableOrUnknown(data['sync_status']!, _syncStatusMeta),
      );
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('current_tier')) {
      context.handle(
        _currentTierMeta,
        currentTier.isAcceptableOrUnknown(
          data['current_tier']!,
          _currentTierMeta,
        ),
      );
    }
    if (data.containsKey('level')) {
      context.handle(
        _levelMeta,
        level.isAcceptableOrUnknown(data['level']!, _levelMeta),
      );
    }
    if (data.containsKey('class_id')) {
      context.handle(
        _classIdMeta,
        classId.isAcceptableOrUnknown(data['class_id']!, _classIdMeta),
      );
    } else if (isInserting) {
      context.missing(_classIdMeta);
    }
    if (data.containsKey('species_id')) {
      context.handle(
        _speciesIdMeta,
        speciesId.isAcceptableOrUnknown(data['species_id']!, _speciesIdMeta),
      );
    }
    if (data.containsKey('introduced_book_id')) {
      context.handle(
        _introducedBookIdMeta,
        introducedBookId.isAcceptableOrUnknown(
          data['introduced_book_id']!,
          _introducedBookIdMeta,
        ),
      );
    }
    if (data.containsKey('introduced_chapter')) {
      context.handle(
        _introducedChapterMeta,
        introducedChapter.isAcceptableOrUnknown(
          data['introduced_chapter']!,
          _introducedChapterMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Character map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Character(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
      syncStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sync_status'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      baseStats: $CharactersTable.$converterbaseStats.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}base_stats'],
        )!,
      ),
      currentTier: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}current_tier'],
      )!,
      level: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}level'],
      )!,
      classId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}class_id'],
      )!,
      type: $CharactersTable.$convertertype.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}type'],
        )!,
      ),
      titleIds: $CharactersTable.$convertertitleIds.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}title_ids'],
        )!,
      ),
      equippedItems: $CharactersTable.$converterequippedItems.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}equipped_items'],
        )!,
      ),
      abilities: $CharactersTable.$converterabilities.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}abilities'],
        )!,
      ),
      speciesId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}species_id'],
      ),
      demographics: $CharactersTable.$converterdemographics.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}demographics'],
        )!,
      ),
      loot: $CharactersTable.$converterloot.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}loot'],
        )!,
      ),
      homeHistory: $CharactersTable.$converterhomeHistory.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}home_history'],
        )!,
      ),
      places: $CharactersTable.$converterplaces.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}places'],
        )!,
      ),
      introducedBookId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}introduced_book_id'],
      ),
      introducedChapter: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}introduced_chapter'],
      ),
      writingStyle: $CharactersTable.$converterwritingStylen.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}writing_style'],
        ),
      ),
    );
  }

  @override
  $CharactersTable createAlias(String alias) {
    return $CharactersTable(attachedDatabase, alias);
  }

  static TypeConverter<StatBlock, String> $converterbaseStats =
      const StatBlockConverter();
  static JsonTypeConverter2<CharacterType, String, String> $convertertype =
      const EnumNameConverter<CharacterType>(CharacterType.values);
  static TypeConverter<List<String>, String> $convertertitleIds =
      const StringListConverter();
  static TypeConverter<List<String>, String> $converterequippedItems =
      const StringListConverter();
  static TypeConverter<List<AssignedAbility>, String> $converterabilities =
      const AssignedAbilityListConverter();
  static TypeConverter<Demographics, String> $converterdemographics =
      const DemographicsConverter();
  static TypeConverter<List<LootEntry>, String> $converterloot =
      const LootListConverter();
  static TypeConverter<List<HomeHistoryEntry>, String> $converterhomeHistory =
      const HomeHistoryConverter();
  static TypeConverter<List<PlaceEvent>, String> $converterplaces =
      const PlaceListConverter();
  static TypeConverter<WritingStyle, String> $converterwritingStyle =
      const WritingStyleConverter();
  static TypeConverter<WritingStyle?, String?> $converterwritingStylen =
      NullAwareTypeConverter.wrap($converterwritingStyle);
}

class Character extends DataClass implements Insertable<Character> {
  final String id;
  final int createdAt;
  final int updatedAt;
  final int syncStatus;
  final String name;
  final StatBlock baseStats;
  final int currentTier;
  final int level;
  final String classId;
  final CharacterType type;
  final List<String> titleIds;
  final List<String> equippedItems;
  final List<AssignedAbility> abilities;
  final String? speciesId;
  final Demographics demographics;
  final List<LootEntry> loot;
  final List<HomeHistoryEntry> homeHistory;
  final List<PlaceEvent> places;
  final String? introducedBookId;
  final String? introducedChapter;
  final WritingStyle? writingStyle;
  const Character({
    required this.id,
    required this.createdAt,
    required this.updatedAt,
    required this.syncStatus,
    required this.name,
    required this.baseStats,
    required this.currentTier,
    required this.level,
    required this.classId,
    required this.type,
    required this.titleIds,
    required this.equippedItems,
    required this.abilities,
    this.speciesId,
    required this.demographics,
    required this.loot,
    required this.homeHistory,
    required this.places,
    this.introducedBookId,
    this.introducedChapter,
    this.writingStyle,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    map['sync_status'] = Variable<int>(syncStatus);
    map['name'] = Variable<String>(name);
    {
      map['base_stats'] = Variable<String>(
        $CharactersTable.$converterbaseStats.toSql(baseStats),
      );
    }
    map['current_tier'] = Variable<int>(currentTier);
    map['level'] = Variable<int>(level);
    map['class_id'] = Variable<String>(classId);
    {
      map['type'] = Variable<String>(
        $CharactersTable.$convertertype.toSql(type),
      );
    }
    {
      map['title_ids'] = Variable<String>(
        $CharactersTable.$convertertitleIds.toSql(titleIds),
      );
    }
    {
      map['equipped_items'] = Variable<String>(
        $CharactersTable.$converterequippedItems.toSql(equippedItems),
      );
    }
    {
      map['abilities'] = Variable<String>(
        $CharactersTable.$converterabilities.toSql(abilities),
      );
    }
    if (!nullToAbsent || speciesId != null) {
      map['species_id'] = Variable<String>(speciesId);
    }
    {
      map['demographics'] = Variable<String>(
        $CharactersTable.$converterdemographics.toSql(demographics),
      );
    }
    {
      map['loot'] = Variable<String>(
        $CharactersTable.$converterloot.toSql(loot),
      );
    }
    {
      map['home_history'] = Variable<String>(
        $CharactersTable.$converterhomeHistory.toSql(homeHistory),
      );
    }
    {
      map['places'] = Variable<String>(
        $CharactersTable.$converterplaces.toSql(places),
      );
    }
    if (!nullToAbsent || introducedBookId != null) {
      map['introduced_book_id'] = Variable<String>(introducedBookId);
    }
    if (!nullToAbsent || introducedChapter != null) {
      map['introduced_chapter'] = Variable<String>(introducedChapter);
    }
    if (!nullToAbsent || writingStyle != null) {
      map['writing_style'] = Variable<String>(
        $CharactersTable.$converterwritingStylen.toSql(writingStyle),
      );
    }
    return map;
  }

  CharactersCompanion toCompanion(bool nullToAbsent) {
    return CharactersCompanion(
      id: Value(id),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      syncStatus: Value(syncStatus),
      name: Value(name),
      baseStats: Value(baseStats),
      currentTier: Value(currentTier),
      level: Value(level),
      classId: Value(classId),
      type: Value(type),
      titleIds: Value(titleIds),
      equippedItems: Value(equippedItems),
      abilities: Value(abilities),
      speciesId: speciesId == null && nullToAbsent
          ? const Value.absent()
          : Value(speciesId),
      demographics: Value(demographics),
      loot: Value(loot),
      homeHistory: Value(homeHistory),
      places: Value(places),
      introducedBookId: introducedBookId == null && nullToAbsent
          ? const Value.absent()
          : Value(introducedBookId),
      introducedChapter: introducedChapter == null && nullToAbsent
          ? const Value.absent()
          : Value(introducedChapter),
      writingStyle: writingStyle == null && nullToAbsent
          ? const Value.absent()
          : Value(writingStyle),
    );
  }

  factory Character.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Character(
      id: serializer.fromJson<String>(json['id']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
      syncStatus: serializer.fromJson<int>(json['syncStatus']),
      name: serializer.fromJson<String>(json['name']),
      baseStats: serializer.fromJson<StatBlock>(json['baseStats']),
      currentTier: serializer.fromJson<int>(json['currentTier']),
      level: serializer.fromJson<int>(json['level']),
      classId: serializer.fromJson<String>(json['classId']),
      type: $CharactersTable.$convertertype.fromJson(
        serializer.fromJson<String>(json['type']),
      ),
      titleIds: serializer.fromJson<List<String>>(json['titleIds']),
      equippedItems: serializer.fromJson<List<String>>(json['equippedItems']),
      abilities: serializer.fromJson<List<AssignedAbility>>(json['abilities']),
      speciesId: serializer.fromJson<String?>(json['speciesId']),
      demographics: serializer.fromJson<Demographics>(json['demographics']),
      loot: serializer.fromJson<List<LootEntry>>(json['loot']),
      homeHistory: serializer.fromJson<List<HomeHistoryEntry>>(
        json['homeHistory'],
      ),
      places: serializer.fromJson<List<PlaceEvent>>(json['places']),
      introducedBookId: serializer.fromJson<String?>(json['introducedBookId']),
      introducedChapter: serializer.fromJson<String?>(
        json['introducedChapter'],
      ),
      writingStyle: serializer.fromJson<WritingStyle?>(json['writingStyle']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'createdAt': serializer.toJson<int>(createdAt),
      'updatedAt': serializer.toJson<int>(updatedAt),
      'syncStatus': serializer.toJson<int>(syncStatus),
      'name': serializer.toJson<String>(name),
      'baseStats': serializer.toJson<StatBlock>(baseStats),
      'currentTier': serializer.toJson<int>(currentTier),
      'level': serializer.toJson<int>(level),
      'classId': serializer.toJson<String>(classId),
      'type': serializer.toJson<String>(
        $CharactersTable.$convertertype.toJson(type),
      ),
      'titleIds': serializer.toJson<List<String>>(titleIds),
      'equippedItems': serializer.toJson<List<String>>(equippedItems),
      'abilities': serializer.toJson<List<AssignedAbility>>(abilities),
      'speciesId': serializer.toJson<String?>(speciesId),
      'demographics': serializer.toJson<Demographics>(demographics),
      'loot': serializer.toJson<List<LootEntry>>(loot),
      'homeHistory': serializer.toJson<List<HomeHistoryEntry>>(homeHistory),
      'places': serializer.toJson<List<PlaceEvent>>(places),
      'introducedBookId': serializer.toJson<String?>(introducedBookId),
      'introducedChapter': serializer.toJson<String?>(introducedChapter),
      'writingStyle': serializer.toJson<WritingStyle?>(writingStyle),
    };
  }

  Character copyWith({
    String? id,
    int? createdAt,
    int? updatedAt,
    int? syncStatus,
    String? name,
    StatBlock? baseStats,
    int? currentTier,
    int? level,
    String? classId,
    CharacterType? type,
    List<String>? titleIds,
    List<String>? equippedItems,
    List<AssignedAbility>? abilities,
    Value<String?> speciesId = const Value.absent(),
    Demographics? demographics,
    List<LootEntry>? loot,
    List<HomeHistoryEntry>? homeHistory,
    List<PlaceEvent>? places,
    Value<String?> introducedBookId = const Value.absent(),
    Value<String?> introducedChapter = const Value.absent(),
    Value<WritingStyle?> writingStyle = const Value.absent(),
  }) => Character(
    id: id ?? this.id,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    syncStatus: syncStatus ?? this.syncStatus,
    name: name ?? this.name,
    baseStats: baseStats ?? this.baseStats,
    currentTier: currentTier ?? this.currentTier,
    level: level ?? this.level,
    classId: classId ?? this.classId,
    type: type ?? this.type,
    titleIds: titleIds ?? this.titleIds,
    equippedItems: equippedItems ?? this.equippedItems,
    abilities: abilities ?? this.abilities,
    speciesId: speciesId.present ? speciesId.value : this.speciesId,
    demographics: demographics ?? this.demographics,
    loot: loot ?? this.loot,
    homeHistory: homeHistory ?? this.homeHistory,
    places: places ?? this.places,
    introducedBookId: introducedBookId.present
        ? introducedBookId.value
        : this.introducedBookId,
    introducedChapter: introducedChapter.present
        ? introducedChapter.value
        : this.introducedChapter,
    writingStyle: writingStyle.present ? writingStyle.value : this.writingStyle,
  );
  Character copyWithCompanion(CharactersCompanion data) {
    return Character(
      id: data.id.present ? data.id.value : this.id,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      syncStatus: data.syncStatus.present
          ? data.syncStatus.value
          : this.syncStatus,
      name: data.name.present ? data.name.value : this.name,
      baseStats: data.baseStats.present ? data.baseStats.value : this.baseStats,
      currentTier: data.currentTier.present
          ? data.currentTier.value
          : this.currentTier,
      level: data.level.present ? data.level.value : this.level,
      classId: data.classId.present ? data.classId.value : this.classId,
      type: data.type.present ? data.type.value : this.type,
      titleIds: data.titleIds.present ? data.titleIds.value : this.titleIds,
      equippedItems: data.equippedItems.present
          ? data.equippedItems.value
          : this.equippedItems,
      abilities: data.abilities.present ? data.abilities.value : this.abilities,
      speciesId: data.speciesId.present ? data.speciesId.value : this.speciesId,
      demographics: data.demographics.present
          ? data.demographics.value
          : this.demographics,
      loot: data.loot.present ? data.loot.value : this.loot,
      homeHistory: data.homeHistory.present
          ? data.homeHistory.value
          : this.homeHistory,
      places: data.places.present ? data.places.value : this.places,
      introducedBookId: data.introducedBookId.present
          ? data.introducedBookId.value
          : this.introducedBookId,
      introducedChapter: data.introducedChapter.present
          ? data.introducedChapter.value
          : this.introducedChapter,
      writingStyle: data.writingStyle.present
          ? data.writingStyle.value
          : this.writingStyle,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Character(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('name: $name, ')
          ..write('baseStats: $baseStats, ')
          ..write('currentTier: $currentTier, ')
          ..write('level: $level, ')
          ..write('classId: $classId, ')
          ..write('type: $type, ')
          ..write('titleIds: $titleIds, ')
          ..write('equippedItems: $equippedItems, ')
          ..write('abilities: $abilities, ')
          ..write('speciesId: $speciesId, ')
          ..write('demographics: $demographics, ')
          ..write('loot: $loot, ')
          ..write('homeHistory: $homeHistory, ')
          ..write('places: $places, ')
          ..write('introducedBookId: $introducedBookId, ')
          ..write('introducedChapter: $introducedChapter, ')
          ..write('writingStyle: $writingStyle')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    id,
    createdAt,
    updatedAt,
    syncStatus,
    name,
    baseStats,
    currentTier,
    level,
    classId,
    type,
    titleIds,
    equippedItems,
    abilities,
    speciesId,
    demographics,
    loot,
    homeHistory,
    places,
    introducedBookId,
    introducedChapter,
    writingStyle,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Character &&
          other.id == this.id &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.syncStatus == this.syncStatus &&
          other.name == this.name &&
          other.baseStats == this.baseStats &&
          other.currentTier == this.currentTier &&
          other.level == this.level &&
          other.classId == this.classId &&
          other.type == this.type &&
          other.titleIds == this.titleIds &&
          other.equippedItems == this.equippedItems &&
          other.abilities == this.abilities &&
          other.speciesId == this.speciesId &&
          other.demographics == this.demographics &&
          other.loot == this.loot &&
          other.homeHistory == this.homeHistory &&
          other.places == this.places &&
          other.introducedBookId == this.introducedBookId &&
          other.introducedChapter == this.introducedChapter &&
          other.writingStyle == this.writingStyle);
}

class CharactersCompanion extends UpdateCompanion<Character> {
  final Value<String> id;
  final Value<int> createdAt;
  final Value<int> updatedAt;
  final Value<int> syncStatus;
  final Value<String> name;
  final Value<StatBlock> baseStats;
  final Value<int> currentTier;
  final Value<int> level;
  final Value<String> classId;
  final Value<CharacterType> type;
  final Value<List<String>> titleIds;
  final Value<List<String>> equippedItems;
  final Value<List<AssignedAbility>> abilities;
  final Value<String?> speciesId;
  final Value<Demographics> demographics;
  final Value<List<LootEntry>> loot;
  final Value<List<HomeHistoryEntry>> homeHistory;
  final Value<List<PlaceEvent>> places;
  final Value<String?> introducedBookId;
  final Value<String?> introducedChapter;
  final Value<WritingStyle?> writingStyle;
  final Value<int> rowid;
  const CharactersCompanion({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.name = const Value.absent(),
    this.baseStats = const Value.absent(),
    this.currentTier = const Value.absent(),
    this.level = const Value.absent(),
    this.classId = const Value.absent(),
    this.type = const Value.absent(),
    this.titleIds = const Value.absent(),
    this.equippedItems = const Value.absent(),
    this.abilities = const Value.absent(),
    this.speciesId = const Value.absent(),
    this.demographics = const Value.absent(),
    this.loot = const Value.absent(),
    this.homeHistory = const Value.absent(),
    this.places = const Value.absent(),
    this.introducedBookId = const Value.absent(),
    this.introducedChapter = const Value.absent(),
    this.writingStyle = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CharactersCompanion.insert({
    required String id,
    required int createdAt,
    required int updatedAt,
    this.syncStatus = const Value.absent(),
    required String name,
    required StatBlock baseStats,
    this.currentTier = const Value.absent(),
    this.level = const Value.absent(),
    required String classId,
    this.type = const Value.absent(),
    this.titleIds = const Value.absent(),
    this.equippedItems = const Value.absent(),
    this.abilities = const Value.absent(),
    this.speciesId = const Value.absent(),
    this.demographics = const Value.absent(),
    this.loot = const Value.absent(),
    this.homeHistory = const Value.absent(),
    this.places = const Value.absent(),
    this.introducedBookId = const Value.absent(),
    this.introducedChapter = const Value.absent(),
    this.writingStyle = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt),
       name = Value(name),
       baseStats = Value(baseStats),
       classId = Value(classId);
  static Insertable<Character> custom({
    Expression<String>? id,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<int>? syncStatus,
    Expression<String>? name,
    Expression<String>? baseStats,
    Expression<int>? currentTier,
    Expression<int>? level,
    Expression<String>? classId,
    Expression<String>? type,
    Expression<String>? titleIds,
    Expression<String>? equippedItems,
    Expression<String>? abilities,
    Expression<String>? speciesId,
    Expression<String>? demographics,
    Expression<String>? loot,
    Expression<String>? homeHistory,
    Expression<String>? places,
    Expression<String>? introducedBookId,
    Expression<String>? introducedChapter,
    Expression<String>? writingStyle,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (name != null) 'name': name,
      if (baseStats != null) 'base_stats': baseStats,
      if (currentTier != null) 'current_tier': currentTier,
      if (level != null) 'level': level,
      if (classId != null) 'class_id': classId,
      if (type != null) 'type': type,
      if (titleIds != null) 'title_ids': titleIds,
      if (equippedItems != null) 'equipped_items': equippedItems,
      if (abilities != null) 'abilities': abilities,
      if (speciesId != null) 'species_id': speciesId,
      if (demographics != null) 'demographics': demographics,
      if (loot != null) 'loot': loot,
      if (homeHistory != null) 'home_history': homeHistory,
      if (places != null) 'places': places,
      if (introducedBookId != null) 'introduced_book_id': introducedBookId,
      if (introducedChapter != null) 'introduced_chapter': introducedChapter,
      if (writingStyle != null) 'writing_style': writingStyle,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CharactersCompanion copyWith({
    Value<String>? id,
    Value<int>? createdAt,
    Value<int>? updatedAt,
    Value<int>? syncStatus,
    Value<String>? name,
    Value<StatBlock>? baseStats,
    Value<int>? currentTier,
    Value<int>? level,
    Value<String>? classId,
    Value<CharacterType>? type,
    Value<List<String>>? titleIds,
    Value<List<String>>? equippedItems,
    Value<List<AssignedAbility>>? abilities,
    Value<String?>? speciesId,
    Value<Demographics>? demographics,
    Value<List<LootEntry>>? loot,
    Value<List<HomeHistoryEntry>>? homeHistory,
    Value<List<PlaceEvent>>? places,
    Value<String?>? introducedBookId,
    Value<String?>? introducedChapter,
    Value<WritingStyle?>? writingStyle,
    Value<int>? rowid,
  }) {
    return CharactersCompanion(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      syncStatus: syncStatus ?? this.syncStatus,
      name: name ?? this.name,
      baseStats: baseStats ?? this.baseStats,
      currentTier: currentTier ?? this.currentTier,
      level: level ?? this.level,
      classId: classId ?? this.classId,
      type: type ?? this.type,
      titleIds: titleIds ?? this.titleIds,
      equippedItems: equippedItems ?? this.equippedItems,
      abilities: abilities ?? this.abilities,
      speciesId: speciesId ?? this.speciesId,
      demographics: demographics ?? this.demographics,
      loot: loot ?? this.loot,
      homeHistory: homeHistory ?? this.homeHistory,
      places: places ?? this.places,
      introducedBookId: introducedBookId ?? this.introducedBookId,
      introducedChapter: introducedChapter ?? this.introducedChapter,
      writingStyle: writingStyle ?? this.writingStyle,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<int>(syncStatus.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (baseStats.present) {
      map['base_stats'] = Variable<String>(
        $CharactersTable.$converterbaseStats.toSql(baseStats.value),
      );
    }
    if (currentTier.present) {
      map['current_tier'] = Variable<int>(currentTier.value);
    }
    if (level.present) {
      map['level'] = Variable<int>(level.value);
    }
    if (classId.present) {
      map['class_id'] = Variable<String>(classId.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(
        $CharactersTable.$convertertype.toSql(type.value),
      );
    }
    if (titleIds.present) {
      map['title_ids'] = Variable<String>(
        $CharactersTable.$convertertitleIds.toSql(titleIds.value),
      );
    }
    if (equippedItems.present) {
      map['equipped_items'] = Variable<String>(
        $CharactersTable.$converterequippedItems.toSql(equippedItems.value),
      );
    }
    if (abilities.present) {
      map['abilities'] = Variable<String>(
        $CharactersTable.$converterabilities.toSql(abilities.value),
      );
    }
    if (speciesId.present) {
      map['species_id'] = Variable<String>(speciesId.value);
    }
    if (demographics.present) {
      map['demographics'] = Variable<String>(
        $CharactersTable.$converterdemographics.toSql(demographics.value),
      );
    }
    if (loot.present) {
      map['loot'] = Variable<String>(
        $CharactersTable.$converterloot.toSql(loot.value),
      );
    }
    if (homeHistory.present) {
      map['home_history'] = Variable<String>(
        $CharactersTable.$converterhomeHistory.toSql(homeHistory.value),
      );
    }
    if (places.present) {
      map['places'] = Variable<String>(
        $CharactersTable.$converterplaces.toSql(places.value),
      );
    }
    if (introducedBookId.present) {
      map['introduced_book_id'] = Variable<String>(introducedBookId.value);
    }
    if (introducedChapter.present) {
      map['introduced_chapter'] = Variable<String>(introducedChapter.value);
    }
    if (writingStyle.present) {
      map['writing_style'] = Variable<String>(
        $CharactersTable.$converterwritingStylen.toSql(writingStyle.value),
      );
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CharactersCompanion(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('name: $name, ')
          ..write('baseStats: $baseStats, ')
          ..write('currentTier: $currentTier, ')
          ..write('level: $level, ')
          ..write('classId: $classId, ')
          ..write('type: $type, ')
          ..write('titleIds: $titleIds, ')
          ..write('equippedItems: $equippedItems, ')
          ..write('abilities: $abilities, ')
          ..write('speciesId: $speciesId, ')
          ..write('demographics: $demographics, ')
          ..write('loot: $loot, ')
          ..write('homeHistory: $homeHistory, ')
          ..write('places: $places, ')
          ..write('introducedBookId: $introducedBookId, ')
          ..write('introducedChapter: $introducedChapter, ')
          ..write('writingStyle: $writingStyle, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ClassesTable extends Classes with TableInfo<$ClassesTable, RpgClass> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ClassesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _syncStatusMeta = const VerificationMeta(
    'syncStatus',
  );
  @override
  late final GeneratedColumn<int> syncStatus = GeneratedColumn<int>(
    'sync_status',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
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
  @override
  late final GeneratedColumnWithTypeConverter<StatBlock, String> statGrowth =
      GeneratedColumn<String>(
        'stat_growth',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<StatBlock>($ClassesTable.$converterstatGrowth);
  static const VerificationMeta _rarityIdMeta = const VerificationMeta(
    'rarityId',
  );
  @override
  late final GeneratedColumn<String> rarityId = GeneratedColumn<String>(
    'rarity_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    createdAt,
    updatedAt,
    syncStatus,
    name,
    statGrowth,
    rarityId,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'classes';
  @override
  VerificationContext validateIntegrity(
    Insertable<RpgClass> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('sync_status')) {
      context.handle(
        _syncStatusMeta,
        syncStatus.isAcceptableOrUnknown(data['sync_status']!, _syncStatusMeta),
      );
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('rarity_id')) {
      context.handle(
        _rarityIdMeta,
        rarityId.isAcceptableOrUnknown(data['rarity_id']!, _rarityIdMeta),
      );
    } else if (isInserting) {
      context.missing(_rarityIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  RpgClass map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RpgClass(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
      syncStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sync_status'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      statGrowth: $ClassesTable.$converterstatGrowth.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}stat_growth'],
        )!,
      ),
      rarityId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}rarity_id'],
      )!,
    );
  }

  @override
  $ClassesTable createAlias(String alias) {
    return $ClassesTable(attachedDatabase, alias);
  }

  static TypeConverter<StatBlock, String> $converterstatGrowth =
      const StatBlockConverter();
}

class RpgClass extends DataClass implements Insertable<RpgClass> {
  final String id;
  final int createdAt;
  final int updatedAt;
  final int syncStatus;
  final String name;
  final StatBlock statGrowth;
  final String rarityId;
  const RpgClass({
    required this.id,
    required this.createdAt,
    required this.updatedAt,
    required this.syncStatus,
    required this.name,
    required this.statGrowth,
    required this.rarityId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    map['sync_status'] = Variable<int>(syncStatus);
    map['name'] = Variable<String>(name);
    {
      map['stat_growth'] = Variable<String>(
        $ClassesTable.$converterstatGrowth.toSql(statGrowth),
      );
    }
    map['rarity_id'] = Variable<String>(rarityId);
    return map;
  }

  ClassesCompanion toCompanion(bool nullToAbsent) {
    return ClassesCompanion(
      id: Value(id),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      syncStatus: Value(syncStatus),
      name: Value(name),
      statGrowth: Value(statGrowth),
      rarityId: Value(rarityId),
    );
  }

  factory RpgClass.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RpgClass(
      id: serializer.fromJson<String>(json['id']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
      syncStatus: serializer.fromJson<int>(json['syncStatus']),
      name: serializer.fromJson<String>(json['name']),
      statGrowth: serializer.fromJson<StatBlock>(json['statGrowth']),
      rarityId: serializer.fromJson<String>(json['rarityId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'createdAt': serializer.toJson<int>(createdAt),
      'updatedAt': serializer.toJson<int>(updatedAt),
      'syncStatus': serializer.toJson<int>(syncStatus),
      'name': serializer.toJson<String>(name),
      'statGrowth': serializer.toJson<StatBlock>(statGrowth),
      'rarityId': serializer.toJson<String>(rarityId),
    };
  }

  RpgClass copyWith({
    String? id,
    int? createdAt,
    int? updatedAt,
    int? syncStatus,
    String? name,
    StatBlock? statGrowth,
    String? rarityId,
  }) => RpgClass(
    id: id ?? this.id,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    syncStatus: syncStatus ?? this.syncStatus,
    name: name ?? this.name,
    statGrowth: statGrowth ?? this.statGrowth,
    rarityId: rarityId ?? this.rarityId,
  );
  RpgClass copyWithCompanion(ClassesCompanion data) {
    return RpgClass(
      id: data.id.present ? data.id.value : this.id,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      syncStatus: data.syncStatus.present
          ? data.syncStatus.value
          : this.syncStatus,
      name: data.name.present ? data.name.value : this.name,
      statGrowth: data.statGrowth.present
          ? data.statGrowth.value
          : this.statGrowth,
      rarityId: data.rarityId.present ? data.rarityId.value : this.rarityId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RpgClass(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('name: $name, ')
          ..write('statGrowth: $statGrowth, ')
          ..write('rarityId: $rarityId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    createdAt,
    updatedAt,
    syncStatus,
    name,
    statGrowth,
    rarityId,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RpgClass &&
          other.id == this.id &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.syncStatus == this.syncStatus &&
          other.name == this.name &&
          other.statGrowth == this.statGrowth &&
          other.rarityId == this.rarityId);
}

class ClassesCompanion extends UpdateCompanion<RpgClass> {
  final Value<String> id;
  final Value<int> createdAt;
  final Value<int> updatedAt;
  final Value<int> syncStatus;
  final Value<String> name;
  final Value<StatBlock> statGrowth;
  final Value<String> rarityId;
  final Value<int> rowid;
  const ClassesCompanion({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.name = const Value.absent(),
    this.statGrowth = const Value.absent(),
    this.rarityId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ClassesCompanion.insert({
    required String id,
    required int createdAt,
    required int updatedAt,
    this.syncStatus = const Value.absent(),
    required String name,
    required StatBlock statGrowth,
    required String rarityId,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt),
       name = Value(name),
       statGrowth = Value(statGrowth),
       rarityId = Value(rarityId);
  static Insertable<RpgClass> custom({
    Expression<String>? id,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<int>? syncStatus,
    Expression<String>? name,
    Expression<String>? statGrowth,
    Expression<String>? rarityId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (name != null) 'name': name,
      if (statGrowth != null) 'stat_growth': statGrowth,
      if (rarityId != null) 'rarity_id': rarityId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ClassesCompanion copyWith({
    Value<String>? id,
    Value<int>? createdAt,
    Value<int>? updatedAt,
    Value<int>? syncStatus,
    Value<String>? name,
    Value<StatBlock>? statGrowth,
    Value<String>? rarityId,
    Value<int>? rowid,
  }) {
    return ClassesCompanion(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      syncStatus: syncStatus ?? this.syncStatus,
      name: name ?? this.name,
      statGrowth: statGrowth ?? this.statGrowth,
      rarityId: rarityId ?? this.rarityId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<int>(syncStatus.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (statGrowth.present) {
      map['stat_growth'] = Variable<String>(
        $ClassesTable.$converterstatGrowth.toSql(statGrowth.value),
      );
    }
    if (rarityId.present) {
      map['rarity_id'] = Variable<String>(rarityId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ClassesCompanion(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('name: $name, ')
          ..write('statGrowth: $statGrowth, ')
          ..write('rarityId: $rarityId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $TitlesTable extends Titles with TableInfo<$TitlesTable, Title> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TitlesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _syncStatusMeta = const VerificationMeta(
    'syncStatus',
  );
  @override
  late final GeneratedColumn<int> syncStatus = GeneratedColumn<int>(
    'sync_status',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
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
  @override
  late final GeneratedColumnWithTypeConverter<Map<String, double>, String>
  percentModifiers = GeneratedColumn<String>(
    'percent_modifiers',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('{}'),
  ).withConverter<Map<String, double>>($TitlesTable.$converterpercentModifiers);
  @override
  late final GeneratedColumnWithTypeConverter<Map<String, double>, String>
  flatModifiers = GeneratedColumn<String>(
    'flat_modifiers',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('{}'),
  ).withConverter<Map<String, double>>($TitlesTable.$converterflatModifiers);
  @override
  List<GeneratedColumn> get $columns => [
    id,
    createdAt,
    updatedAt,
    syncStatus,
    name,
    percentModifiers,
    flatModifiers,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'titles';
  @override
  VerificationContext validateIntegrity(
    Insertable<Title> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('sync_status')) {
      context.handle(
        _syncStatusMeta,
        syncStatus.isAcceptableOrUnknown(data['sync_status']!, _syncStatusMeta),
      );
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Title map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Title(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
      syncStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sync_status'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      percentModifiers: $TitlesTable.$converterpercentModifiers.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}percent_modifiers'],
        )!,
      ),
      flatModifiers: $TitlesTable.$converterflatModifiers.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}flat_modifiers'],
        )!,
      ),
    );
  }

  @override
  $TitlesTable createAlias(String alias) {
    return $TitlesTable(attachedDatabase, alias);
  }

  static TypeConverter<Map<String, double>, String> $converterpercentModifiers =
      const StatMapConverter();
  static TypeConverter<Map<String, double>, String> $converterflatModifiers =
      const StatMapConverter();
}

class Title extends DataClass implements Insertable<Title> {
  final String id;
  final int createdAt;
  final int updatedAt;
  final int syncStatus;
  final String name;
  final Map<String, double> percentModifiers;
  final Map<String, double> flatModifiers;
  const Title({
    required this.id,
    required this.createdAt,
    required this.updatedAt,
    required this.syncStatus,
    required this.name,
    required this.percentModifiers,
    required this.flatModifiers,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    map['sync_status'] = Variable<int>(syncStatus);
    map['name'] = Variable<String>(name);
    {
      map['percent_modifiers'] = Variable<String>(
        $TitlesTable.$converterpercentModifiers.toSql(percentModifiers),
      );
    }
    {
      map['flat_modifiers'] = Variable<String>(
        $TitlesTable.$converterflatModifiers.toSql(flatModifiers),
      );
    }
    return map;
  }

  TitlesCompanion toCompanion(bool nullToAbsent) {
    return TitlesCompanion(
      id: Value(id),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      syncStatus: Value(syncStatus),
      name: Value(name),
      percentModifiers: Value(percentModifiers),
      flatModifiers: Value(flatModifiers),
    );
  }

  factory Title.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Title(
      id: serializer.fromJson<String>(json['id']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
      syncStatus: serializer.fromJson<int>(json['syncStatus']),
      name: serializer.fromJson<String>(json['name']),
      percentModifiers: serializer.fromJson<Map<String, double>>(
        json['percentModifiers'],
      ),
      flatModifiers: serializer.fromJson<Map<String, double>>(
        json['flatModifiers'],
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'createdAt': serializer.toJson<int>(createdAt),
      'updatedAt': serializer.toJson<int>(updatedAt),
      'syncStatus': serializer.toJson<int>(syncStatus),
      'name': serializer.toJson<String>(name),
      'percentModifiers': serializer.toJson<Map<String, double>>(
        percentModifiers,
      ),
      'flatModifiers': serializer.toJson<Map<String, double>>(flatModifiers),
    };
  }

  Title copyWith({
    String? id,
    int? createdAt,
    int? updatedAt,
    int? syncStatus,
    String? name,
    Map<String, double>? percentModifiers,
    Map<String, double>? flatModifiers,
  }) => Title(
    id: id ?? this.id,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    syncStatus: syncStatus ?? this.syncStatus,
    name: name ?? this.name,
    percentModifiers: percentModifiers ?? this.percentModifiers,
    flatModifiers: flatModifiers ?? this.flatModifiers,
  );
  Title copyWithCompanion(TitlesCompanion data) {
    return Title(
      id: data.id.present ? data.id.value : this.id,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      syncStatus: data.syncStatus.present
          ? data.syncStatus.value
          : this.syncStatus,
      name: data.name.present ? data.name.value : this.name,
      percentModifiers: data.percentModifiers.present
          ? data.percentModifiers.value
          : this.percentModifiers,
      flatModifiers: data.flatModifiers.present
          ? data.flatModifiers.value
          : this.flatModifiers,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Title(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('name: $name, ')
          ..write('percentModifiers: $percentModifiers, ')
          ..write('flatModifiers: $flatModifiers')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    createdAt,
    updatedAt,
    syncStatus,
    name,
    percentModifiers,
    flatModifiers,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Title &&
          other.id == this.id &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.syncStatus == this.syncStatus &&
          other.name == this.name &&
          other.percentModifiers == this.percentModifiers &&
          other.flatModifiers == this.flatModifiers);
}

class TitlesCompanion extends UpdateCompanion<Title> {
  final Value<String> id;
  final Value<int> createdAt;
  final Value<int> updatedAt;
  final Value<int> syncStatus;
  final Value<String> name;
  final Value<Map<String, double>> percentModifiers;
  final Value<Map<String, double>> flatModifiers;
  final Value<int> rowid;
  const TitlesCompanion({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.name = const Value.absent(),
    this.percentModifiers = const Value.absent(),
    this.flatModifiers = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TitlesCompanion.insert({
    required String id,
    required int createdAt,
    required int updatedAt,
    this.syncStatus = const Value.absent(),
    required String name,
    this.percentModifiers = const Value.absent(),
    this.flatModifiers = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt),
       name = Value(name);
  static Insertable<Title> custom({
    Expression<String>? id,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<int>? syncStatus,
    Expression<String>? name,
    Expression<String>? percentModifiers,
    Expression<String>? flatModifiers,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (name != null) 'name': name,
      if (percentModifiers != null) 'percent_modifiers': percentModifiers,
      if (flatModifiers != null) 'flat_modifiers': flatModifiers,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TitlesCompanion copyWith({
    Value<String>? id,
    Value<int>? createdAt,
    Value<int>? updatedAt,
    Value<int>? syncStatus,
    Value<String>? name,
    Value<Map<String, double>>? percentModifiers,
    Value<Map<String, double>>? flatModifiers,
    Value<int>? rowid,
  }) {
    return TitlesCompanion(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      syncStatus: syncStatus ?? this.syncStatus,
      name: name ?? this.name,
      percentModifiers: percentModifiers ?? this.percentModifiers,
      flatModifiers: flatModifiers ?? this.flatModifiers,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<int>(syncStatus.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (percentModifiers.present) {
      map['percent_modifiers'] = Variable<String>(
        $TitlesTable.$converterpercentModifiers.toSql(percentModifiers.value),
      );
    }
    if (flatModifiers.present) {
      map['flat_modifiers'] = Variable<String>(
        $TitlesTable.$converterflatModifiers.toSql(flatModifiers.value),
      );
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TitlesCompanion(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('name: $name, ')
          ..write('percentModifiers: $percentModifiers, ')
          ..write('flatModifiers: $flatModifiers, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ItemsTable extends Items with TableInfo<$ItemsTable, Item> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ItemsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _syncStatusMeta = const VerificationMeta(
    'syncStatus',
  );
  @override
  late final GeneratedColumn<int> syncStatus = GeneratedColumn<int>(
    'sync_status',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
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
  static const VerificationMeta _itemTypeIdMeta = const VerificationMeta(
    'itemTypeId',
  );
  @override
  late final GeneratedColumn<String> itemTypeId = GeneratedColumn<String>(
    'item_type_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<List<String>, String>
  itemTypeTags = GeneratedColumn<String>(
    'item_type_tags',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  ).withConverter<List<String>>($ItemsTable.$converteritemTypeTags);
  static const VerificationMeta _materialIdMeta = const VerificationMeta(
    'materialId',
  );
  @override
  late final GeneratedColumn<String> materialId = GeneratedColumn<String>(
    'material_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _rarityIdMeta = const VerificationMeta(
    'rarityId',
  );
  @override
  late final GeneratedColumn<String> rarityId = GeneratedColumn<String>(
    'rarity_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<Map<String, double>, String>
  flatBonuses = GeneratedColumn<String>(
    'flat_bonuses',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('{}'),
  ).withConverter<Map<String, double>>($ItemsTable.$converterflatBonuses);
  @override
  late final GeneratedColumnWithTypeConverter<Map<String, double>, String>
  percentBonuses = GeneratedColumn<String>(
    'percent_bonuses',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('{}'),
  ).withConverter<Map<String, double>>($ItemsTable.$converterpercentBonuses);
  @override
  late final GeneratedColumnWithTypeConverter<DurationVal?, String> duration =
      GeneratedColumn<String>(
        'duration',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      ).withConverter<DurationVal?>($ItemsTable.$converterdurationn);
  static const VerificationMeta _effectNoteMeta = const VerificationMeta(
    'effectNote',
  );
  @override
  late final GeneratedColumn<String> effectNote = GeneratedColumn<String>(
    'effect_note',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<BookRef?, String> introducedIn =
      GeneratedColumn<String>(
        'introduced_in',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      ).withConverter<BookRef?>($ItemsTable.$converterintroducedInn);
  @override
  List<GeneratedColumn> get $columns => [
    id,
    createdAt,
    updatedAt,
    syncStatus,
    name,
    itemTypeId,
    itemTypeTags,
    materialId,
    rarityId,
    flatBonuses,
    percentBonuses,
    duration,
    effectNote,
    description,
    introducedIn,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'items';
  @override
  VerificationContext validateIntegrity(
    Insertable<Item> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('sync_status')) {
      context.handle(
        _syncStatusMeta,
        syncStatus.isAcceptableOrUnknown(data['sync_status']!, _syncStatusMeta),
      );
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('item_type_id')) {
      context.handle(
        _itemTypeIdMeta,
        itemTypeId.isAcceptableOrUnknown(
          data['item_type_id']!,
          _itemTypeIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_itemTypeIdMeta);
    }
    if (data.containsKey('material_id')) {
      context.handle(
        _materialIdMeta,
        materialId.isAcceptableOrUnknown(data['material_id']!, _materialIdMeta),
      );
    }
    if (data.containsKey('rarity_id')) {
      context.handle(
        _rarityIdMeta,
        rarityId.isAcceptableOrUnknown(data['rarity_id']!, _rarityIdMeta),
      );
    }
    if (data.containsKey('effect_note')) {
      context.handle(
        _effectNoteMeta,
        effectNote.isAcceptableOrUnknown(data['effect_note']!, _effectNoteMeta),
      );
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Item map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Item(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
      syncStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sync_status'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      itemTypeId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}item_type_id'],
      )!,
      itemTypeTags: $ItemsTable.$converteritemTypeTags.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}item_type_tags'],
        )!,
      ),
      materialId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}material_id'],
      ),
      rarityId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}rarity_id'],
      ),
      flatBonuses: $ItemsTable.$converterflatBonuses.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}flat_bonuses'],
        )!,
      ),
      percentBonuses: $ItemsTable.$converterpercentBonuses.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}percent_bonuses'],
        )!,
      ),
      duration: $ItemsTable.$converterdurationn.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}duration'],
        ),
      ),
      effectNote: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}effect_note'],
      ),
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      ),
      introducedIn: $ItemsTable.$converterintroducedInn.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}introduced_in'],
        ),
      ),
    );
  }

  @override
  $ItemsTable createAlias(String alias) {
    return $ItemsTable(attachedDatabase, alias);
  }

  static TypeConverter<List<String>, String> $converteritemTypeTags =
      const StringListConverter();
  static TypeConverter<Map<String, double>, String> $converterflatBonuses =
      const StatMapConverter();
  static TypeConverter<Map<String, double>, String> $converterpercentBonuses =
      const StatMapConverter();
  static TypeConverter<DurationVal, String> $converterduration =
      const DurationValConverter();
  static TypeConverter<DurationVal?, String?> $converterdurationn =
      NullAwareTypeConverter.wrap($converterduration);
  static TypeConverter<BookRef, String> $converterintroducedIn =
      const BookRefConverter();
  static TypeConverter<BookRef?, String?> $converterintroducedInn =
      NullAwareTypeConverter.wrap($converterintroducedIn);
}

class Item extends DataClass implements Insertable<Item> {
  final String id;
  final int createdAt;
  final int updatedAt;
  final int syncStatus;
  final String name;
  final String itemTypeId;
  final List<String> itemTypeTags;
  final String? materialId;
  final String? rarityId;
  final Map<String, double> flatBonuses;
  final Map<String, double> percentBonuses;
  final DurationVal? duration;
  final String? effectNote;
  final String? description;
  final BookRef? introducedIn;
  const Item({
    required this.id,
    required this.createdAt,
    required this.updatedAt,
    required this.syncStatus,
    required this.name,
    required this.itemTypeId,
    required this.itemTypeTags,
    this.materialId,
    this.rarityId,
    required this.flatBonuses,
    required this.percentBonuses,
    this.duration,
    this.effectNote,
    this.description,
    this.introducedIn,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    map['sync_status'] = Variable<int>(syncStatus);
    map['name'] = Variable<String>(name);
    map['item_type_id'] = Variable<String>(itemTypeId);
    {
      map['item_type_tags'] = Variable<String>(
        $ItemsTable.$converteritemTypeTags.toSql(itemTypeTags),
      );
    }
    if (!nullToAbsent || materialId != null) {
      map['material_id'] = Variable<String>(materialId);
    }
    if (!nullToAbsent || rarityId != null) {
      map['rarity_id'] = Variable<String>(rarityId);
    }
    {
      map['flat_bonuses'] = Variable<String>(
        $ItemsTable.$converterflatBonuses.toSql(flatBonuses),
      );
    }
    {
      map['percent_bonuses'] = Variable<String>(
        $ItemsTable.$converterpercentBonuses.toSql(percentBonuses),
      );
    }
    if (!nullToAbsent || duration != null) {
      map['duration'] = Variable<String>(
        $ItemsTable.$converterdurationn.toSql(duration),
      );
    }
    if (!nullToAbsent || effectNote != null) {
      map['effect_note'] = Variable<String>(effectNote);
    }
    if (!nullToAbsent || description != null) {
      map['description'] = Variable<String>(description);
    }
    if (!nullToAbsent || introducedIn != null) {
      map['introduced_in'] = Variable<String>(
        $ItemsTable.$converterintroducedInn.toSql(introducedIn),
      );
    }
    return map;
  }

  ItemsCompanion toCompanion(bool nullToAbsent) {
    return ItemsCompanion(
      id: Value(id),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      syncStatus: Value(syncStatus),
      name: Value(name),
      itemTypeId: Value(itemTypeId),
      itemTypeTags: Value(itemTypeTags),
      materialId: materialId == null && nullToAbsent
          ? const Value.absent()
          : Value(materialId),
      rarityId: rarityId == null && nullToAbsent
          ? const Value.absent()
          : Value(rarityId),
      flatBonuses: Value(flatBonuses),
      percentBonuses: Value(percentBonuses),
      duration: duration == null && nullToAbsent
          ? const Value.absent()
          : Value(duration),
      effectNote: effectNote == null && nullToAbsent
          ? const Value.absent()
          : Value(effectNote),
      description: description == null && nullToAbsent
          ? const Value.absent()
          : Value(description),
      introducedIn: introducedIn == null && nullToAbsent
          ? const Value.absent()
          : Value(introducedIn),
    );
  }

  factory Item.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Item(
      id: serializer.fromJson<String>(json['id']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
      syncStatus: serializer.fromJson<int>(json['syncStatus']),
      name: serializer.fromJson<String>(json['name']),
      itemTypeId: serializer.fromJson<String>(json['itemTypeId']),
      itemTypeTags: serializer.fromJson<List<String>>(json['itemTypeTags']),
      materialId: serializer.fromJson<String?>(json['materialId']),
      rarityId: serializer.fromJson<String?>(json['rarityId']),
      flatBonuses: serializer.fromJson<Map<String, double>>(
        json['flatBonuses'],
      ),
      percentBonuses: serializer.fromJson<Map<String, double>>(
        json['percentBonuses'],
      ),
      duration: serializer.fromJson<DurationVal?>(json['duration']),
      effectNote: serializer.fromJson<String?>(json['effectNote']),
      description: serializer.fromJson<String?>(json['description']),
      introducedIn: serializer.fromJson<BookRef?>(json['introducedIn']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'createdAt': serializer.toJson<int>(createdAt),
      'updatedAt': serializer.toJson<int>(updatedAt),
      'syncStatus': serializer.toJson<int>(syncStatus),
      'name': serializer.toJson<String>(name),
      'itemTypeId': serializer.toJson<String>(itemTypeId),
      'itemTypeTags': serializer.toJson<List<String>>(itemTypeTags),
      'materialId': serializer.toJson<String?>(materialId),
      'rarityId': serializer.toJson<String?>(rarityId),
      'flatBonuses': serializer.toJson<Map<String, double>>(flatBonuses),
      'percentBonuses': serializer.toJson<Map<String, double>>(percentBonuses),
      'duration': serializer.toJson<DurationVal?>(duration),
      'effectNote': serializer.toJson<String?>(effectNote),
      'description': serializer.toJson<String?>(description),
      'introducedIn': serializer.toJson<BookRef?>(introducedIn),
    };
  }

  Item copyWith({
    String? id,
    int? createdAt,
    int? updatedAt,
    int? syncStatus,
    String? name,
    String? itemTypeId,
    List<String>? itemTypeTags,
    Value<String?> materialId = const Value.absent(),
    Value<String?> rarityId = const Value.absent(),
    Map<String, double>? flatBonuses,
    Map<String, double>? percentBonuses,
    Value<DurationVal?> duration = const Value.absent(),
    Value<String?> effectNote = const Value.absent(),
    Value<String?> description = const Value.absent(),
    Value<BookRef?> introducedIn = const Value.absent(),
  }) => Item(
    id: id ?? this.id,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    syncStatus: syncStatus ?? this.syncStatus,
    name: name ?? this.name,
    itemTypeId: itemTypeId ?? this.itemTypeId,
    itemTypeTags: itemTypeTags ?? this.itemTypeTags,
    materialId: materialId.present ? materialId.value : this.materialId,
    rarityId: rarityId.present ? rarityId.value : this.rarityId,
    flatBonuses: flatBonuses ?? this.flatBonuses,
    percentBonuses: percentBonuses ?? this.percentBonuses,
    duration: duration.present ? duration.value : this.duration,
    effectNote: effectNote.present ? effectNote.value : this.effectNote,
    description: description.present ? description.value : this.description,
    introducedIn: introducedIn.present ? introducedIn.value : this.introducedIn,
  );
  Item copyWithCompanion(ItemsCompanion data) {
    return Item(
      id: data.id.present ? data.id.value : this.id,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      syncStatus: data.syncStatus.present
          ? data.syncStatus.value
          : this.syncStatus,
      name: data.name.present ? data.name.value : this.name,
      itemTypeId: data.itemTypeId.present
          ? data.itemTypeId.value
          : this.itemTypeId,
      itemTypeTags: data.itemTypeTags.present
          ? data.itemTypeTags.value
          : this.itemTypeTags,
      materialId: data.materialId.present
          ? data.materialId.value
          : this.materialId,
      rarityId: data.rarityId.present ? data.rarityId.value : this.rarityId,
      flatBonuses: data.flatBonuses.present
          ? data.flatBonuses.value
          : this.flatBonuses,
      percentBonuses: data.percentBonuses.present
          ? data.percentBonuses.value
          : this.percentBonuses,
      duration: data.duration.present ? data.duration.value : this.duration,
      effectNote: data.effectNote.present
          ? data.effectNote.value
          : this.effectNote,
      description: data.description.present
          ? data.description.value
          : this.description,
      introducedIn: data.introducedIn.present
          ? data.introducedIn.value
          : this.introducedIn,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Item(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('name: $name, ')
          ..write('itemTypeId: $itemTypeId, ')
          ..write('itemTypeTags: $itemTypeTags, ')
          ..write('materialId: $materialId, ')
          ..write('rarityId: $rarityId, ')
          ..write('flatBonuses: $flatBonuses, ')
          ..write('percentBonuses: $percentBonuses, ')
          ..write('duration: $duration, ')
          ..write('effectNote: $effectNote, ')
          ..write('description: $description, ')
          ..write('introducedIn: $introducedIn')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    createdAt,
    updatedAt,
    syncStatus,
    name,
    itemTypeId,
    itemTypeTags,
    materialId,
    rarityId,
    flatBonuses,
    percentBonuses,
    duration,
    effectNote,
    description,
    introducedIn,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Item &&
          other.id == this.id &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.syncStatus == this.syncStatus &&
          other.name == this.name &&
          other.itemTypeId == this.itemTypeId &&
          other.itemTypeTags == this.itemTypeTags &&
          other.materialId == this.materialId &&
          other.rarityId == this.rarityId &&
          other.flatBonuses == this.flatBonuses &&
          other.percentBonuses == this.percentBonuses &&
          other.duration == this.duration &&
          other.effectNote == this.effectNote &&
          other.description == this.description &&
          other.introducedIn == this.introducedIn);
}

class ItemsCompanion extends UpdateCompanion<Item> {
  final Value<String> id;
  final Value<int> createdAt;
  final Value<int> updatedAt;
  final Value<int> syncStatus;
  final Value<String> name;
  final Value<String> itemTypeId;
  final Value<List<String>> itemTypeTags;
  final Value<String?> materialId;
  final Value<String?> rarityId;
  final Value<Map<String, double>> flatBonuses;
  final Value<Map<String, double>> percentBonuses;
  final Value<DurationVal?> duration;
  final Value<String?> effectNote;
  final Value<String?> description;
  final Value<BookRef?> introducedIn;
  final Value<int> rowid;
  const ItemsCompanion({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.name = const Value.absent(),
    this.itemTypeId = const Value.absent(),
    this.itemTypeTags = const Value.absent(),
    this.materialId = const Value.absent(),
    this.rarityId = const Value.absent(),
    this.flatBonuses = const Value.absent(),
    this.percentBonuses = const Value.absent(),
    this.duration = const Value.absent(),
    this.effectNote = const Value.absent(),
    this.description = const Value.absent(),
    this.introducedIn = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ItemsCompanion.insert({
    required String id,
    required int createdAt,
    required int updatedAt,
    this.syncStatus = const Value.absent(),
    required String name,
    required String itemTypeId,
    this.itemTypeTags = const Value.absent(),
    this.materialId = const Value.absent(),
    this.rarityId = const Value.absent(),
    this.flatBonuses = const Value.absent(),
    this.percentBonuses = const Value.absent(),
    this.duration = const Value.absent(),
    this.effectNote = const Value.absent(),
    this.description = const Value.absent(),
    this.introducedIn = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt),
       name = Value(name),
       itemTypeId = Value(itemTypeId);
  static Insertable<Item> custom({
    Expression<String>? id,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<int>? syncStatus,
    Expression<String>? name,
    Expression<String>? itemTypeId,
    Expression<String>? itemTypeTags,
    Expression<String>? materialId,
    Expression<String>? rarityId,
    Expression<String>? flatBonuses,
    Expression<String>? percentBonuses,
    Expression<String>? duration,
    Expression<String>? effectNote,
    Expression<String>? description,
    Expression<String>? introducedIn,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (name != null) 'name': name,
      if (itemTypeId != null) 'item_type_id': itemTypeId,
      if (itemTypeTags != null) 'item_type_tags': itemTypeTags,
      if (materialId != null) 'material_id': materialId,
      if (rarityId != null) 'rarity_id': rarityId,
      if (flatBonuses != null) 'flat_bonuses': flatBonuses,
      if (percentBonuses != null) 'percent_bonuses': percentBonuses,
      if (duration != null) 'duration': duration,
      if (effectNote != null) 'effect_note': effectNote,
      if (description != null) 'description': description,
      if (introducedIn != null) 'introduced_in': introducedIn,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ItemsCompanion copyWith({
    Value<String>? id,
    Value<int>? createdAt,
    Value<int>? updatedAt,
    Value<int>? syncStatus,
    Value<String>? name,
    Value<String>? itemTypeId,
    Value<List<String>>? itemTypeTags,
    Value<String?>? materialId,
    Value<String?>? rarityId,
    Value<Map<String, double>>? flatBonuses,
    Value<Map<String, double>>? percentBonuses,
    Value<DurationVal?>? duration,
    Value<String?>? effectNote,
    Value<String?>? description,
    Value<BookRef?>? introducedIn,
    Value<int>? rowid,
  }) {
    return ItemsCompanion(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      syncStatus: syncStatus ?? this.syncStatus,
      name: name ?? this.name,
      itemTypeId: itemTypeId ?? this.itemTypeId,
      itemTypeTags: itemTypeTags ?? this.itemTypeTags,
      materialId: materialId ?? this.materialId,
      rarityId: rarityId ?? this.rarityId,
      flatBonuses: flatBonuses ?? this.flatBonuses,
      percentBonuses: percentBonuses ?? this.percentBonuses,
      duration: duration ?? this.duration,
      effectNote: effectNote ?? this.effectNote,
      description: description ?? this.description,
      introducedIn: introducedIn ?? this.introducedIn,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<int>(syncStatus.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (itemTypeId.present) {
      map['item_type_id'] = Variable<String>(itemTypeId.value);
    }
    if (itemTypeTags.present) {
      map['item_type_tags'] = Variable<String>(
        $ItemsTable.$converteritemTypeTags.toSql(itemTypeTags.value),
      );
    }
    if (materialId.present) {
      map['material_id'] = Variable<String>(materialId.value);
    }
    if (rarityId.present) {
      map['rarity_id'] = Variable<String>(rarityId.value);
    }
    if (flatBonuses.present) {
      map['flat_bonuses'] = Variable<String>(
        $ItemsTable.$converterflatBonuses.toSql(flatBonuses.value),
      );
    }
    if (percentBonuses.present) {
      map['percent_bonuses'] = Variable<String>(
        $ItemsTable.$converterpercentBonuses.toSql(percentBonuses.value),
      );
    }
    if (duration.present) {
      map['duration'] = Variable<String>(
        $ItemsTable.$converterdurationn.toSql(duration.value),
      );
    }
    if (effectNote.present) {
      map['effect_note'] = Variable<String>(effectNote.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (introducedIn.present) {
      map['introduced_in'] = Variable<String>(
        $ItemsTable.$converterintroducedInn.toSql(introducedIn.value),
      );
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ItemsCompanion(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('name: $name, ')
          ..write('itemTypeId: $itemTypeId, ')
          ..write('itemTypeTags: $itemTypeTags, ')
          ..write('materialId: $materialId, ')
          ..write('rarityId: $rarityId, ')
          ..write('flatBonuses: $flatBonuses, ')
          ..write('percentBonuses: $percentBonuses, ')
          ..write('duration: $duration, ')
          ..write('effectNote: $effectNote, ')
          ..write('description: $description, ')
          ..write('introducedIn: $introducedIn, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AbilitiesTable extends Abilities
    with TableInfo<$AbilitiesTable, Ability> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AbilitiesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _syncStatusMeta = const VerificationMeta(
    'syncStatus',
  );
  @override
  late final GeneratedColumn<int> syncStatus = GeneratedColumn<int>(
    'sync_status',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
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
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<AbilityType, String> type =
      GeneratedColumn<String>(
        'type',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<AbilityType>($AbilitiesTable.$convertertype);
  @override
  late final GeneratedColumnWithTypeConverter<Activation, String> activation =
      GeneratedColumn<String>(
        'activation',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('active'),
      ).withConverter<Activation>($AbilitiesTable.$converteractivation);
  static const VerificationMeta _toggleableMeta = const VerificationMeta(
    'toggleable',
  );
  @override
  late final GeneratedColumn<bool> toggleable = GeneratedColumn<bool>(
    'toggleable',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("toggleable" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  late final GeneratedColumnWithTypeConverter<MechanicSubtype?, String>
  mechanicSubtype = GeneratedColumn<String>(
    'mechanic_subtype',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  ).withConverter<MechanicSubtype?>($AbilitiesTable.$convertermechanicSubtypen);
  @override
  late final GeneratedColumnWithTypeConverter<AbilityRequirements, String>
  baseRequirements =
      GeneratedColumn<String>(
        'base_requirements',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('{}'),
      ).withConverter<AbilityRequirements>(
        $AbilitiesTable.$converterbaseRequirements,
      );
  @override
  late final GeneratedColumnWithTypeConverter<List<String>, String> classIds =
      GeneratedColumn<String>(
        'class_ids',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('[]'),
      ).withConverter<List<String>>($AbilitiesTable.$converterclassIds);
  @override
  List<GeneratedColumn> get $columns => [
    id,
    createdAt,
    updatedAt,
    syncStatus,
    name,
    description,
    type,
    activation,
    toggleable,
    mechanicSubtype,
    baseRequirements,
    classIds,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'abilities';
  @override
  VerificationContext validateIntegrity(
    Insertable<Ability> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('sync_status')) {
      context.handle(
        _syncStatusMeta,
        syncStatus.isAcceptableOrUnknown(data['sync_status']!, _syncStatusMeta),
      );
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    }
    if (data.containsKey('toggleable')) {
      context.handle(
        _toggleableMeta,
        toggleable.isAcceptableOrUnknown(data['toggleable']!, _toggleableMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Ability map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Ability(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
      syncStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sync_status'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      ),
      type: $AbilitiesTable.$convertertype.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}type'],
        )!,
      ),
      activation: $AbilitiesTable.$converteractivation.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}activation'],
        )!,
      ),
      toggleable: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}toggleable'],
      )!,
      mechanicSubtype: $AbilitiesTable.$convertermechanicSubtypen.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}mechanic_subtype'],
        ),
      ),
      baseRequirements: $AbilitiesTable.$converterbaseRequirements.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}base_requirements'],
        )!,
      ),
      classIds: $AbilitiesTable.$converterclassIds.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}class_ids'],
        )!,
      ),
    );
  }

  @override
  $AbilitiesTable createAlias(String alias) {
    return $AbilitiesTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<AbilityType, String, String> $convertertype =
      const EnumNameConverter<AbilityType>(AbilityType.values);
  static JsonTypeConverter2<Activation, String, String> $converteractivation =
      const EnumNameConverter<Activation>(Activation.values);
  static JsonTypeConverter2<MechanicSubtype, String, String>
  $convertermechanicSubtype = const EnumNameConverter<MechanicSubtype>(
    MechanicSubtype.values,
  );
  static JsonTypeConverter2<MechanicSubtype?, String?, String?>
  $convertermechanicSubtypen = JsonTypeConverter2.asNullable(
    $convertermechanicSubtype,
  );
  static TypeConverter<AbilityRequirements, String> $converterbaseRequirements =
      const AbilityRequirementsConverter();
  static TypeConverter<List<String>, String> $converterclassIds =
      const StringListConverter();
}

class Ability extends DataClass implements Insertable<Ability> {
  final String id;
  final int createdAt;
  final int updatedAt;
  final int syncStatus;
  final String name;
  final String? description;
  final AbilityType type;
  final Activation activation;
  final bool toggleable;
  final MechanicSubtype? mechanicSubtype;
  final AbilityRequirements baseRequirements;
  final List<String> classIds;
  const Ability({
    required this.id,
    required this.createdAt,
    required this.updatedAt,
    required this.syncStatus,
    required this.name,
    this.description,
    required this.type,
    required this.activation,
    required this.toggleable,
    this.mechanicSubtype,
    required this.baseRequirements,
    required this.classIds,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    map['sync_status'] = Variable<int>(syncStatus);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || description != null) {
      map['description'] = Variable<String>(description);
    }
    {
      map['type'] = Variable<String>(
        $AbilitiesTable.$convertertype.toSql(type),
      );
    }
    {
      map['activation'] = Variable<String>(
        $AbilitiesTable.$converteractivation.toSql(activation),
      );
    }
    map['toggleable'] = Variable<bool>(toggleable);
    if (!nullToAbsent || mechanicSubtype != null) {
      map['mechanic_subtype'] = Variable<String>(
        $AbilitiesTable.$convertermechanicSubtypen.toSql(mechanicSubtype),
      );
    }
    {
      map['base_requirements'] = Variable<String>(
        $AbilitiesTable.$converterbaseRequirements.toSql(baseRequirements),
      );
    }
    {
      map['class_ids'] = Variable<String>(
        $AbilitiesTable.$converterclassIds.toSql(classIds),
      );
    }
    return map;
  }

  AbilitiesCompanion toCompanion(bool nullToAbsent) {
    return AbilitiesCompanion(
      id: Value(id),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      syncStatus: Value(syncStatus),
      name: Value(name),
      description: description == null && nullToAbsent
          ? const Value.absent()
          : Value(description),
      type: Value(type),
      activation: Value(activation),
      toggleable: Value(toggleable),
      mechanicSubtype: mechanicSubtype == null && nullToAbsent
          ? const Value.absent()
          : Value(mechanicSubtype),
      baseRequirements: Value(baseRequirements),
      classIds: Value(classIds),
    );
  }

  factory Ability.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Ability(
      id: serializer.fromJson<String>(json['id']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
      syncStatus: serializer.fromJson<int>(json['syncStatus']),
      name: serializer.fromJson<String>(json['name']),
      description: serializer.fromJson<String?>(json['description']),
      type: $AbilitiesTable.$convertertype.fromJson(
        serializer.fromJson<String>(json['type']),
      ),
      activation: $AbilitiesTable.$converteractivation.fromJson(
        serializer.fromJson<String>(json['activation']),
      ),
      toggleable: serializer.fromJson<bool>(json['toggleable']),
      mechanicSubtype: $AbilitiesTable.$convertermechanicSubtypen.fromJson(
        serializer.fromJson<String?>(json['mechanicSubtype']),
      ),
      baseRequirements: serializer.fromJson<AbilityRequirements>(
        json['baseRequirements'],
      ),
      classIds: serializer.fromJson<List<String>>(json['classIds']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'createdAt': serializer.toJson<int>(createdAt),
      'updatedAt': serializer.toJson<int>(updatedAt),
      'syncStatus': serializer.toJson<int>(syncStatus),
      'name': serializer.toJson<String>(name),
      'description': serializer.toJson<String?>(description),
      'type': serializer.toJson<String>(
        $AbilitiesTable.$convertertype.toJson(type),
      ),
      'activation': serializer.toJson<String>(
        $AbilitiesTable.$converteractivation.toJson(activation),
      ),
      'toggleable': serializer.toJson<bool>(toggleable),
      'mechanicSubtype': serializer.toJson<String?>(
        $AbilitiesTable.$convertermechanicSubtypen.toJson(mechanicSubtype),
      ),
      'baseRequirements': serializer.toJson<AbilityRequirements>(
        baseRequirements,
      ),
      'classIds': serializer.toJson<List<String>>(classIds),
    };
  }

  Ability copyWith({
    String? id,
    int? createdAt,
    int? updatedAt,
    int? syncStatus,
    String? name,
    Value<String?> description = const Value.absent(),
    AbilityType? type,
    Activation? activation,
    bool? toggleable,
    Value<MechanicSubtype?> mechanicSubtype = const Value.absent(),
    AbilityRequirements? baseRequirements,
    List<String>? classIds,
  }) => Ability(
    id: id ?? this.id,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    syncStatus: syncStatus ?? this.syncStatus,
    name: name ?? this.name,
    description: description.present ? description.value : this.description,
    type: type ?? this.type,
    activation: activation ?? this.activation,
    toggleable: toggleable ?? this.toggleable,
    mechanicSubtype: mechanicSubtype.present
        ? mechanicSubtype.value
        : this.mechanicSubtype,
    baseRequirements: baseRequirements ?? this.baseRequirements,
    classIds: classIds ?? this.classIds,
  );
  Ability copyWithCompanion(AbilitiesCompanion data) {
    return Ability(
      id: data.id.present ? data.id.value : this.id,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      syncStatus: data.syncStatus.present
          ? data.syncStatus.value
          : this.syncStatus,
      name: data.name.present ? data.name.value : this.name,
      description: data.description.present
          ? data.description.value
          : this.description,
      type: data.type.present ? data.type.value : this.type,
      activation: data.activation.present
          ? data.activation.value
          : this.activation,
      toggleable: data.toggleable.present
          ? data.toggleable.value
          : this.toggleable,
      mechanicSubtype: data.mechanicSubtype.present
          ? data.mechanicSubtype.value
          : this.mechanicSubtype,
      baseRequirements: data.baseRequirements.present
          ? data.baseRequirements.value
          : this.baseRequirements,
      classIds: data.classIds.present ? data.classIds.value : this.classIds,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Ability(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('name: $name, ')
          ..write('description: $description, ')
          ..write('type: $type, ')
          ..write('activation: $activation, ')
          ..write('toggleable: $toggleable, ')
          ..write('mechanicSubtype: $mechanicSubtype, ')
          ..write('baseRequirements: $baseRequirements, ')
          ..write('classIds: $classIds')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    createdAt,
    updatedAt,
    syncStatus,
    name,
    description,
    type,
    activation,
    toggleable,
    mechanicSubtype,
    baseRequirements,
    classIds,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Ability &&
          other.id == this.id &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.syncStatus == this.syncStatus &&
          other.name == this.name &&
          other.description == this.description &&
          other.type == this.type &&
          other.activation == this.activation &&
          other.toggleable == this.toggleable &&
          other.mechanicSubtype == this.mechanicSubtype &&
          other.baseRequirements == this.baseRequirements &&
          other.classIds == this.classIds);
}

class AbilitiesCompanion extends UpdateCompanion<Ability> {
  final Value<String> id;
  final Value<int> createdAt;
  final Value<int> updatedAt;
  final Value<int> syncStatus;
  final Value<String> name;
  final Value<String?> description;
  final Value<AbilityType> type;
  final Value<Activation> activation;
  final Value<bool> toggleable;
  final Value<MechanicSubtype?> mechanicSubtype;
  final Value<AbilityRequirements> baseRequirements;
  final Value<List<String>> classIds;
  final Value<int> rowid;
  const AbilitiesCompanion({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.name = const Value.absent(),
    this.description = const Value.absent(),
    this.type = const Value.absent(),
    this.activation = const Value.absent(),
    this.toggleable = const Value.absent(),
    this.mechanicSubtype = const Value.absent(),
    this.baseRequirements = const Value.absent(),
    this.classIds = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AbilitiesCompanion.insert({
    required String id,
    required int createdAt,
    required int updatedAt,
    this.syncStatus = const Value.absent(),
    required String name,
    this.description = const Value.absent(),
    required AbilityType type,
    this.activation = const Value.absent(),
    this.toggleable = const Value.absent(),
    this.mechanicSubtype = const Value.absent(),
    this.baseRequirements = const Value.absent(),
    this.classIds = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt),
       name = Value(name),
       type = Value(type);
  static Insertable<Ability> custom({
    Expression<String>? id,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<int>? syncStatus,
    Expression<String>? name,
    Expression<String>? description,
    Expression<String>? type,
    Expression<String>? activation,
    Expression<bool>? toggleable,
    Expression<String>? mechanicSubtype,
    Expression<String>? baseRequirements,
    Expression<String>? classIds,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (name != null) 'name': name,
      if (description != null) 'description': description,
      if (type != null) 'type': type,
      if (activation != null) 'activation': activation,
      if (toggleable != null) 'toggleable': toggleable,
      if (mechanicSubtype != null) 'mechanic_subtype': mechanicSubtype,
      if (baseRequirements != null) 'base_requirements': baseRequirements,
      if (classIds != null) 'class_ids': classIds,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AbilitiesCompanion copyWith({
    Value<String>? id,
    Value<int>? createdAt,
    Value<int>? updatedAt,
    Value<int>? syncStatus,
    Value<String>? name,
    Value<String?>? description,
    Value<AbilityType>? type,
    Value<Activation>? activation,
    Value<bool>? toggleable,
    Value<MechanicSubtype?>? mechanicSubtype,
    Value<AbilityRequirements>? baseRequirements,
    Value<List<String>>? classIds,
    Value<int>? rowid,
  }) {
    return AbilitiesCompanion(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      syncStatus: syncStatus ?? this.syncStatus,
      name: name ?? this.name,
      description: description ?? this.description,
      type: type ?? this.type,
      activation: activation ?? this.activation,
      toggleable: toggleable ?? this.toggleable,
      mechanicSubtype: mechanicSubtype ?? this.mechanicSubtype,
      baseRequirements: baseRequirements ?? this.baseRequirements,
      classIds: classIds ?? this.classIds,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<int>(syncStatus.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(
        $AbilitiesTable.$convertertype.toSql(type.value),
      );
    }
    if (activation.present) {
      map['activation'] = Variable<String>(
        $AbilitiesTable.$converteractivation.toSql(activation.value),
      );
    }
    if (toggleable.present) {
      map['toggleable'] = Variable<bool>(toggleable.value);
    }
    if (mechanicSubtype.present) {
      map['mechanic_subtype'] = Variable<String>(
        $AbilitiesTable.$convertermechanicSubtypen.toSql(mechanicSubtype.value),
      );
    }
    if (baseRequirements.present) {
      map['base_requirements'] = Variable<String>(
        $AbilitiesTable.$converterbaseRequirements.toSql(
          baseRequirements.value,
        ),
      );
    }
    if (classIds.present) {
      map['class_ids'] = Variable<String>(
        $AbilitiesTable.$converterclassIds.toSql(classIds.value),
      );
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AbilitiesCompanion(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('name: $name, ')
          ..write('description: $description, ')
          ..write('type: $type, ')
          ..write('activation: $activation, ')
          ..write('toggleable: $toggleable, ')
          ..write('mechanicSubtype: $mechanicSubtype, ')
          ..write('baseRequirements: $baseRequirements, ')
          ..write('classIds: $classIds, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SnapshotsTable extends Snapshots
    with TableInfo<$SnapshotsTable, Snapshot> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SnapshotsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _syncStatusMeta = const VerificationMeta(
    'syncStatus',
  );
  @override
  late final GeneratedColumn<int> syncStatus = GeneratedColumn<int>(
    'sync_status',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _characterIdMeta = const VerificationMeta(
    'characterId',
  );
  @override
  late final GeneratedColumn<String> characterId = GeneratedColumn<String>(
    'character_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<SnapshotType, String> type =
      GeneratedColumn<String>(
        'type',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<SnapshotType>($SnapshotsTable.$convertertype);
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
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
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _tierMeta = const VerificationMeta('tier');
  @override
  late final GeneratedColumn<int> tier = GeneratedColumn<int>(
    'tier',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _levelMeta = const VerificationMeta('level');
  @override
  late final GeneratedColumn<int> level = GeneratedColumn<int>(
    'level',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _classIdMeta = const VerificationMeta(
    'classId',
  );
  @override
  late final GeneratedColumn<String> classId = GeneratedColumn<String>(
    'class_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<List<String>, String> titleIds =
      GeneratedColumn<String>(
        'title_ids',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('[]'),
      ).withConverter<List<String>>($SnapshotsTable.$convertertitleIds);
  static const VerificationMeta _bookIdMeta = const VerificationMeta('bookId');
  @override
  late final GeneratedColumn<String> bookId = GeneratedColumn<String>(
    'book_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _chapterMeta = const VerificationMeta(
    'chapter',
  );
  @override
  late final GeneratedColumn<String> chapter = GeneratedColumn<String>(
    'chapter',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<SnapshotData, String>
  snapshotData = GeneratedColumn<String>(
    'snapshot_data',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  ).withConverter<SnapshotData>($SnapshotsTable.$convertersnapshotData);
  @override
  List<GeneratedColumn> get $columns => [
    id,
    createdAt,
    updatedAt,
    syncStatus,
    characterId,
    type,
    name,
    notes,
    tier,
    level,
    classId,
    titleIds,
    bookId,
    chapter,
    snapshotData,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'snapshots';
  @override
  VerificationContext validateIntegrity(
    Insertable<Snapshot> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('sync_status')) {
      context.handle(
        _syncStatusMeta,
        syncStatus.isAcceptableOrUnknown(data['sync_status']!, _syncStatusMeta),
      );
    }
    if (data.containsKey('character_id')) {
      context.handle(
        _characterIdMeta,
        characterId.isAcceptableOrUnknown(
          data['character_id']!,
          _characterIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_characterIdMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('tier')) {
      context.handle(
        _tierMeta,
        tier.isAcceptableOrUnknown(data['tier']!, _tierMeta),
      );
    } else if (isInserting) {
      context.missing(_tierMeta);
    }
    if (data.containsKey('level')) {
      context.handle(
        _levelMeta,
        level.isAcceptableOrUnknown(data['level']!, _levelMeta),
      );
    } else if (isInserting) {
      context.missing(_levelMeta);
    }
    if (data.containsKey('class_id')) {
      context.handle(
        _classIdMeta,
        classId.isAcceptableOrUnknown(data['class_id']!, _classIdMeta),
      );
    } else if (isInserting) {
      context.missing(_classIdMeta);
    }
    if (data.containsKey('book_id')) {
      context.handle(
        _bookIdMeta,
        bookId.isAcceptableOrUnknown(data['book_id']!, _bookIdMeta),
      );
    }
    if (data.containsKey('chapter')) {
      context.handle(
        _chapterMeta,
        chapter.isAcceptableOrUnknown(data['chapter']!, _chapterMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Snapshot map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Snapshot(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
      syncStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sync_status'],
      )!,
      characterId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}character_id'],
      )!,
      type: $SnapshotsTable.$convertertype.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}type'],
        )!,
      ),
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      tier: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}tier'],
      )!,
      level: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}level'],
      )!,
      classId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}class_id'],
      )!,
      titleIds: $SnapshotsTable.$convertertitleIds.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}title_ids'],
        )!,
      ),
      bookId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}book_id'],
      ),
      chapter: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}chapter'],
      ),
      snapshotData: $SnapshotsTable.$convertersnapshotData.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}snapshot_data'],
        )!,
      ),
    );
  }

  @override
  $SnapshotsTable createAlias(String alias) {
    return $SnapshotsTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<SnapshotType, String, String> $convertertype =
      const EnumNameConverter<SnapshotType>(SnapshotType.values);
  static TypeConverter<List<String>, String> $convertertitleIds =
      const StringListConverter();
  static TypeConverter<SnapshotData, String> $convertersnapshotData =
      const SnapshotDataConverter();
}

class Snapshot extends DataClass implements Insertable<Snapshot> {
  final String id;
  final int createdAt;
  final int updatedAt;
  final int syncStatus;
  final String characterId;
  final SnapshotType type;
  final String? name;
  final String? notes;
  final int tier;
  final int level;
  final String classId;
  final List<String> titleIds;
  final String? bookId;
  final String? chapter;
  final SnapshotData snapshotData;
  const Snapshot({
    required this.id,
    required this.createdAt,
    required this.updatedAt,
    required this.syncStatus,
    required this.characterId,
    required this.type,
    this.name,
    this.notes,
    required this.tier,
    required this.level,
    required this.classId,
    required this.titleIds,
    this.bookId,
    this.chapter,
    required this.snapshotData,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    map['sync_status'] = Variable<int>(syncStatus);
    map['character_id'] = Variable<String>(characterId);
    {
      map['type'] = Variable<String>(
        $SnapshotsTable.$convertertype.toSql(type),
      );
    }
    if (!nullToAbsent || name != null) {
      map['name'] = Variable<String>(name);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['tier'] = Variable<int>(tier);
    map['level'] = Variable<int>(level);
    map['class_id'] = Variable<String>(classId);
    {
      map['title_ids'] = Variable<String>(
        $SnapshotsTable.$convertertitleIds.toSql(titleIds),
      );
    }
    if (!nullToAbsent || bookId != null) {
      map['book_id'] = Variable<String>(bookId);
    }
    if (!nullToAbsent || chapter != null) {
      map['chapter'] = Variable<String>(chapter);
    }
    {
      map['snapshot_data'] = Variable<String>(
        $SnapshotsTable.$convertersnapshotData.toSql(snapshotData),
      );
    }
    return map;
  }

  SnapshotsCompanion toCompanion(bool nullToAbsent) {
    return SnapshotsCompanion(
      id: Value(id),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      syncStatus: Value(syncStatus),
      characterId: Value(characterId),
      type: Value(type),
      name: name == null && nullToAbsent ? const Value.absent() : Value(name),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      tier: Value(tier),
      level: Value(level),
      classId: Value(classId),
      titleIds: Value(titleIds),
      bookId: bookId == null && nullToAbsent
          ? const Value.absent()
          : Value(bookId),
      chapter: chapter == null && nullToAbsent
          ? const Value.absent()
          : Value(chapter),
      snapshotData: Value(snapshotData),
    );
  }

  factory Snapshot.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Snapshot(
      id: serializer.fromJson<String>(json['id']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
      syncStatus: serializer.fromJson<int>(json['syncStatus']),
      characterId: serializer.fromJson<String>(json['characterId']),
      type: $SnapshotsTable.$convertertype.fromJson(
        serializer.fromJson<String>(json['type']),
      ),
      name: serializer.fromJson<String?>(json['name']),
      notes: serializer.fromJson<String?>(json['notes']),
      tier: serializer.fromJson<int>(json['tier']),
      level: serializer.fromJson<int>(json['level']),
      classId: serializer.fromJson<String>(json['classId']),
      titleIds: serializer.fromJson<List<String>>(json['titleIds']),
      bookId: serializer.fromJson<String?>(json['bookId']),
      chapter: serializer.fromJson<String?>(json['chapter']),
      snapshotData: serializer.fromJson<SnapshotData>(json['snapshotData']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'createdAt': serializer.toJson<int>(createdAt),
      'updatedAt': serializer.toJson<int>(updatedAt),
      'syncStatus': serializer.toJson<int>(syncStatus),
      'characterId': serializer.toJson<String>(characterId),
      'type': serializer.toJson<String>(
        $SnapshotsTable.$convertertype.toJson(type),
      ),
      'name': serializer.toJson<String?>(name),
      'notes': serializer.toJson<String?>(notes),
      'tier': serializer.toJson<int>(tier),
      'level': serializer.toJson<int>(level),
      'classId': serializer.toJson<String>(classId),
      'titleIds': serializer.toJson<List<String>>(titleIds),
      'bookId': serializer.toJson<String?>(bookId),
      'chapter': serializer.toJson<String?>(chapter),
      'snapshotData': serializer.toJson<SnapshotData>(snapshotData),
    };
  }

  Snapshot copyWith({
    String? id,
    int? createdAt,
    int? updatedAt,
    int? syncStatus,
    String? characterId,
    SnapshotType? type,
    Value<String?> name = const Value.absent(),
    Value<String?> notes = const Value.absent(),
    int? tier,
    int? level,
    String? classId,
    List<String>? titleIds,
    Value<String?> bookId = const Value.absent(),
    Value<String?> chapter = const Value.absent(),
    SnapshotData? snapshotData,
  }) => Snapshot(
    id: id ?? this.id,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    syncStatus: syncStatus ?? this.syncStatus,
    characterId: characterId ?? this.characterId,
    type: type ?? this.type,
    name: name.present ? name.value : this.name,
    notes: notes.present ? notes.value : this.notes,
    tier: tier ?? this.tier,
    level: level ?? this.level,
    classId: classId ?? this.classId,
    titleIds: titleIds ?? this.titleIds,
    bookId: bookId.present ? bookId.value : this.bookId,
    chapter: chapter.present ? chapter.value : this.chapter,
    snapshotData: snapshotData ?? this.snapshotData,
  );
  Snapshot copyWithCompanion(SnapshotsCompanion data) {
    return Snapshot(
      id: data.id.present ? data.id.value : this.id,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      syncStatus: data.syncStatus.present
          ? data.syncStatus.value
          : this.syncStatus,
      characterId: data.characterId.present
          ? data.characterId.value
          : this.characterId,
      type: data.type.present ? data.type.value : this.type,
      name: data.name.present ? data.name.value : this.name,
      notes: data.notes.present ? data.notes.value : this.notes,
      tier: data.tier.present ? data.tier.value : this.tier,
      level: data.level.present ? data.level.value : this.level,
      classId: data.classId.present ? data.classId.value : this.classId,
      titleIds: data.titleIds.present ? data.titleIds.value : this.titleIds,
      bookId: data.bookId.present ? data.bookId.value : this.bookId,
      chapter: data.chapter.present ? data.chapter.value : this.chapter,
      snapshotData: data.snapshotData.present
          ? data.snapshotData.value
          : this.snapshotData,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Snapshot(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('characterId: $characterId, ')
          ..write('type: $type, ')
          ..write('name: $name, ')
          ..write('notes: $notes, ')
          ..write('tier: $tier, ')
          ..write('level: $level, ')
          ..write('classId: $classId, ')
          ..write('titleIds: $titleIds, ')
          ..write('bookId: $bookId, ')
          ..write('chapter: $chapter, ')
          ..write('snapshotData: $snapshotData')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    createdAt,
    updatedAt,
    syncStatus,
    characterId,
    type,
    name,
    notes,
    tier,
    level,
    classId,
    titleIds,
    bookId,
    chapter,
    snapshotData,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Snapshot &&
          other.id == this.id &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.syncStatus == this.syncStatus &&
          other.characterId == this.characterId &&
          other.type == this.type &&
          other.name == this.name &&
          other.notes == this.notes &&
          other.tier == this.tier &&
          other.level == this.level &&
          other.classId == this.classId &&
          other.titleIds == this.titleIds &&
          other.bookId == this.bookId &&
          other.chapter == this.chapter &&
          other.snapshotData == this.snapshotData);
}

class SnapshotsCompanion extends UpdateCompanion<Snapshot> {
  final Value<String> id;
  final Value<int> createdAt;
  final Value<int> updatedAt;
  final Value<int> syncStatus;
  final Value<String> characterId;
  final Value<SnapshotType> type;
  final Value<String?> name;
  final Value<String?> notes;
  final Value<int> tier;
  final Value<int> level;
  final Value<String> classId;
  final Value<List<String>> titleIds;
  final Value<String?> bookId;
  final Value<String?> chapter;
  final Value<SnapshotData> snapshotData;
  final Value<int> rowid;
  const SnapshotsCompanion({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.characterId = const Value.absent(),
    this.type = const Value.absent(),
    this.name = const Value.absent(),
    this.notes = const Value.absent(),
    this.tier = const Value.absent(),
    this.level = const Value.absent(),
    this.classId = const Value.absent(),
    this.titleIds = const Value.absent(),
    this.bookId = const Value.absent(),
    this.chapter = const Value.absent(),
    this.snapshotData = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SnapshotsCompanion.insert({
    required String id,
    required int createdAt,
    required int updatedAt,
    this.syncStatus = const Value.absent(),
    required String characterId,
    required SnapshotType type,
    this.name = const Value.absent(),
    this.notes = const Value.absent(),
    required int tier,
    required int level,
    required String classId,
    this.titleIds = const Value.absent(),
    this.bookId = const Value.absent(),
    this.chapter = const Value.absent(),
    required SnapshotData snapshotData,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt),
       characterId = Value(characterId),
       type = Value(type),
       tier = Value(tier),
       level = Value(level),
       classId = Value(classId),
       snapshotData = Value(snapshotData);
  static Insertable<Snapshot> custom({
    Expression<String>? id,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<int>? syncStatus,
    Expression<String>? characterId,
    Expression<String>? type,
    Expression<String>? name,
    Expression<String>? notes,
    Expression<int>? tier,
    Expression<int>? level,
    Expression<String>? classId,
    Expression<String>? titleIds,
    Expression<String>? bookId,
    Expression<String>? chapter,
    Expression<String>? snapshotData,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (characterId != null) 'character_id': characterId,
      if (type != null) 'type': type,
      if (name != null) 'name': name,
      if (notes != null) 'notes': notes,
      if (tier != null) 'tier': tier,
      if (level != null) 'level': level,
      if (classId != null) 'class_id': classId,
      if (titleIds != null) 'title_ids': titleIds,
      if (bookId != null) 'book_id': bookId,
      if (chapter != null) 'chapter': chapter,
      if (snapshotData != null) 'snapshot_data': snapshotData,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SnapshotsCompanion copyWith({
    Value<String>? id,
    Value<int>? createdAt,
    Value<int>? updatedAt,
    Value<int>? syncStatus,
    Value<String>? characterId,
    Value<SnapshotType>? type,
    Value<String?>? name,
    Value<String?>? notes,
    Value<int>? tier,
    Value<int>? level,
    Value<String>? classId,
    Value<List<String>>? titleIds,
    Value<String?>? bookId,
    Value<String?>? chapter,
    Value<SnapshotData>? snapshotData,
    Value<int>? rowid,
  }) {
    return SnapshotsCompanion(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      syncStatus: syncStatus ?? this.syncStatus,
      characterId: characterId ?? this.characterId,
      type: type ?? this.type,
      name: name ?? this.name,
      notes: notes ?? this.notes,
      tier: tier ?? this.tier,
      level: level ?? this.level,
      classId: classId ?? this.classId,
      titleIds: titleIds ?? this.titleIds,
      bookId: bookId ?? this.bookId,
      chapter: chapter ?? this.chapter,
      snapshotData: snapshotData ?? this.snapshotData,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<int>(syncStatus.value);
    }
    if (characterId.present) {
      map['character_id'] = Variable<String>(characterId.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(
        $SnapshotsTable.$convertertype.toSql(type.value),
      );
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (tier.present) {
      map['tier'] = Variable<int>(tier.value);
    }
    if (level.present) {
      map['level'] = Variable<int>(level.value);
    }
    if (classId.present) {
      map['class_id'] = Variable<String>(classId.value);
    }
    if (titleIds.present) {
      map['title_ids'] = Variable<String>(
        $SnapshotsTable.$convertertitleIds.toSql(titleIds.value),
      );
    }
    if (bookId.present) {
      map['book_id'] = Variable<String>(bookId.value);
    }
    if (chapter.present) {
      map['chapter'] = Variable<String>(chapter.value);
    }
    if (snapshotData.present) {
      map['snapshot_data'] = Variable<String>(
        $SnapshotsTable.$convertersnapshotData.toSql(snapshotData.value),
      );
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SnapshotsCompanion(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('characterId: $characterId, ')
          ..write('type: $type, ')
          ..write('name: $name, ')
          ..write('notes: $notes, ')
          ..write('tier: $tier, ')
          ..write('level: $level, ')
          ..write('classId: $classId, ')
          ..write('titleIds: $titleIds, ')
          ..write('bookId: $bookId, ')
          ..write('chapter: $chapter, ')
          ..write('snapshotData: $snapshotData, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $LocationsTable extends Locations
    with TableInfo<$LocationsTable, Location> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LocationsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _syncStatusMeta = const VerificationMeta(
    'syncStatus',
  );
  @override
  late final GeneratedColumn<int> syncStatus = GeneratedColumn<int>(
    'sync_status',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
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
  static const VerificationMeta _parentIdMeta = const VerificationMeta(
    'parentId',
  );
  @override
  late final GeneratedColumn<String> parentId = GeneratedColumn<String>(
    'parent_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _locationTypeIdMeta = const VerificationMeta(
    'locationTypeId',
  );
  @override
  late final GeneratedColumn<String> locationTypeId = GeneratedColumn<String>(
    'location_type_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _populationMeta = const VerificationMeta(
    'population',
  );
  @override
  late final GeneratedColumn<int> population = GeneratedColumn<int>(
    'population',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<Map<String, double>, String>
  demographics = GeneratedColumn<String>(
    'demographics',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('{}'),
  ).withConverter<Map<String, double>>($LocationsTable.$converterdemographics);
  @override
  late final GeneratedColumnWithTypeConverter<List<String>, String>
  achievements = GeneratedColumn<String>(
    'achievements',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  ).withConverter<List<String>>($LocationsTable.$converterachievements);
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<List<LootEntry>, String> loot =
      GeneratedColumn<String>(
        'loot',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('[]'),
      ).withConverter<List<LootEntry>>($LocationsTable.$converterloot);
  @override
  late final GeneratedColumnWithTypeConverter<BookRef?, String> introducedIn =
      GeneratedColumn<String>(
        'introduced_in',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      ).withConverter<BookRef?>($LocationsTable.$converterintroducedInn);
  @override
  List<GeneratedColumn> get $columns => [
    id,
    createdAt,
    updatedAt,
    syncStatus,
    name,
    parentId,
    locationTypeId,
    population,
    demographics,
    achievements,
    description,
    loot,
    introducedIn,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'locations';
  @override
  VerificationContext validateIntegrity(
    Insertable<Location> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('sync_status')) {
      context.handle(
        _syncStatusMeta,
        syncStatus.isAcceptableOrUnknown(data['sync_status']!, _syncStatusMeta),
      );
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('parent_id')) {
      context.handle(
        _parentIdMeta,
        parentId.isAcceptableOrUnknown(data['parent_id']!, _parentIdMeta),
      );
    }
    if (data.containsKey('location_type_id')) {
      context.handle(
        _locationTypeIdMeta,
        locationTypeId.isAcceptableOrUnknown(
          data['location_type_id']!,
          _locationTypeIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_locationTypeIdMeta);
    }
    if (data.containsKey('population')) {
      context.handle(
        _populationMeta,
        population.isAcceptableOrUnknown(data['population']!, _populationMeta),
      );
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Location map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Location(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
      syncStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sync_status'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      parentId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}parent_id'],
      ),
      locationTypeId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}location_type_id'],
      )!,
      population: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}population'],
      ),
      demographics: $LocationsTable.$converterdemographics.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}demographics'],
        )!,
      ),
      achievements: $LocationsTable.$converterachievements.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}achievements'],
        )!,
      ),
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      ),
      loot: $LocationsTable.$converterloot.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}loot'],
        )!,
      ),
      introducedIn: $LocationsTable.$converterintroducedInn.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}introduced_in'],
        ),
      ),
    );
  }

  @override
  $LocationsTable createAlias(String alias) {
    return $LocationsTable(attachedDatabase, alias);
  }

  static TypeConverter<Map<String, double>, String> $converterdemographics =
      const SpeciesPercentConverter();
  static TypeConverter<List<String>, String> $converterachievements =
      const StringListConverter();
  static TypeConverter<List<LootEntry>, String> $converterloot =
      const LootListConverter();
  static TypeConverter<BookRef, String> $converterintroducedIn =
      const BookRefConverter();
  static TypeConverter<BookRef?, String?> $converterintroducedInn =
      NullAwareTypeConverter.wrap($converterintroducedIn);
}

class Location extends DataClass implements Insertable<Location> {
  final String id;
  final int createdAt;
  final int updatedAt;
  final int syncStatus;
  final String name;
  final String? parentId;
  final String locationTypeId;
  final int? population;
  final Map<String, double> demographics;
  final List<String> achievements;
  final String? description;
  final List<LootEntry> loot;
  final BookRef? introducedIn;
  const Location({
    required this.id,
    required this.createdAt,
    required this.updatedAt,
    required this.syncStatus,
    required this.name,
    this.parentId,
    required this.locationTypeId,
    this.population,
    required this.demographics,
    required this.achievements,
    this.description,
    required this.loot,
    this.introducedIn,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    map['sync_status'] = Variable<int>(syncStatus);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || parentId != null) {
      map['parent_id'] = Variable<String>(parentId);
    }
    map['location_type_id'] = Variable<String>(locationTypeId);
    if (!nullToAbsent || population != null) {
      map['population'] = Variable<int>(population);
    }
    {
      map['demographics'] = Variable<String>(
        $LocationsTable.$converterdemographics.toSql(demographics),
      );
    }
    {
      map['achievements'] = Variable<String>(
        $LocationsTable.$converterachievements.toSql(achievements),
      );
    }
    if (!nullToAbsent || description != null) {
      map['description'] = Variable<String>(description);
    }
    {
      map['loot'] = Variable<String>(
        $LocationsTable.$converterloot.toSql(loot),
      );
    }
    if (!nullToAbsent || introducedIn != null) {
      map['introduced_in'] = Variable<String>(
        $LocationsTable.$converterintroducedInn.toSql(introducedIn),
      );
    }
    return map;
  }

  LocationsCompanion toCompanion(bool nullToAbsent) {
    return LocationsCompanion(
      id: Value(id),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      syncStatus: Value(syncStatus),
      name: Value(name),
      parentId: parentId == null && nullToAbsent
          ? const Value.absent()
          : Value(parentId),
      locationTypeId: Value(locationTypeId),
      population: population == null && nullToAbsent
          ? const Value.absent()
          : Value(population),
      demographics: Value(demographics),
      achievements: Value(achievements),
      description: description == null && nullToAbsent
          ? const Value.absent()
          : Value(description),
      loot: Value(loot),
      introducedIn: introducedIn == null && nullToAbsent
          ? const Value.absent()
          : Value(introducedIn),
    );
  }

  factory Location.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Location(
      id: serializer.fromJson<String>(json['id']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
      syncStatus: serializer.fromJson<int>(json['syncStatus']),
      name: serializer.fromJson<String>(json['name']),
      parentId: serializer.fromJson<String?>(json['parentId']),
      locationTypeId: serializer.fromJson<String>(json['locationTypeId']),
      population: serializer.fromJson<int?>(json['population']),
      demographics: serializer.fromJson<Map<String, double>>(
        json['demographics'],
      ),
      achievements: serializer.fromJson<List<String>>(json['achievements']),
      description: serializer.fromJson<String?>(json['description']),
      loot: serializer.fromJson<List<LootEntry>>(json['loot']),
      introducedIn: serializer.fromJson<BookRef?>(json['introducedIn']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'createdAt': serializer.toJson<int>(createdAt),
      'updatedAt': serializer.toJson<int>(updatedAt),
      'syncStatus': serializer.toJson<int>(syncStatus),
      'name': serializer.toJson<String>(name),
      'parentId': serializer.toJson<String?>(parentId),
      'locationTypeId': serializer.toJson<String>(locationTypeId),
      'population': serializer.toJson<int?>(population),
      'demographics': serializer.toJson<Map<String, double>>(demographics),
      'achievements': serializer.toJson<List<String>>(achievements),
      'description': serializer.toJson<String?>(description),
      'loot': serializer.toJson<List<LootEntry>>(loot),
      'introducedIn': serializer.toJson<BookRef?>(introducedIn),
    };
  }

  Location copyWith({
    String? id,
    int? createdAt,
    int? updatedAt,
    int? syncStatus,
    String? name,
    Value<String?> parentId = const Value.absent(),
    String? locationTypeId,
    Value<int?> population = const Value.absent(),
    Map<String, double>? demographics,
    List<String>? achievements,
    Value<String?> description = const Value.absent(),
    List<LootEntry>? loot,
    Value<BookRef?> introducedIn = const Value.absent(),
  }) => Location(
    id: id ?? this.id,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    syncStatus: syncStatus ?? this.syncStatus,
    name: name ?? this.name,
    parentId: parentId.present ? parentId.value : this.parentId,
    locationTypeId: locationTypeId ?? this.locationTypeId,
    population: population.present ? population.value : this.population,
    demographics: demographics ?? this.demographics,
    achievements: achievements ?? this.achievements,
    description: description.present ? description.value : this.description,
    loot: loot ?? this.loot,
    introducedIn: introducedIn.present ? introducedIn.value : this.introducedIn,
  );
  Location copyWithCompanion(LocationsCompanion data) {
    return Location(
      id: data.id.present ? data.id.value : this.id,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      syncStatus: data.syncStatus.present
          ? data.syncStatus.value
          : this.syncStatus,
      name: data.name.present ? data.name.value : this.name,
      parentId: data.parentId.present ? data.parentId.value : this.parentId,
      locationTypeId: data.locationTypeId.present
          ? data.locationTypeId.value
          : this.locationTypeId,
      population: data.population.present
          ? data.population.value
          : this.population,
      demographics: data.demographics.present
          ? data.demographics.value
          : this.demographics,
      achievements: data.achievements.present
          ? data.achievements.value
          : this.achievements,
      description: data.description.present
          ? data.description.value
          : this.description,
      loot: data.loot.present ? data.loot.value : this.loot,
      introducedIn: data.introducedIn.present
          ? data.introducedIn.value
          : this.introducedIn,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Location(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('name: $name, ')
          ..write('parentId: $parentId, ')
          ..write('locationTypeId: $locationTypeId, ')
          ..write('population: $population, ')
          ..write('demographics: $demographics, ')
          ..write('achievements: $achievements, ')
          ..write('description: $description, ')
          ..write('loot: $loot, ')
          ..write('introducedIn: $introducedIn')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    createdAt,
    updatedAt,
    syncStatus,
    name,
    parentId,
    locationTypeId,
    population,
    demographics,
    achievements,
    description,
    loot,
    introducedIn,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Location &&
          other.id == this.id &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.syncStatus == this.syncStatus &&
          other.name == this.name &&
          other.parentId == this.parentId &&
          other.locationTypeId == this.locationTypeId &&
          other.population == this.population &&
          other.demographics == this.demographics &&
          other.achievements == this.achievements &&
          other.description == this.description &&
          other.loot == this.loot &&
          other.introducedIn == this.introducedIn);
}

class LocationsCompanion extends UpdateCompanion<Location> {
  final Value<String> id;
  final Value<int> createdAt;
  final Value<int> updatedAt;
  final Value<int> syncStatus;
  final Value<String> name;
  final Value<String?> parentId;
  final Value<String> locationTypeId;
  final Value<int?> population;
  final Value<Map<String, double>> demographics;
  final Value<List<String>> achievements;
  final Value<String?> description;
  final Value<List<LootEntry>> loot;
  final Value<BookRef?> introducedIn;
  final Value<int> rowid;
  const LocationsCompanion({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.name = const Value.absent(),
    this.parentId = const Value.absent(),
    this.locationTypeId = const Value.absent(),
    this.population = const Value.absent(),
    this.demographics = const Value.absent(),
    this.achievements = const Value.absent(),
    this.description = const Value.absent(),
    this.loot = const Value.absent(),
    this.introducedIn = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LocationsCompanion.insert({
    required String id,
    required int createdAt,
    required int updatedAt,
    this.syncStatus = const Value.absent(),
    required String name,
    this.parentId = const Value.absent(),
    required String locationTypeId,
    this.population = const Value.absent(),
    this.demographics = const Value.absent(),
    this.achievements = const Value.absent(),
    this.description = const Value.absent(),
    this.loot = const Value.absent(),
    this.introducedIn = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt),
       name = Value(name),
       locationTypeId = Value(locationTypeId);
  static Insertable<Location> custom({
    Expression<String>? id,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<int>? syncStatus,
    Expression<String>? name,
    Expression<String>? parentId,
    Expression<String>? locationTypeId,
    Expression<int>? population,
    Expression<String>? demographics,
    Expression<String>? achievements,
    Expression<String>? description,
    Expression<String>? loot,
    Expression<String>? introducedIn,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (name != null) 'name': name,
      if (parentId != null) 'parent_id': parentId,
      if (locationTypeId != null) 'location_type_id': locationTypeId,
      if (population != null) 'population': population,
      if (demographics != null) 'demographics': demographics,
      if (achievements != null) 'achievements': achievements,
      if (description != null) 'description': description,
      if (loot != null) 'loot': loot,
      if (introducedIn != null) 'introduced_in': introducedIn,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LocationsCompanion copyWith({
    Value<String>? id,
    Value<int>? createdAt,
    Value<int>? updatedAt,
    Value<int>? syncStatus,
    Value<String>? name,
    Value<String?>? parentId,
    Value<String>? locationTypeId,
    Value<int?>? population,
    Value<Map<String, double>>? demographics,
    Value<List<String>>? achievements,
    Value<String?>? description,
    Value<List<LootEntry>>? loot,
    Value<BookRef?>? introducedIn,
    Value<int>? rowid,
  }) {
    return LocationsCompanion(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      syncStatus: syncStatus ?? this.syncStatus,
      name: name ?? this.name,
      parentId: parentId ?? this.parentId,
      locationTypeId: locationTypeId ?? this.locationTypeId,
      population: population ?? this.population,
      demographics: demographics ?? this.demographics,
      achievements: achievements ?? this.achievements,
      description: description ?? this.description,
      loot: loot ?? this.loot,
      introducedIn: introducedIn ?? this.introducedIn,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<int>(syncStatus.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (parentId.present) {
      map['parent_id'] = Variable<String>(parentId.value);
    }
    if (locationTypeId.present) {
      map['location_type_id'] = Variable<String>(locationTypeId.value);
    }
    if (population.present) {
      map['population'] = Variable<int>(population.value);
    }
    if (demographics.present) {
      map['demographics'] = Variable<String>(
        $LocationsTable.$converterdemographics.toSql(demographics.value),
      );
    }
    if (achievements.present) {
      map['achievements'] = Variable<String>(
        $LocationsTable.$converterachievements.toSql(achievements.value),
      );
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (loot.present) {
      map['loot'] = Variable<String>(
        $LocationsTable.$converterloot.toSql(loot.value),
      );
    }
    if (introducedIn.present) {
      map['introduced_in'] = Variable<String>(
        $LocationsTable.$converterintroducedInn.toSql(introducedIn.value),
      );
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LocationsCompanion(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('name: $name, ')
          ..write('parentId: $parentId, ')
          ..write('locationTypeId: $locationTypeId, ')
          ..write('population: $population, ')
          ..write('demographics: $demographics, ')
          ..write('achievements: $achievements, ')
          ..write('description: $description, ')
          ..write('loot: $loot, ')
          ..write('introducedIn: $introducedIn, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $NotablePeopleTable extends NotablePeople
    with TableInfo<$NotablePeopleTable, NotablePerson> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $NotablePeopleTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _syncStatusMeta = const VerificationMeta(
    'syncStatus',
  );
  @override
  late final GeneratedColumn<int> syncStatus = GeneratedColumn<int>(
    'sync_status',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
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
  static const VerificationMeta _occupationIdMeta = const VerificationMeta(
    'occupationId',
  );
  @override
  late final GeneratedColumn<String> occupationId = GeneratedColumn<String>(
    'occupation_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _speciesIdMeta = const VerificationMeta(
    'speciesId',
  );
  @override
  late final GeneratedColumn<String> speciesId = GeneratedColumn<String>(
    'species_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<Demographics, String>
  demographics = GeneratedColumn<String>(
    'demographics',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('{}'),
  ).withConverter<Demographics>($NotablePeopleTable.$converterdemographics);
  @override
  late final GeneratedColumnWithTypeConverter<List<RouteStop>, String>
  locationIds = GeneratedColumn<String>(
    'location_ids',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  ).withConverter<List<RouteStop>>($NotablePeopleTable.$converterlocationIds);
  static const VerificationMeta _characterIdMeta = const VerificationMeta(
    'characterId',
  );
  @override
  late final GeneratedColumn<String> characterId = GeneratedColumn<String>(
    'character_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    createdAt,
    updatedAt,
    syncStatus,
    name,
    occupationId,
    description,
    speciesId,
    demographics,
    locationIds,
    characterId,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'notable_people';
  @override
  VerificationContext validateIntegrity(
    Insertable<NotablePerson> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('sync_status')) {
      context.handle(
        _syncStatusMeta,
        syncStatus.isAcceptableOrUnknown(data['sync_status']!, _syncStatusMeta),
      );
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('occupation_id')) {
      context.handle(
        _occupationIdMeta,
        occupationId.isAcceptableOrUnknown(
          data['occupation_id']!,
          _occupationIdMeta,
        ),
      );
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    }
    if (data.containsKey('species_id')) {
      context.handle(
        _speciesIdMeta,
        speciesId.isAcceptableOrUnknown(data['species_id']!, _speciesIdMeta),
      );
    }
    if (data.containsKey('character_id')) {
      context.handle(
        _characterIdMeta,
        characterId.isAcceptableOrUnknown(
          data['character_id']!,
          _characterIdMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  NotablePerson map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return NotablePerson(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
      syncStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sync_status'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      occupationId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}occupation_id'],
      ),
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      ),
      speciesId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}species_id'],
      ),
      demographics: $NotablePeopleTable.$converterdemographics.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}demographics'],
        )!,
      ),
      locationIds: $NotablePeopleTable.$converterlocationIds.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}location_ids'],
        )!,
      ),
      characterId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}character_id'],
      ),
    );
  }

  @override
  $NotablePeopleTable createAlias(String alias) {
    return $NotablePeopleTable(attachedDatabase, alias);
  }

  static TypeConverter<Demographics, String> $converterdemographics =
      const DemographicsConverter();
  static TypeConverter<List<RouteStop>, String> $converterlocationIds =
      const RouteStopListConverter();
}

class NotablePerson extends DataClass implements Insertable<NotablePerson> {
  final String id;
  final int createdAt;
  final int updatedAt;
  final int syncStatus;
  final String name;
  final String? occupationId;
  final String? description;
  final String? speciesId;
  final Demographics demographics;
  final List<RouteStop> locationIds;
  final String? characterId;
  const NotablePerson({
    required this.id,
    required this.createdAt,
    required this.updatedAt,
    required this.syncStatus,
    required this.name,
    this.occupationId,
    this.description,
    this.speciesId,
    required this.demographics,
    required this.locationIds,
    this.characterId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    map['sync_status'] = Variable<int>(syncStatus);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || occupationId != null) {
      map['occupation_id'] = Variable<String>(occupationId);
    }
    if (!nullToAbsent || description != null) {
      map['description'] = Variable<String>(description);
    }
    if (!nullToAbsent || speciesId != null) {
      map['species_id'] = Variable<String>(speciesId);
    }
    {
      map['demographics'] = Variable<String>(
        $NotablePeopleTable.$converterdemographics.toSql(demographics),
      );
    }
    {
      map['location_ids'] = Variable<String>(
        $NotablePeopleTable.$converterlocationIds.toSql(locationIds),
      );
    }
    if (!nullToAbsent || characterId != null) {
      map['character_id'] = Variable<String>(characterId);
    }
    return map;
  }

  NotablePeopleCompanion toCompanion(bool nullToAbsent) {
    return NotablePeopleCompanion(
      id: Value(id),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      syncStatus: Value(syncStatus),
      name: Value(name),
      occupationId: occupationId == null && nullToAbsent
          ? const Value.absent()
          : Value(occupationId),
      description: description == null && nullToAbsent
          ? const Value.absent()
          : Value(description),
      speciesId: speciesId == null && nullToAbsent
          ? const Value.absent()
          : Value(speciesId),
      demographics: Value(demographics),
      locationIds: Value(locationIds),
      characterId: characterId == null && nullToAbsent
          ? const Value.absent()
          : Value(characterId),
    );
  }

  factory NotablePerson.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return NotablePerson(
      id: serializer.fromJson<String>(json['id']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
      syncStatus: serializer.fromJson<int>(json['syncStatus']),
      name: serializer.fromJson<String>(json['name']),
      occupationId: serializer.fromJson<String?>(json['occupationId']),
      description: serializer.fromJson<String?>(json['description']),
      speciesId: serializer.fromJson<String?>(json['speciesId']),
      demographics: serializer.fromJson<Demographics>(json['demographics']),
      locationIds: serializer.fromJson<List<RouteStop>>(json['locationIds']),
      characterId: serializer.fromJson<String?>(json['characterId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'createdAt': serializer.toJson<int>(createdAt),
      'updatedAt': serializer.toJson<int>(updatedAt),
      'syncStatus': serializer.toJson<int>(syncStatus),
      'name': serializer.toJson<String>(name),
      'occupationId': serializer.toJson<String?>(occupationId),
      'description': serializer.toJson<String?>(description),
      'speciesId': serializer.toJson<String?>(speciesId),
      'demographics': serializer.toJson<Demographics>(demographics),
      'locationIds': serializer.toJson<List<RouteStop>>(locationIds),
      'characterId': serializer.toJson<String?>(characterId),
    };
  }

  NotablePerson copyWith({
    String? id,
    int? createdAt,
    int? updatedAt,
    int? syncStatus,
    String? name,
    Value<String?> occupationId = const Value.absent(),
    Value<String?> description = const Value.absent(),
    Value<String?> speciesId = const Value.absent(),
    Demographics? demographics,
    List<RouteStop>? locationIds,
    Value<String?> characterId = const Value.absent(),
  }) => NotablePerson(
    id: id ?? this.id,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    syncStatus: syncStatus ?? this.syncStatus,
    name: name ?? this.name,
    occupationId: occupationId.present ? occupationId.value : this.occupationId,
    description: description.present ? description.value : this.description,
    speciesId: speciesId.present ? speciesId.value : this.speciesId,
    demographics: demographics ?? this.demographics,
    locationIds: locationIds ?? this.locationIds,
    characterId: characterId.present ? characterId.value : this.characterId,
  );
  NotablePerson copyWithCompanion(NotablePeopleCompanion data) {
    return NotablePerson(
      id: data.id.present ? data.id.value : this.id,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      syncStatus: data.syncStatus.present
          ? data.syncStatus.value
          : this.syncStatus,
      name: data.name.present ? data.name.value : this.name,
      occupationId: data.occupationId.present
          ? data.occupationId.value
          : this.occupationId,
      description: data.description.present
          ? data.description.value
          : this.description,
      speciesId: data.speciesId.present ? data.speciesId.value : this.speciesId,
      demographics: data.demographics.present
          ? data.demographics.value
          : this.demographics,
      locationIds: data.locationIds.present
          ? data.locationIds.value
          : this.locationIds,
      characterId: data.characterId.present
          ? data.characterId.value
          : this.characterId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('NotablePerson(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('name: $name, ')
          ..write('occupationId: $occupationId, ')
          ..write('description: $description, ')
          ..write('speciesId: $speciesId, ')
          ..write('demographics: $demographics, ')
          ..write('locationIds: $locationIds, ')
          ..write('characterId: $characterId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    createdAt,
    updatedAt,
    syncStatus,
    name,
    occupationId,
    description,
    speciesId,
    demographics,
    locationIds,
    characterId,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is NotablePerson &&
          other.id == this.id &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.syncStatus == this.syncStatus &&
          other.name == this.name &&
          other.occupationId == this.occupationId &&
          other.description == this.description &&
          other.speciesId == this.speciesId &&
          other.demographics == this.demographics &&
          other.locationIds == this.locationIds &&
          other.characterId == this.characterId);
}

class NotablePeopleCompanion extends UpdateCompanion<NotablePerson> {
  final Value<String> id;
  final Value<int> createdAt;
  final Value<int> updatedAt;
  final Value<int> syncStatus;
  final Value<String> name;
  final Value<String?> occupationId;
  final Value<String?> description;
  final Value<String?> speciesId;
  final Value<Demographics> demographics;
  final Value<List<RouteStop>> locationIds;
  final Value<String?> characterId;
  final Value<int> rowid;
  const NotablePeopleCompanion({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.name = const Value.absent(),
    this.occupationId = const Value.absent(),
    this.description = const Value.absent(),
    this.speciesId = const Value.absent(),
    this.demographics = const Value.absent(),
    this.locationIds = const Value.absent(),
    this.characterId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  NotablePeopleCompanion.insert({
    required String id,
    required int createdAt,
    required int updatedAt,
    this.syncStatus = const Value.absent(),
    required String name,
    this.occupationId = const Value.absent(),
    this.description = const Value.absent(),
    this.speciesId = const Value.absent(),
    this.demographics = const Value.absent(),
    this.locationIds = const Value.absent(),
    this.characterId = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt),
       name = Value(name);
  static Insertable<NotablePerson> custom({
    Expression<String>? id,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<int>? syncStatus,
    Expression<String>? name,
    Expression<String>? occupationId,
    Expression<String>? description,
    Expression<String>? speciesId,
    Expression<String>? demographics,
    Expression<String>? locationIds,
    Expression<String>? characterId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (name != null) 'name': name,
      if (occupationId != null) 'occupation_id': occupationId,
      if (description != null) 'description': description,
      if (speciesId != null) 'species_id': speciesId,
      if (demographics != null) 'demographics': demographics,
      if (locationIds != null) 'location_ids': locationIds,
      if (characterId != null) 'character_id': characterId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  NotablePeopleCompanion copyWith({
    Value<String>? id,
    Value<int>? createdAt,
    Value<int>? updatedAt,
    Value<int>? syncStatus,
    Value<String>? name,
    Value<String?>? occupationId,
    Value<String?>? description,
    Value<String?>? speciesId,
    Value<Demographics>? demographics,
    Value<List<RouteStop>>? locationIds,
    Value<String?>? characterId,
    Value<int>? rowid,
  }) {
    return NotablePeopleCompanion(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      syncStatus: syncStatus ?? this.syncStatus,
      name: name ?? this.name,
      occupationId: occupationId ?? this.occupationId,
      description: description ?? this.description,
      speciesId: speciesId ?? this.speciesId,
      demographics: demographics ?? this.demographics,
      locationIds: locationIds ?? this.locationIds,
      characterId: characterId ?? this.characterId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<int>(syncStatus.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (occupationId.present) {
      map['occupation_id'] = Variable<String>(occupationId.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (speciesId.present) {
      map['species_id'] = Variable<String>(speciesId.value);
    }
    if (demographics.present) {
      map['demographics'] = Variable<String>(
        $NotablePeopleTable.$converterdemographics.toSql(demographics.value),
      );
    }
    if (locationIds.present) {
      map['location_ids'] = Variable<String>(
        $NotablePeopleTable.$converterlocationIds.toSql(locationIds.value),
      );
    }
    if (characterId.present) {
      map['character_id'] = Variable<String>(characterId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('NotablePeopleCompanion(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('name: $name, ')
          ..write('occupationId: $occupationId, ')
          ..write('description: $description, ')
          ..write('speciesId: $speciesId, ')
          ..write('demographics: $demographics, ')
          ..write('locationIds: $locationIds, ')
          ..write('characterId: $characterId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AppSettingsTable extends AppSettings
    with TableInfo<$AppSettingsTable, AppSetting> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AppSettingsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _syncStatusMeta = const VerificationMeta(
    'syncStatus',
  );
  @override
  late final GeneratedColumn<int> syncStatus = GeneratedColumn<int>(
    'sync_status',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  @override
  late final GeneratedColumnWithTypeConverter<AppSettingType, String> type =
      GeneratedColumn<String>(
        'type',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<AppSettingType>($AppSettingsTable.$convertertype);
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _parentIdMeta = const VerificationMeta(
    'parentId',
  );
  @override
  late final GeneratedColumn<String> parentId = GeneratedColumn<String>(
    'parent_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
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
  static const VerificationMeta _abbrevMeta = const VerificationMeta('abbrev');
  @override
  late final GeneratedColumn<String> abbrev = GeneratedColumn<String>(
    'abbrev',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _iconMeta = const VerificationMeta('icon');
  @override
  late final GeneratedColumn<String> icon = GeneratedColumn<String>(
    'icon',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sortOrderMeta = const VerificationMeta(
    'sortOrder',
  );
  @override
  late final GeneratedColumn<int> sortOrder = GeneratedColumn<int>(
    'sort_order',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    createdAt,
    updatedAt,
    syncStatus,
    type,
    name,
    parentId,
    color,
    abbrev,
    icon,
    sortOrder,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'app_settings';
  @override
  VerificationContext validateIntegrity(
    Insertable<AppSetting> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('sync_status')) {
      context.handle(
        _syncStatusMeta,
        syncStatus.isAcceptableOrUnknown(data['sync_status']!, _syncStatusMeta),
      );
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('parent_id')) {
      context.handle(
        _parentIdMeta,
        parentId.isAcceptableOrUnknown(data['parent_id']!, _parentIdMeta),
      );
    }
    if (data.containsKey('color')) {
      context.handle(
        _colorMeta,
        color.isAcceptableOrUnknown(data['color']!, _colorMeta),
      );
    }
    if (data.containsKey('abbrev')) {
      context.handle(
        _abbrevMeta,
        abbrev.isAcceptableOrUnknown(data['abbrev']!, _abbrevMeta),
      );
    }
    if (data.containsKey('icon')) {
      context.handle(
        _iconMeta,
        icon.isAcceptableOrUnknown(data['icon']!, _iconMeta),
      );
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AppSetting map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AppSetting(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
      syncStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sync_status'],
      )!,
      type: $AppSettingsTable.$convertertype.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}type'],
        )!,
      ),
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      parentId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}parent_id'],
      ),
      color: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}color'],
      ),
      abbrev: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}abbrev'],
      ),
      icon: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}icon'],
      ),
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
      )!,
    );
  }

  @override
  $AppSettingsTable createAlias(String alias) {
    return $AppSettingsTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<AppSettingType, String, String> $convertertype =
      const EnumNameConverter<AppSettingType>(AppSettingType.values);
}

class AppSetting extends DataClass implements Insertable<AppSetting> {
  final String id;
  final int createdAt;
  final int updatedAt;
  final int syncStatus;
  final AppSettingType type;
  final String name;
  final String? parentId;
  final String? color;
  final String? abbrev;
  final String? icon;
  final int sortOrder;
  const AppSetting({
    required this.id,
    required this.createdAt,
    required this.updatedAt,
    required this.syncStatus,
    required this.type,
    required this.name,
    this.parentId,
    this.color,
    this.abbrev,
    this.icon,
    required this.sortOrder,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    map['sync_status'] = Variable<int>(syncStatus);
    {
      map['type'] = Variable<String>(
        $AppSettingsTable.$convertertype.toSql(type),
      );
    }
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || parentId != null) {
      map['parent_id'] = Variable<String>(parentId);
    }
    if (!nullToAbsent || color != null) {
      map['color'] = Variable<String>(color);
    }
    if (!nullToAbsent || abbrev != null) {
      map['abbrev'] = Variable<String>(abbrev);
    }
    if (!nullToAbsent || icon != null) {
      map['icon'] = Variable<String>(icon);
    }
    map['sort_order'] = Variable<int>(sortOrder);
    return map;
  }

  AppSettingsCompanion toCompanion(bool nullToAbsent) {
    return AppSettingsCompanion(
      id: Value(id),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      syncStatus: Value(syncStatus),
      type: Value(type),
      name: Value(name),
      parentId: parentId == null && nullToAbsent
          ? const Value.absent()
          : Value(parentId),
      color: color == null && nullToAbsent
          ? const Value.absent()
          : Value(color),
      abbrev: abbrev == null && nullToAbsent
          ? const Value.absent()
          : Value(abbrev),
      icon: icon == null && nullToAbsent ? const Value.absent() : Value(icon),
      sortOrder: Value(sortOrder),
    );
  }

  factory AppSetting.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AppSetting(
      id: serializer.fromJson<String>(json['id']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
      syncStatus: serializer.fromJson<int>(json['syncStatus']),
      type: $AppSettingsTable.$convertertype.fromJson(
        serializer.fromJson<String>(json['type']),
      ),
      name: serializer.fromJson<String>(json['name']),
      parentId: serializer.fromJson<String?>(json['parentId']),
      color: serializer.fromJson<String?>(json['color']),
      abbrev: serializer.fromJson<String?>(json['abbrev']),
      icon: serializer.fromJson<String?>(json['icon']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'createdAt': serializer.toJson<int>(createdAt),
      'updatedAt': serializer.toJson<int>(updatedAt),
      'syncStatus': serializer.toJson<int>(syncStatus),
      'type': serializer.toJson<String>(
        $AppSettingsTable.$convertertype.toJson(type),
      ),
      'name': serializer.toJson<String>(name),
      'parentId': serializer.toJson<String?>(parentId),
      'color': serializer.toJson<String?>(color),
      'abbrev': serializer.toJson<String?>(abbrev),
      'icon': serializer.toJson<String?>(icon),
      'sortOrder': serializer.toJson<int>(sortOrder),
    };
  }

  AppSetting copyWith({
    String? id,
    int? createdAt,
    int? updatedAt,
    int? syncStatus,
    AppSettingType? type,
    String? name,
    Value<String?> parentId = const Value.absent(),
    Value<String?> color = const Value.absent(),
    Value<String?> abbrev = const Value.absent(),
    Value<String?> icon = const Value.absent(),
    int? sortOrder,
  }) => AppSetting(
    id: id ?? this.id,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    syncStatus: syncStatus ?? this.syncStatus,
    type: type ?? this.type,
    name: name ?? this.name,
    parentId: parentId.present ? parentId.value : this.parentId,
    color: color.present ? color.value : this.color,
    abbrev: abbrev.present ? abbrev.value : this.abbrev,
    icon: icon.present ? icon.value : this.icon,
    sortOrder: sortOrder ?? this.sortOrder,
  );
  AppSetting copyWithCompanion(AppSettingsCompanion data) {
    return AppSetting(
      id: data.id.present ? data.id.value : this.id,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      syncStatus: data.syncStatus.present
          ? data.syncStatus.value
          : this.syncStatus,
      type: data.type.present ? data.type.value : this.type,
      name: data.name.present ? data.name.value : this.name,
      parentId: data.parentId.present ? data.parentId.value : this.parentId,
      color: data.color.present ? data.color.value : this.color,
      abbrev: data.abbrev.present ? data.abbrev.value : this.abbrev,
      icon: data.icon.present ? data.icon.value : this.icon,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AppSetting(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('type: $type, ')
          ..write('name: $name, ')
          ..write('parentId: $parentId, ')
          ..write('color: $color, ')
          ..write('abbrev: $abbrev, ')
          ..write('icon: $icon, ')
          ..write('sortOrder: $sortOrder')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    createdAt,
    updatedAt,
    syncStatus,
    type,
    name,
    parentId,
    color,
    abbrev,
    icon,
    sortOrder,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AppSetting &&
          other.id == this.id &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.syncStatus == this.syncStatus &&
          other.type == this.type &&
          other.name == this.name &&
          other.parentId == this.parentId &&
          other.color == this.color &&
          other.abbrev == this.abbrev &&
          other.icon == this.icon &&
          other.sortOrder == this.sortOrder);
}

class AppSettingsCompanion extends UpdateCompanion<AppSetting> {
  final Value<String> id;
  final Value<int> createdAt;
  final Value<int> updatedAt;
  final Value<int> syncStatus;
  final Value<AppSettingType> type;
  final Value<String> name;
  final Value<String?> parentId;
  final Value<String?> color;
  final Value<String?> abbrev;
  final Value<String?> icon;
  final Value<int> sortOrder;
  final Value<int> rowid;
  const AppSettingsCompanion({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.type = const Value.absent(),
    this.name = const Value.absent(),
    this.parentId = const Value.absent(),
    this.color = const Value.absent(),
    this.abbrev = const Value.absent(),
    this.icon = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AppSettingsCompanion.insert({
    required String id,
    required int createdAt,
    required int updatedAt,
    this.syncStatus = const Value.absent(),
    required AppSettingType type,
    required String name,
    this.parentId = const Value.absent(),
    this.color = const Value.absent(),
    this.abbrev = const Value.absent(),
    this.icon = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt),
       type = Value(type),
       name = Value(name);
  static Insertable<AppSetting> custom({
    Expression<String>? id,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<int>? syncStatus,
    Expression<String>? type,
    Expression<String>? name,
    Expression<String>? parentId,
    Expression<String>? color,
    Expression<String>? abbrev,
    Expression<String>? icon,
    Expression<int>? sortOrder,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (type != null) 'type': type,
      if (name != null) 'name': name,
      if (parentId != null) 'parent_id': parentId,
      if (color != null) 'color': color,
      if (abbrev != null) 'abbrev': abbrev,
      if (icon != null) 'icon': icon,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AppSettingsCompanion copyWith({
    Value<String>? id,
    Value<int>? createdAt,
    Value<int>? updatedAt,
    Value<int>? syncStatus,
    Value<AppSettingType>? type,
    Value<String>? name,
    Value<String?>? parentId,
    Value<String?>? color,
    Value<String?>? abbrev,
    Value<String?>? icon,
    Value<int>? sortOrder,
    Value<int>? rowid,
  }) {
    return AppSettingsCompanion(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      syncStatus: syncStatus ?? this.syncStatus,
      type: type ?? this.type,
      name: name ?? this.name,
      parentId: parentId ?? this.parentId,
      color: color ?? this.color,
      abbrev: abbrev ?? this.abbrev,
      icon: icon ?? this.icon,
      sortOrder: sortOrder ?? this.sortOrder,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<int>(syncStatus.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(
        $AppSettingsTable.$convertertype.toSql(type.value),
      );
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (parentId.present) {
      map['parent_id'] = Variable<String>(parentId.value);
    }
    if (color.present) {
      map['color'] = Variable<String>(color.value);
    }
    if (abbrev.present) {
      map['abbrev'] = Variable<String>(abbrev.value);
    }
    if (icon.present) {
      map['icon'] = Variable<String>(icon.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AppSettingsCompanion(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('type: $type, ')
          ..write('name: $name, ')
          ..write('parentId: $parentId, ')
          ..write('color: $color, ')
          ..write('abbrev: $abbrev, ')
          ..write('icon: $icon, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $BooksTable extends Books with TableInfo<$BooksTable, Book> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $BooksTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _syncStatusMeta = const VerificationMeta(
    'syncStatus',
  );
  @override
  late final GeneratedColumn<int> syncStatus = GeneratedColumn<int>(
    'sync_status',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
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
  static const VerificationMeta _seriesIdMeta = const VerificationMeta(
    'seriesId',
  );
  @override
  late final GeneratedColumn<String> seriesId = GeneratedColumn<String>(
    'series_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<List<String>, String> chapters =
      GeneratedColumn<String>(
        'chapters',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('[]'),
      ).withConverter<List<String>>($BooksTable.$converterchapters);
  static const VerificationMeta _authorMeta = const VerificationMeta('author');
  @override
  late final GeneratedColumn<String> author = GeneratedColumn<String>(
    'author',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _orderInSeriesMeta = const VerificationMeta(
    'orderInSeries',
  );
  @override
  late final GeneratedColumn<int> orderInSeries = GeneratedColumn<int>(
    'order_in_series',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    createdAt,
    updatedAt,
    syncStatus,
    title,
    seriesId,
    chapters,
    author,
    orderInSeries,
    description,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'books';
  @override
  VerificationContext validateIntegrity(
    Insertable<Book> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('sync_status')) {
      context.handle(
        _syncStatusMeta,
        syncStatus.isAcceptableOrUnknown(data['sync_status']!, _syncStatusMeta),
      );
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('series_id')) {
      context.handle(
        _seriesIdMeta,
        seriesId.isAcceptableOrUnknown(data['series_id']!, _seriesIdMeta),
      );
    }
    if (data.containsKey('author')) {
      context.handle(
        _authorMeta,
        author.isAcceptableOrUnknown(data['author']!, _authorMeta),
      );
    }
    if (data.containsKey('order_in_series')) {
      context.handle(
        _orderInSeriesMeta,
        orderInSeries.isAcceptableOrUnknown(
          data['order_in_series']!,
          _orderInSeriesMeta,
        ),
      );
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Book map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Book(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
      syncStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sync_status'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      seriesId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}series_id'],
      ),
      chapters: $BooksTable.$converterchapters.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}chapters'],
        )!,
      ),
      author: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}author'],
      ),
      orderInSeries: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}order_in_series'],
      ),
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      ),
    );
  }

  @override
  $BooksTable createAlias(String alias) {
    return $BooksTable(attachedDatabase, alias);
  }

  static TypeConverter<List<String>, String> $converterchapters =
      const StringListConverter();
}

class Book extends DataClass implements Insertable<Book> {
  final String id;
  final int createdAt;
  final int updatedAt;
  final int syncStatus;
  final String title;
  final String? seriesId;
  final List<String> chapters;
  final String? author;
  final int? orderInSeries;
  final String? description;
  const Book({
    required this.id,
    required this.createdAt,
    required this.updatedAt,
    required this.syncStatus,
    required this.title,
    this.seriesId,
    required this.chapters,
    this.author,
    this.orderInSeries,
    this.description,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    map['sync_status'] = Variable<int>(syncStatus);
    map['title'] = Variable<String>(title);
    if (!nullToAbsent || seriesId != null) {
      map['series_id'] = Variable<String>(seriesId);
    }
    {
      map['chapters'] = Variable<String>(
        $BooksTable.$converterchapters.toSql(chapters),
      );
    }
    if (!nullToAbsent || author != null) {
      map['author'] = Variable<String>(author);
    }
    if (!nullToAbsent || orderInSeries != null) {
      map['order_in_series'] = Variable<int>(orderInSeries);
    }
    if (!nullToAbsent || description != null) {
      map['description'] = Variable<String>(description);
    }
    return map;
  }

  BooksCompanion toCompanion(bool nullToAbsent) {
    return BooksCompanion(
      id: Value(id),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      syncStatus: Value(syncStatus),
      title: Value(title),
      seriesId: seriesId == null && nullToAbsent
          ? const Value.absent()
          : Value(seriesId),
      chapters: Value(chapters),
      author: author == null && nullToAbsent
          ? const Value.absent()
          : Value(author),
      orderInSeries: orderInSeries == null && nullToAbsent
          ? const Value.absent()
          : Value(orderInSeries),
      description: description == null && nullToAbsent
          ? const Value.absent()
          : Value(description),
    );
  }

  factory Book.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Book(
      id: serializer.fromJson<String>(json['id']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
      syncStatus: serializer.fromJson<int>(json['syncStatus']),
      title: serializer.fromJson<String>(json['title']),
      seriesId: serializer.fromJson<String?>(json['seriesId']),
      chapters: serializer.fromJson<List<String>>(json['chapters']),
      author: serializer.fromJson<String?>(json['author']),
      orderInSeries: serializer.fromJson<int?>(json['orderInSeries']),
      description: serializer.fromJson<String?>(json['description']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'createdAt': serializer.toJson<int>(createdAt),
      'updatedAt': serializer.toJson<int>(updatedAt),
      'syncStatus': serializer.toJson<int>(syncStatus),
      'title': serializer.toJson<String>(title),
      'seriesId': serializer.toJson<String?>(seriesId),
      'chapters': serializer.toJson<List<String>>(chapters),
      'author': serializer.toJson<String?>(author),
      'orderInSeries': serializer.toJson<int?>(orderInSeries),
      'description': serializer.toJson<String?>(description),
    };
  }

  Book copyWith({
    String? id,
    int? createdAt,
    int? updatedAt,
    int? syncStatus,
    String? title,
    Value<String?> seriesId = const Value.absent(),
    List<String>? chapters,
    Value<String?> author = const Value.absent(),
    Value<int?> orderInSeries = const Value.absent(),
    Value<String?> description = const Value.absent(),
  }) => Book(
    id: id ?? this.id,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    syncStatus: syncStatus ?? this.syncStatus,
    title: title ?? this.title,
    seriesId: seriesId.present ? seriesId.value : this.seriesId,
    chapters: chapters ?? this.chapters,
    author: author.present ? author.value : this.author,
    orderInSeries: orderInSeries.present
        ? orderInSeries.value
        : this.orderInSeries,
    description: description.present ? description.value : this.description,
  );
  Book copyWithCompanion(BooksCompanion data) {
    return Book(
      id: data.id.present ? data.id.value : this.id,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      syncStatus: data.syncStatus.present
          ? data.syncStatus.value
          : this.syncStatus,
      title: data.title.present ? data.title.value : this.title,
      seriesId: data.seriesId.present ? data.seriesId.value : this.seriesId,
      chapters: data.chapters.present ? data.chapters.value : this.chapters,
      author: data.author.present ? data.author.value : this.author,
      orderInSeries: data.orderInSeries.present
          ? data.orderInSeries.value
          : this.orderInSeries,
      description: data.description.present
          ? data.description.value
          : this.description,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Book(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('title: $title, ')
          ..write('seriesId: $seriesId, ')
          ..write('chapters: $chapters, ')
          ..write('author: $author, ')
          ..write('orderInSeries: $orderInSeries, ')
          ..write('description: $description')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    createdAt,
    updatedAt,
    syncStatus,
    title,
    seriesId,
    chapters,
    author,
    orderInSeries,
    description,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Book &&
          other.id == this.id &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.syncStatus == this.syncStatus &&
          other.title == this.title &&
          other.seriesId == this.seriesId &&
          other.chapters == this.chapters &&
          other.author == this.author &&
          other.orderInSeries == this.orderInSeries &&
          other.description == this.description);
}

class BooksCompanion extends UpdateCompanion<Book> {
  final Value<String> id;
  final Value<int> createdAt;
  final Value<int> updatedAt;
  final Value<int> syncStatus;
  final Value<String> title;
  final Value<String?> seriesId;
  final Value<List<String>> chapters;
  final Value<String?> author;
  final Value<int?> orderInSeries;
  final Value<String?> description;
  final Value<int> rowid;
  const BooksCompanion({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.title = const Value.absent(),
    this.seriesId = const Value.absent(),
    this.chapters = const Value.absent(),
    this.author = const Value.absent(),
    this.orderInSeries = const Value.absent(),
    this.description = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  BooksCompanion.insert({
    required String id,
    required int createdAt,
    required int updatedAt,
    this.syncStatus = const Value.absent(),
    required String title,
    this.seriesId = const Value.absent(),
    this.chapters = const Value.absent(),
    this.author = const Value.absent(),
    this.orderInSeries = const Value.absent(),
    this.description = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt),
       title = Value(title);
  static Insertable<Book> custom({
    Expression<String>? id,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<int>? syncStatus,
    Expression<String>? title,
    Expression<String>? seriesId,
    Expression<String>? chapters,
    Expression<String>? author,
    Expression<int>? orderInSeries,
    Expression<String>? description,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (title != null) 'title': title,
      if (seriesId != null) 'series_id': seriesId,
      if (chapters != null) 'chapters': chapters,
      if (author != null) 'author': author,
      if (orderInSeries != null) 'order_in_series': orderInSeries,
      if (description != null) 'description': description,
      if (rowid != null) 'rowid': rowid,
    });
  }

  BooksCompanion copyWith({
    Value<String>? id,
    Value<int>? createdAt,
    Value<int>? updatedAt,
    Value<int>? syncStatus,
    Value<String>? title,
    Value<String?>? seriesId,
    Value<List<String>>? chapters,
    Value<String?>? author,
    Value<int?>? orderInSeries,
    Value<String?>? description,
    Value<int>? rowid,
  }) {
    return BooksCompanion(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      syncStatus: syncStatus ?? this.syncStatus,
      title: title ?? this.title,
      seriesId: seriesId ?? this.seriesId,
      chapters: chapters ?? this.chapters,
      author: author ?? this.author,
      orderInSeries: orderInSeries ?? this.orderInSeries,
      description: description ?? this.description,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<int>(syncStatus.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (seriesId.present) {
      map['series_id'] = Variable<String>(seriesId.value);
    }
    if (chapters.present) {
      map['chapters'] = Variable<String>(
        $BooksTable.$converterchapters.toSql(chapters.value),
      );
    }
    if (author.present) {
      map['author'] = Variable<String>(author.value);
    }
    if (orderInSeries.present) {
      map['order_in_series'] = Variable<int>(orderInSeries.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('BooksCompanion(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('title: $title, ')
          ..write('seriesId: $seriesId, ')
          ..write('chapters: $chapters, ')
          ..write('author: $author, ')
          ..write('orderInSeries: $orderInSeries, ')
          ..write('description: $description, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $NotesTable extends Notes with TableInfo<$NotesTable, Note> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $NotesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _syncStatusMeta = const VerificationMeta(
    'syncStatus',
  );
  @override
  late final GeneratedColumn<int> syncStatus = GeneratedColumn<int>(
    'sync_status',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _bookIdMeta = const VerificationMeta('bookId');
  @override
  late final GeneratedColumn<String> bookId = GeneratedColumn<String>(
    'book_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _chapterMeta = const VerificationMeta(
    'chapter',
  );
  @override
  late final GeneratedColumn<String> chapter = GeneratedColumn<String>(
    'chapter',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _dateMeta = const VerificationMeta('date');
  @override
  late final GeneratedColumn<DateTime> date = GeneratedColumn<DateTime>(
    'date',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _bodyMeta = const VerificationMeta('body');
  @override
  late final GeneratedColumn<String> body = GeneratedColumn<String>(
    'body',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    createdAt,
    updatedAt,
    syncStatus,
    bookId,
    chapter,
    date,
    title,
    body,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'notes';
  @override
  VerificationContext validateIntegrity(
    Insertable<Note> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('sync_status')) {
      context.handle(
        _syncStatusMeta,
        syncStatus.isAcceptableOrUnknown(data['sync_status']!, _syncStatusMeta),
      );
    }
    if (data.containsKey('book_id')) {
      context.handle(
        _bookIdMeta,
        bookId.isAcceptableOrUnknown(data['book_id']!, _bookIdMeta),
      );
    }
    if (data.containsKey('chapter')) {
      context.handle(
        _chapterMeta,
        chapter.isAcceptableOrUnknown(data['chapter']!, _chapterMeta),
      );
    }
    if (data.containsKey('date')) {
      context.handle(
        _dateMeta,
        date.isAcceptableOrUnknown(data['date']!, _dateMeta),
      );
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    }
    if (data.containsKey('body')) {
      context.handle(
        _bodyMeta,
        body.isAcceptableOrUnknown(data['body']!, _bodyMeta),
      );
    } else if (isInserting) {
      context.missing(_bodyMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Note map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Note(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
      syncStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sync_status'],
      )!,
      bookId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}book_id'],
      ),
      chapter: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}chapter'],
      ),
      date: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}date'],
      ),
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      ),
      body: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}body'],
      )!,
    );
  }

  @override
  $NotesTable createAlias(String alias) {
    return $NotesTable(attachedDatabase, alias);
  }
}

class Note extends DataClass implements Insertable<Note> {
  final String id;
  final int createdAt;
  final int updatedAt;
  final int syncStatus;
  final String? bookId;
  final String? chapter;
  final DateTime? date;
  final String? title;
  final String body;
  const Note({
    required this.id,
    required this.createdAt,
    required this.updatedAt,
    required this.syncStatus,
    this.bookId,
    this.chapter,
    this.date,
    this.title,
    required this.body,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    map['sync_status'] = Variable<int>(syncStatus);
    if (!nullToAbsent || bookId != null) {
      map['book_id'] = Variable<String>(bookId);
    }
    if (!nullToAbsent || chapter != null) {
      map['chapter'] = Variable<String>(chapter);
    }
    if (!nullToAbsent || date != null) {
      map['date'] = Variable<DateTime>(date);
    }
    if (!nullToAbsent || title != null) {
      map['title'] = Variable<String>(title);
    }
    map['body'] = Variable<String>(body);
    return map;
  }

  NotesCompanion toCompanion(bool nullToAbsent) {
    return NotesCompanion(
      id: Value(id),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      syncStatus: Value(syncStatus),
      bookId: bookId == null && nullToAbsent
          ? const Value.absent()
          : Value(bookId),
      chapter: chapter == null && nullToAbsent
          ? const Value.absent()
          : Value(chapter),
      date: date == null && nullToAbsent ? const Value.absent() : Value(date),
      title: title == null && nullToAbsent
          ? const Value.absent()
          : Value(title),
      body: Value(body),
    );
  }

  factory Note.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Note(
      id: serializer.fromJson<String>(json['id']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
      syncStatus: serializer.fromJson<int>(json['syncStatus']),
      bookId: serializer.fromJson<String?>(json['bookId']),
      chapter: serializer.fromJson<String?>(json['chapter']),
      date: serializer.fromJson<DateTime?>(json['date']),
      title: serializer.fromJson<String?>(json['title']),
      body: serializer.fromJson<String>(json['body']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'createdAt': serializer.toJson<int>(createdAt),
      'updatedAt': serializer.toJson<int>(updatedAt),
      'syncStatus': serializer.toJson<int>(syncStatus),
      'bookId': serializer.toJson<String?>(bookId),
      'chapter': serializer.toJson<String?>(chapter),
      'date': serializer.toJson<DateTime?>(date),
      'title': serializer.toJson<String?>(title),
      'body': serializer.toJson<String>(body),
    };
  }

  Note copyWith({
    String? id,
    int? createdAt,
    int? updatedAt,
    int? syncStatus,
    Value<String?> bookId = const Value.absent(),
    Value<String?> chapter = const Value.absent(),
    Value<DateTime?> date = const Value.absent(),
    Value<String?> title = const Value.absent(),
    String? body,
  }) => Note(
    id: id ?? this.id,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    syncStatus: syncStatus ?? this.syncStatus,
    bookId: bookId.present ? bookId.value : this.bookId,
    chapter: chapter.present ? chapter.value : this.chapter,
    date: date.present ? date.value : this.date,
    title: title.present ? title.value : this.title,
    body: body ?? this.body,
  );
  Note copyWithCompanion(NotesCompanion data) {
    return Note(
      id: data.id.present ? data.id.value : this.id,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      syncStatus: data.syncStatus.present
          ? data.syncStatus.value
          : this.syncStatus,
      bookId: data.bookId.present ? data.bookId.value : this.bookId,
      chapter: data.chapter.present ? data.chapter.value : this.chapter,
      date: data.date.present ? data.date.value : this.date,
      title: data.title.present ? data.title.value : this.title,
      body: data.body.present ? data.body.value : this.body,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Note(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('bookId: $bookId, ')
          ..write('chapter: $chapter, ')
          ..write('date: $date, ')
          ..write('title: $title, ')
          ..write('body: $body')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    createdAt,
    updatedAt,
    syncStatus,
    bookId,
    chapter,
    date,
    title,
    body,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Note &&
          other.id == this.id &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.syncStatus == this.syncStatus &&
          other.bookId == this.bookId &&
          other.chapter == this.chapter &&
          other.date == this.date &&
          other.title == this.title &&
          other.body == this.body);
}

class NotesCompanion extends UpdateCompanion<Note> {
  final Value<String> id;
  final Value<int> createdAt;
  final Value<int> updatedAt;
  final Value<int> syncStatus;
  final Value<String?> bookId;
  final Value<String?> chapter;
  final Value<DateTime?> date;
  final Value<String?> title;
  final Value<String> body;
  final Value<int> rowid;
  const NotesCompanion({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.bookId = const Value.absent(),
    this.chapter = const Value.absent(),
    this.date = const Value.absent(),
    this.title = const Value.absent(),
    this.body = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  NotesCompanion.insert({
    required String id,
    required int createdAt,
    required int updatedAt,
    this.syncStatus = const Value.absent(),
    this.bookId = const Value.absent(),
    this.chapter = const Value.absent(),
    this.date = const Value.absent(),
    this.title = const Value.absent(),
    required String body,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt),
       body = Value(body);
  static Insertable<Note> custom({
    Expression<String>? id,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<int>? syncStatus,
    Expression<String>? bookId,
    Expression<String>? chapter,
    Expression<DateTime>? date,
    Expression<String>? title,
    Expression<String>? body,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (bookId != null) 'book_id': bookId,
      if (chapter != null) 'chapter': chapter,
      if (date != null) 'date': date,
      if (title != null) 'title': title,
      if (body != null) 'body': body,
      if (rowid != null) 'rowid': rowid,
    });
  }

  NotesCompanion copyWith({
    Value<String>? id,
    Value<int>? createdAt,
    Value<int>? updatedAt,
    Value<int>? syncStatus,
    Value<String?>? bookId,
    Value<String?>? chapter,
    Value<DateTime?>? date,
    Value<String?>? title,
    Value<String>? body,
    Value<int>? rowid,
  }) {
    return NotesCompanion(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      syncStatus: syncStatus ?? this.syncStatus,
      bookId: bookId ?? this.bookId,
      chapter: chapter ?? this.chapter,
      date: date ?? this.date,
      title: title ?? this.title,
      body: body ?? this.body,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<int>(syncStatus.value);
    }
    if (bookId.present) {
      map['book_id'] = Variable<String>(bookId.value);
    }
    if (chapter.present) {
      map['chapter'] = Variable<String>(chapter.value);
    }
    if (date.present) {
      map['date'] = Variable<DateTime>(date.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (body.present) {
      map['body'] = Variable<String>(body.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('NotesCompanion(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('bookId: $bookId, ')
          ..write('chapter: $chapter, ')
          ..write('date: $date, ')
          ..write('title: $title, ')
          ..write('body: $body, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $JournalsTable extends Journals with TableInfo<$JournalsTable, Journal> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $JournalsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _syncStatusMeta = const VerificationMeta(
    'syncStatus',
  );
  @override
  late final GeneratedColumn<int> syncStatus = GeneratedColumn<int>(
    'sync_status',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  @override
  late final GeneratedColumnWithTypeConverter<List<String>, String>
  characterIds = GeneratedColumn<String>(
    'character_ids',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  ).withConverter<List<String>>($JournalsTable.$convertercharacterIds);
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    createdAt,
    updatedAt,
    syncStatus,
    characterIds,
    title,
    description,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'journals';
  @override
  VerificationContext validateIntegrity(
    Insertable<Journal> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('sync_status')) {
      context.handle(
        _syncStatusMeta,
        syncStatus.isAcceptableOrUnknown(data['sync_status']!, _syncStatusMeta),
      );
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Journal map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Journal(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
      syncStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sync_status'],
      )!,
      characterIds: $JournalsTable.$convertercharacterIds.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}character_ids'],
        )!,
      ),
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      ),
    );
  }

  @override
  $JournalsTable createAlias(String alias) {
    return $JournalsTable(attachedDatabase, alias);
  }

  static TypeConverter<List<String>, String> $convertercharacterIds =
      const StringListConverter();
}

class Journal extends DataClass implements Insertable<Journal> {
  final String id;
  final int createdAt;
  final int updatedAt;
  final int syncStatus;
  final List<String> characterIds;
  final String title;
  final String? description;
  const Journal({
    required this.id,
    required this.createdAt,
    required this.updatedAt,
    required this.syncStatus,
    required this.characterIds,
    required this.title,
    this.description,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    map['sync_status'] = Variable<int>(syncStatus);
    {
      map['character_ids'] = Variable<String>(
        $JournalsTable.$convertercharacterIds.toSql(characterIds),
      );
    }
    map['title'] = Variable<String>(title);
    if (!nullToAbsent || description != null) {
      map['description'] = Variable<String>(description);
    }
    return map;
  }

  JournalsCompanion toCompanion(bool nullToAbsent) {
    return JournalsCompanion(
      id: Value(id),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      syncStatus: Value(syncStatus),
      characterIds: Value(characterIds),
      title: Value(title),
      description: description == null && nullToAbsent
          ? const Value.absent()
          : Value(description),
    );
  }

  factory Journal.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Journal(
      id: serializer.fromJson<String>(json['id']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
      syncStatus: serializer.fromJson<int>(json['syncStatus']),
      characterIds: serializer.fromJson<List<String>>(json['characterIds']),
      title: serializer.fromJson<String>(json['title']),
      description: serializer.fromJson<String?>(json['description']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'createdAt': serializer.toJson<int>(createdAt),
      'updatedAt': serializer.toJson<int>(updatedAt),
      'syncStatus': serializer.toJson<int>(syncStatus),
      'characterIds': serializer.toJson<List<String>>(characterIds),
      'title': serializer.toJson<String>(title),
      'description': serializer.toJson<String?>(description),
    };
  }

  Journal copyWith({
    String? id,
    int? createdAt,
    int? updatedAt,
    int? syncStatus,
    List<String>? characterIds,
    String? title,
    Value<String?> description = const Value.absent(),
  }) => Journal(
    id: id ?? this.id,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    syncStatus: syncStatus ?? this.syncStatus,
    characterIds: characterIds ?? this.characterIds,
    title: title ?? this.title,
    description: description.present ? description.value : this.description,
  );
  Journal copyWithCompanion(JournalsCompanion data) {
    return Journal(
      id: data.id.present ? data.id.value : this.id,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      syncStatus: data.syncStatus.present
          ? data.syncStatus.value
          : this.syncStatus,
      characterIds: data.characterIds.present
          ? data.characterIds.value
          : this.characterIds,
      title: data.title.present ? data.title.value : this.title,
      description: data.description.present
          ? data.description.value
          : this.description,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Journal(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('characterIds: $characterIds, ')
          ..write('title: $title, ')
          ..write('description: $description')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    createdAt,
    updatedAt,
    syncStatus,
    characterIds,
    title,
    description,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Journal &&
          other.id == this.id &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.syncStatus == this.syncStatus &&
          other.characterIds == this.characterIds &&
          other.title == this.title &&
          other.description == this.description);
}

class JournalsCompanion extends UpdateCompanion<Journal> {
  final Value<String> id;
  final Value<int> createdAt;
  final Value<int> updatedAt;
  final Value<int> syncStatus;
  final Value<List<String>> characterIds;
  final Value<String> title;
  final Value<String?> description;
  final Value<int> rowid;
  const JournalsCompanion({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.characterIds = const Value.absent(),
    this.title = const Value.absent(),
    this.description = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  JournalsCompanion.insert({
    required String id,
    required int createdAt,
    required int updatedAt,
    this.syncStatus = const Value.absent(),
    this.characterIds = const Value.absent(),
    required String title,
    this.description = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt),
       title = Value(title);
  static Insertable<Journal> custom({
    Expression<String>? id,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<int>? syncStatus,
    Expression<String>? characterIds,
    Expression<String>? title,
    Expression<String>? description,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (characterIds != null) 'character_ids': characterIds,
      if (title != null) 'title': title,
      if (description != null) 'description': description,
      if (rowid != null) 'rowid': rowid,
    });
  }

  JournalsCompanion copyWith({
    Value<String>? id,
    Value<int>? createdAt,
    Value<int>? updatedAt,
    Value<int>? syncStatus,
    Value<List<String>>? characterIds,
    Value<String>? title,
    Value<String?>? description,
    Value<int>? rowid,
  }) {
    return JournalsCompanion(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      syncStatus: syncStatus ?? this.syncStatus,
      characterIds: characterIds ?? this.characterIds,
      title: title ?? this.title,
      description: description ?? this.description,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<int>(syncStatus.value);
    }
    if (characterIds.present) {
      map['character_ids'] = Variable<String>(
        $JournalsTable.$convertercharacterIds.toSql(characterIds.value),
      );
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('JournalsCompanion(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('characterIds: $characterIds, ')
          ..write('title: $title, ')
          ..write('description: $description, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $JournalEntriesTable extends JournalEntries
    with TableInfo<$JournalEntriesTable, JournalEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $JournalEntriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _syncStatusMeta = const VerificationMeta(
    'syncStatus',
  );
  @override
  late final GeneratedColumn<int> syncStatus = GeneratedColumn<int>(
    'sync_status',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _journalIdMeta = const VerificationMeta(
    'journalId',
  );
  @override
  late final GeneratedColumn<String> journalId = GeneratedColumn<String>(
    'journal_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _orderMeta = const VerificationMeta('order');
  @override
  late final GeneratedColumn<int> order = GeneratedColumn<int>(
    'entry_order',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _authorIdMeta = const VerificationMeta(
    'authorId',
  );
  @override
  late final GeneratedColumn<String> authorId = GeneratedColumn<String>(
    'author_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _authorNameMeta = const VerificationMeta(
    'authorName',
  );
  @override
  late final GeneratedColumn<String> authorName = GeneratedColumn<String>(
    'author_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _dateLabelMeta = const VerificationMeta(
    'dateLabel',
  );
  @override
  late final GeneratedColumn<String> dateLabel = GeneratedColumn<String>(
    'date_label',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _bookIdMeta = const VerificationMeta('bookId');
  @override
  late final GeneratedColumn<String> bookId = GeneratedColumn<String>(
    'book_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _chapterMeta = const VerificationMeta(
    'chapter',
  );
  @override
  late final GeneratedColumn<String> chapter = GeneratedColumn<String>(
    'chapter',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _bodyMeta = const VerificationMeta('body');
  @override
  late final GeneratedColumn<String> body = GeneratedColumn<String>(
    'body',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<WritingStyle?, String>
  styleOverride = GeneratedColumn<String>(
    'style_override',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  ).withConverter<WritingStyle?>($JournalEntriesTable.$converterstyleOverriden);
  @override
  List<GeneratedColumn> get $columns => [
    id,
    createdAt,
    updatedAt,
    syncStatus,
    journalId,
    order,
    authorId,
    authorName,
    dateLabel,
    bookId,
    chapter,
    title,
    body,
    styleOverride,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'journal_entries';
  @override
  VerificationContext validateIntegrity(
    Insertable<JournalEntry> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('sync_status')) {
      context.handle(
        _syncStatusMeta,
        syncStatus.isAcceptableOrUnknown(data['sync_status']!, _syncStatusMeta),
      );
    }
    if (data.containsKey('journal_id')) {
      context.handle(
        _journalIdMeta,
        journalId.isAcceptableOrUnknown(data['journal_id']!, _journalIdMeta),
      );
    } else if (isInserting) {
      context.missing(_journalIdMeta);
    }
    if (data.containsKey('entry_order')) {
      context.handle(
        _orderMeta,
        order.isAcceptableOrUnknown(data['entry_order']!, _orderMeta),
      );
    } else if (isInserting) {
      context.missing(_orderMeta);
    }
    if (data.containsKey('author_id')) {
      context.handle(
        _authorIdMeta,
        authorId.isAcceptableOrUnknown(data['author_id']!, _authorIdMeta),
      );
    }
    if (data.containsKey('author_name')) {
      context.handle(
        _authorNameMeta,
        authorName.isAcceptableOrUnknown(data['author_name']!, _authorNameMeta),
      );
    }
    if (data.containsKey('date_label')) {
      context.handle(
        _dateLabelMeta,
        dateLabel.isAcceptableOrUnknown(data['date_label']!, _dateLabelMeta),
      );
    }
    if (data.containsKey('book_id')) {
      context.handle(
        _bookIdMeta,
        bookId.isAcceptableOrUnknown(data['book_id']!, _bookIdMeta),
      );
    }
    if (data.containsKey('chapter')) {
      context.handle(
        _chapterMeta,
        chapter.isAcceptableOrUnknown(data['chapter']!, _chapterMeta),
      );
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    }
    if (data.containsKey('body')) {
      context.handle(
        _bodyMeta,
        body.isAcceptableOrUnknown(data['body']!, _bodyMeta),
      );
    } else if (isInserting) {
      context.missing(_bodyMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  JournalEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return JournalEntry(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
      syncStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sync_status'],
      )!,
      journalId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}journal_id'],
      )!,
      order: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}entry_order'],
      )!,
      authorId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}author_id'],
      ),
      authorName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}author_name'],
      ),
      dateLabel: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}date_label'],
      ),
      bookId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}book_id'],
      ),
      chapter: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}chapter'],
      ),
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      ),
      body: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}body'],
      )!,
      styleOverride: $JournalEntriesTable.$converterstyleOverriden.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}style_override'],
        ),
      ),
    );
  }

  @override
  $JournalEntriesTable createAlias(String alias) {
    return $JournalEntriesTable(attachedDatabase, alias);
  }

  static TypeConverter<WritingStyle, String> $converterstyleOverride =
      const WritingStyleConverter();
  static TypeConverter<WritingStyle?, String?> $converterstyleOverriden =
      NullAwareTypeConverter.wrap($converterstyleOverride);
}

class JournalEntry extends DataClass implements Insertable<JournalEntry> {
  final String id;
  final int createdAt;
  final int updatedAt;
  final int syncStatus;
  final String journalId;
  final int order;
  final String? authorId;
  final String? authorName;
  final String? dateLabel;
  final String? bookId;
  final String? chapter;
  final String? title;
  final String body;
  final WritingStyle? styleOverride;
  const JournalEntry({
    required this.id,
    required this.createdAt,
    required this.updatedAt,
    required this.syncStatus,
    required this.journalId,
    required this.order,
    this.authorId,
    this.authorName,
    this.dateLabel,
    this.bookId,
    this.chapter,
    this.title,
    required this.body,
    this.styleOverride,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    map['sync_status'] = Variable<int>(syncStatus);
    map['journal_id'] = Variable<String>(journalId);
    map['entry_order'] = Variable<int>(order);
    if (!nullToAbsent || authorId != null) {
      map['author_id'] = Variable<String>(authorId);
    }
    if (!nullToAbsent || authorName != null) {
      map['author_name'] = Variable<String>(authorName);
    }
    if (!nullToAbsent || dateLabel != null) {
      map['date_label'] = Variable<String>(dateLabel);
    }
    if (!nullToAbsent || bookId != null) {
      map['book_id'] = Variable<String>(bookId);
    }
    if (!nullToAbsent || chapter != null) {
      map['chapter'] = Variable<String>(chapter);
    }
    if (!nullToAbsent || title != null) {
      map['title'] = Variable<String>(title);
    }
    map['body'] = Variable<String>(body);
    if (!nullToAbsent || styleOverride != null) {
      map['style_override'] = Variable<String>(
        $JournalEntriesTable.$converterstyleOverriden.toSql(styleOverride),
      );
    }
    return map;
  }

  JournalEntriesCompanion toCompanion(bool nullToAbsent) {
    return JournalEntriesCompanion(
      id: Value(id),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      syncStatus: Value(syncStatus),
      journalId: Value(journalId),
      order: Value(order),
      authorId: authorId == null && nullToAbsent
          ? const Value.absent()
          : Value(authorId),
      authorName: authorName == null && nullToAbsent
          ? const Value.absent()
          : Value(authorName),
      dateLabel: dateLabel == null && nullToAbsent
          ? const Value.absent()
          : Value(dateLabel),
      bookId: bookId == null && nullToAbsent
          ? const Value.absent()
          : Value(bookId),
      chapter: chapter == null && nullToAbsent
          ? const Value.absent()
          : Value(chapter),
      title: title == null && nullToAbsent
          ? const Value.absent()
          : Value(title),
      body: Value(body),
      styleOverride: styleOverride == null && nullToAbsent
          ? const Value.absent()
          : Value(styleOverride),
    );
  }

  factory JournalEntry.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return JournalEntry(
      id: serializer.fromJson<String>(json['id']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
      syncStatus: serializer.fromJson<int>(json['syncStatus']),
      journalId: serializer.fromJson<String>(json['journalId']),
      order: serializer.fromJson<int>(json['order']),
      authorId: serializer.fromJson<String?>(json['authorId']),
      authorName: serializer.fromJson<String?>(json['authorName']),
      dateLabel: serializer.fromJson<String?>(json['dateLabel']),
      bookId: serializer.fromJson<String?>(json['bookId']),
      chapter: serializer.fromJson<String?>(json['chapter']),
      title: serializer.fromJson<String?>(json['title']),
      body: serializer.fromJson<String>(json['body']),
      styleOverride: serializer.fromJson<WritingStyle?>(json['styleOverride']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'createdAt': serializer.toJson<int>(createdAt),
      'updatedAt': serializer.toJson<int>(updatedAt),
      'syncStatus': serializer.toJson<int>(syncStatus),
      'journalId': serializer.toJson<String>(journalId),
      'order': serializer.toJson<int>(order),
      'authorId': serializer.toJson<String?>(authorId),
      'authorName': serializer.toJson<String?>(authorName),
      'dateLabel': serializer.toJson<String?>(dateLabel),
      'bookId': serializer.toJson<String?>(bookId),
      'chapter': serializer.toJson<String?>(chapter),
      'title': serializer.toJson<String?>(title),
      'body': serializer.toJson<String>(body),
      'styleOverride': serializer.toJson<WritingStyle?>(styleOverride),
    };
  }

  JournalEntry copyWith({
    String? id,
    int? createdAt,
    int? updatedAt,
    int? syncStatus,
    String? journalId,
    int? order,
    Value<String?> authorId = const Value.absent(),
    Value<String?> authorName = const Value.absent(),
    Value<String?> dateLabel = const Value.absent(),
    Value<String?> bookId = const Value.absent(),
    Value<String?> chapter = const Value.absent(),
    Value<String?> title = const Value.absent(),
    String? body,
    Value<WritingStyle?> styleOverride = const Value.absent(),
  }) => JournalEntry(
    id: id ?? this.id,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    syncStatus: syncStatus ?? this.syncStatus,
    journalId: journalId ?? this.journalId,
    order: order ?? this.order,
    authorId: authorId.present ? authorId.value : this.authorId,
    authorName: authorName.present ? authorName.value : this.authorName,
    dateLabel: dateLabel.present ? dateLabel.value : this.dateLabel,
    bookId: bookId.present ? bookId.value : this.bookId,
    chapter: chapter.present ? chapter.value : this.chapter,
    title: title.present ? title.value : this.title,
    body: body ?? this.body,
    styleOverride: styleOverride.present
        ? styleOverride.value
        : this.styleOverride,
  );
  JournalEntry copyWithCompanion(JournalEntriesCompanion data) {
    return JournalEntry(
      id: data.id.present ? data.id.value : this.id,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      syncStatus: data.syncStatus.present
          ? data.syncStatus.value
          : this.syncStatus,
      journalId: data.journalId.present ? data.journalId.value : this.journalId,
      order: data.order.present ? data.order.value : this.order,
      authorId: data.authorId.present ? data.authorId.value : this.authorId,
      authorName: data.authorName.present
          ? data.authorName.value
          : this.authorName,
      dateLabel: data.dateLabel.present ? data.dateLabel.value : this.dateLabel,
      bookId: data.bookId.present ? data.bookId.value : this.bookId,
      chapter: data.chapter.present ? data.chapter.value : this.chapter,
      title: data.title.present ? data.title.value : this.title,
      body: data.body.present ? data.body.value : this.body,
      styleOverride: data.styleOverride.present
          ? data.styleOverride.value
          : this.styleOverride,
    );
  }

  @override
  String toString() {
    return (StringBuffer('JournalEntry(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('journalId: $journalId, ')
          ..write('order: $order, ')
          ..write('authorId: $authorId, ')
          ..write('authorName: $authorName, ')
          ..write('dateLabel: $dateLabel, ')
          ..write('bookId: $bookId, ')
          ..write('chapter: $chapter, ')
          ..write('title: $title, ')
          ..write('body: $body, ')
          ..write('styleOverride: $styleOverride')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    createdAt,
    updatedAt,
    syncStatus,
    journalId,
    order,
    authorId,
    authorName,
    dateLabel,
    bookId,
    chapter,
    title,
    body,
    styleOverride,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is JournalEntry &&
          other.id == this.id &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.syncStatus == this.syncStatus &&
          other.journalId == this.journalId &&
          other.order == this.order &&
          other.authorId == this.authorId &&
          other.authorName == this.authorName &&
          other.dateLabel == this.dateLabel &&
          other.bookId == this.bookId &&
          other.chapter == this.chapter &&
          other.title == this.title &&
          other.body == this.body &&
          other.styleOverride == this.styleOverride);
}

class JournalEntriesCompanion extends UpdateCompanion<JournalEntry> {
  final Value<String> id;
  final Value<int> createdAt;
  final Value<int> updatedAt;
  final Value<int> syncStatus;
  final Value<String> journalId;
  final Value<int> order;
  final Value<String?> authorId;
  final Value<String?> authorName;
  final Value<String?> dateLabel;
  final Value<String?> bookId;
  final Value<String?> chapter;
  final Value<String?> title;
  final Value<String> body;
  final Value<WritingStyle?> styleOverride;
  final Value<int> rowid;
  const JournalEntriesCompanion({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.journalId = const Value.absent(),
    this.order = const Value.absent(),
    this.authorId = const Value.absent(),
    this.authorName = const Value.absent(),
    this.dateLabel = const Value.absent(),
    this.bookId = const Value.absent(),
    this.chapter = const Value.absent(),
    this.title = const Value.absent(),
    this.body = const Value.absent(),
    this.styleOverride = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  JournalEntriesCompanion.insert({
    required String id,
    required int createdAt,
    required int updatedAt,
    this.syncStatus = const Value.absent(),
    required String journalId,
    required int order,
    this.authorId = const Value.absent(),
    this.authorName = const Value.absent(),
    this.dateLabel = const Value.absent(),
    this.bookId = const Value.absent(),
    this.chapter = const Value.absent(),
    this.title = const Value.absent(),
    required String body,
    this.styleOverride = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt),
       journalId = Value(journalId),
       order = Value(order),
       body = Value(body);
  static Insertable<JournalEntry> custom({
    Expression<String>? id,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<int>? syncStatus,
    Expression<String>? journalId,
    Expression<int>? order,
    Expression<String>? authorId,
    Expression<String>? authorName,
    Expression<String>? dateLabel,
    Expression<String>? bookId,
    Expression<String>? chapter,
    Expression<String>? title,
    Expression<String>? body,
    Expression<String>? styleOverride,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (journalId != null) 'journal_id': journalId,
      if (order != null) 'entry_order': order,
      if (authorId != null) 'author_id': authorId,
      if (authorName != null) 'author_name': authorName,
      if (dateLabel != null) 'date_label': dateLabel,
      if (bookId != null) 'book_id': bookId,
      if (chapter != null) 'chapter': chapter,
      if (title != null) 'title': title,
      if (body != null) 'body': body,
      if (styleOverride != null) 'style_override': styleOverride,
      if (rowid != null) 'rowid': rowid,
    });
  }

  JournalEntriesCompanion copyWith({
    Value<String>? id,
    Value<int>? createdAt,
    Value<int>? updatedAt,
    Value<int>? syncStatus,
    Value<String>? journalId,
    Value<int>? order,
    Value<String?>? authorId,
    Value<String?>? authorName,
    Value<String?>? dateLabel,
    Value<String?>? bookId,
    Value<String?>? chapter,
    Value<String?>? title,
    Value<String>? body,
    Value<WritingStyle?>? styleOverride,
    Value<int>? rowid,
  }) {
    return JournalEntriesCompanion(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      syncStatus: syncStatus ?? this.syncStatus,
      journalId: journalId ?? this.journalId,
      order: order ?? this.order,
      authorId: authorId ?? this.authorId,
      authorName: authorName ?? this.authorName,
      dateLabel: dateLabel ?? this.dateLabel,
      bookId: bookId ?? this.bookId,
      chapter: chapter ?? this.chapter,
      title: title ?? this.title,
      body: body ?? this.body,
      styleOverride: styleOverride ?? this.styleOverride,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<int>(syncStatus.value);
    }
    if (journalId.present) {
      map['journal_id'] = Variable<String>(journalId.value);
    }
    if (order.present) {
      map['entry_order'] = Variable<int>(order.value);
    }
    if (authorId.present) {
      map['author_id'] = Variable<String>(authorId.value);
    }
    if (authorName.present) {
      map['author_name'] = Variable<String>(authorName.value);
    }
    if (dateLabel.present) {
      map['date_label'] = Variable<String>(dateLabel.value);
    }
    if (bookId.present) {
      map['book_id'] = Variable<String>(bookId.value);
    }
    if (chapter.present) {
      map['chapter'] = Variable<String>(chapter.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (body.present) {
      map['body'] = Variable<String>(body.value);
    }
    if (styleOverride.present) {
      map['style_override'] = Variable<String>(
        $JournalEntriesTable.$converterstyleOverriden.toSql(
          styleOverride.value,
        ),
      );
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('JournalEntriesCompanion(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('journalId: $journalId, ')
          ..write('order: $order, ')
          ..write('authorId: $authorId, ')
          ..write('authorName: $authorName, ')
          ..write('dateLabel: $dateLabel, ')
          ..write('bookId: $bookId, ')
          ..write('chapter: $chapter, ')
          ..write('title: $title, ')
          ..write('body: $body, ')
          ..write('styleOverride: $styleOverride, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $CharactersTable characters = $CharactersTable(this);
  late final $ClassesTable classes = $ClassesTable(this);
  late final $TitlesTable titles = $TitlesTable(this);
  late final $ItemsTable items = $ItemsTable(this);
  late final $AbilitiesTable abilities = $AbilitiesTable(this);
  late final $SnapshotsTable snapshots = $SnapshotsTable(this);
  late final $LocationsTable locations = $LocationsTable(this);
  late final $NotablePeopleTable notablePeople = $NotablePeopleTable(this);
  late final $AppSettingsTable appSettings = $AppSettingsTable(this);
  late final $BooksTable books = $BooksTable(this);
  late final $NotesTable notes = $NotesTable(this);
  late final $JournalsTable journals = $JournalsTable(this);
  late final $JournalEntriesTable journalEntries = $JournalEntriesTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    characters,
    classes,
    titles,
    items,
    abilities,
    snapshots,
    locations,
    notablePeople,
    appSettings,
    books,
    notes,
    journals,
    journalEntries,
  ];
}

typedef $$CharactersTableCreateCompanionBuilder =
    CharactersCompanion Function({
      required String id,
      required int createdAt,
      required int updatedAt,
      Value<int> syncStatus,
      required String name,
      required StatBlock baseStats,
      Value<int> currentTier,
      Value<int> level,
      required String classId,
      Value<CharacterType> type,
      Value<List<String>> titleIds,
      Value<List<String>> equippedItems,
      Value<List<AssignedAbility>> abilities,
      Value<String?> speciesId,
      Value<Demographics> demographics,
      Value<List<LootEntry>> loot,
      Value<List<HomeHistoryEntry>> homeHistory,
      Value<List<PlaceEvent>> places,
      Value<String?> introducedBookId,
      Value<String?> introducedChapter,
      Value<WritingStyle?> writingStyle,
      Value<int> rowid,
    });
typedef $$CharactersTableUpdateCompanionBuilder =
    CharactersCompanion Function({
      Value<String> id,
      Value<int> createdAt,
      Value<int> updatedAt,
      Value<int> syncStatus,
      Value<String> name,
      Value<StatBlock> baseStats,
      Value<int> currentTier,
      Value<int> level,
      Value<String> classId,
      Value<CharacterType> type,
      Value<List<String>> titleIds,
      Value<List<String>> equippedItems,
      Value<List<AssignedAbility>> abilities,
      Value<String?> speciesId,
      Value<Demographics> demographics,
      Value<List<LootEntry>> loot,
      Value<List<HomeHistoryEntry>> homeHistory,
      Value<List<PlaceEvent>> places,
      Value<String?> introducedBookId,
      Value<String?> introducedChapter,
      Value<WritingStyle?> writingStyle,
      Value<int> rowid,
    });

class $$CharactersTableFilterComposer
    extends Composer<_$AppDatabase, $CharactersTable> {
  $$CharactersTableFilterComposer({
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

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<StatBlock, StatBlock, String> get baseStats =>
      $composableBuilder(
        column: $table.baseStats,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<int> get currentTier => $composableBuilder(
    column: $table.currentTier,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get level => $composableBuilder(
    column: $table.level,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get classId => $composableBuilder(
    column: $table.classId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<CharacterType, CharacterType, String>
  get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<List<String>, List<String>, String>
  get titleIds => $composableBuilder(
    column: $table.titleIds,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<List<String>, List<String>, String>
  get equippedItems => $composableBuilder(
    column: $table.equippedItems,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<
    List<AssignedAbility>,
    List<AssignedAbility>,
    String
  >
  get abilities => $composableBuilder(
    column: $table.abilities,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<String> get speciesId => $composableBuilder(
    column: $table.speciesId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<Demographics, Demographics, String>
  get demographics => $composableBuilder(
    column: $table.demographics,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<List<LootEntry>, List<LootEntry>, String>
  get loot => $composableBuilder(
    column: $table.loot,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<
    List<HomeHistoryEntry>,
    List<HomeHistoryEntry>,
    String
  >
  get homeHistory => $composableBuilder(
    column: $table.homeHistory,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<List<PlaceEvent>, List<PlaceEvent>, String>
  get places => $composableBuilder(
    column: $table.places,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<String> get introducedBookId => $composableBuilder(
    column: $table.introducedBookId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get introducedChapter => $composableBuilder(
    column: $table.introducedChapter,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<WritingStyle?, WritingStyle, String>
  get writingStyle => $composableBuilder(
    column: $table.writingStyle,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );
}

class $$CharactersTableOrderingComposer
    extends Composer<_$AppDatabase, $CharactersTable> {
  $$CharactersTableOrderingComposer({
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

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get baseStats => $composableBuilder(
    column: $table.baseStats,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get currentTier => $composableBuilder(
    column: $table.currentTier,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get level => $composableBuilder(
    column: $table.level,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get classId => $composableBuilder(
    column: $table.classId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get titleIds => $composableBuilder(
    column: $table.titleIds,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get equippedItems => $composableBuilder(
    column: $table.equippedItems,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get abilities => $composableBuilder(
    column: $table.abilities,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get speciesId => $composableBuilder(
    column: $table.speciesId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get demographics => $composableBuilder(
    column: $table.demographics,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get loot => $composableBuilder(
    column: $table.loot,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get homeHistory => $composableBuilder(
    column: $table.homeHistory,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get places => $composableBuilder(
    column: $table.places,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get introducedBookId => $composableBuilder(
    column: $table.introducedBookId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get introducedChapter => $composableBuilder(
    column: $table.introducedChapter,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get writingStyle => $composableBuilder(
    column: $table.writingStyle,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CharactersTableAnnotationComposer
    extends Composer<_$AppDatabase, $CharactersTable> {
  $$CharactersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<int> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => column,
  );

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumnWithTypeConverter<StatBlock, String> get baseStats =>
      $composableBuilder(column: $table.baseStats, builder: (column) => column);

  GeneratedColumn<int> get currentTier => $composableBuilder(
    column: $table.currentTier,
    builder: (column) => column,
  );

  GeneratedColumn<int> get level =>
      $composableBuilder(column: $table.level, builder: (column) => column);

  GeneratedColumn<String> get classId =>
      $composableBuilder(column: $table.classId, builder: (column) => column);

  GeneratedColumnWithTypeConverter<CharacterType, String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumnWithTypeConverter<List<String>, String> get titleIds =>
      $composableBuilder(column: $table.titleIds, builder: (column) => column);

  GeneratedColumnWithTypeConverter<List<String>, String> get equippedItems =>
      $composableBuilder(
        column: $table.equippedItems,
        builder: (column) => column,
      );

  GeneratedColumnWithTypeConverter<List<AssignedAbility>, String>
  get abilities =>
      $composableBuilder(column: $table.abilities, builder: (column) => column);

  GeneratedColumn<String> get speciesId =>
      $composableBuilder(column: $table.speciesId, builder: (column) => column);

  GeneratedColumnWithTypeConverter<Demographics, String> get demographics =>
      $composableBuilder(
        column: $table.demographics,
        builder: (column) => column,
      );

  GeneratedColumnWithTypeConverter<List<LootEntry>, String> get loot =>
      $composableBuilder(column: $table.loot, builder: (column) => column);

  GeneratedColumnWithTypeConverter<List<HomeHistoryEntry>, String>
  get homeHistory => $composableBuilder(
    column: $table.homeHistory,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<List<PlaceEvent>, String> get places =>
      $composableBuilder(column: $table.places, builder: (column) => column);

  GeneratedColumn<String> get introducedBookId => $composableBuilder(
    column: $table.introducedBookId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get introducedChapter => $composableBuilder(
    column: $table.introducedChapter,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<WritingStyle?, String> get writingStyle =>
      $composableBuilder(
        column: $table.writingStyle,
        builder: (column) => column,
      );
}

class $$CharactersTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CharactersTable,
          Character,
          $$CharactersTableFilterComposer,
          $$CharactersTableOrderingComposer,
          $$CharactersTableAnnotationComposer,
          $$CharactersTableCreateCompanionBuilder,
          $$CharactersTableUpdateCompanionBuilder,
          (
            Character,
            BaseReferences<_$AppDatabase, $CharactersTable, Character>,
          ),
          Character,
          PrefetchHooks Function()
        > {
  $$CharactersTableTableManager(_$AppDatabase db, $CharactersTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CharactersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CharactersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CharactersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> syncStatus = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<StatBlock> baseStats = const Value.absent(),
                Value<int> currentTier = const Value.absent(),
                Value<int> level = const Value.absent(),
                Value<String> classId = const Value.absent(),
                Value<CharacterType> type = const Value.absent(),
                Value<List<String>> titleIds = const Value.absent(),
                Value<List<String>> equippedItems = const Value.absent(),
                Value<List<AssignedAbility>> abilities = const Value.absent(),
                Value<String?> speciesId = const Value.absent(),
                Value<Demographics> demographics = const Value.absent(),
                Value<List<LootEntry>> loot = const Value.absent(),
                Value<List<HomeHistoryEntry>> homeHistory =
                    const Value.absent(),
                Value<List<PlaceEvent>> places = const Value.absent(),
                Value<String?> introducedBookId = const Value.absent(),
                Value<String?> introducedChapter = const Value.absent(),
                Value<WritingStyle?> writingStyle = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CharactersCompanion(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                syncStatus: syncStatus,
                name: name,
                baseStats: baseStats,
                currentTier: currentTier,
                level: level,
                classId: classId,
                type: type,
                titleIds: titleIds,
                equippedItems: equippedItems,
                abilities: abilities,
                speciesId: speciesId,
                demographics: demographics,
                loot: loot,
                homeHistory: homeHistory,
                places: places,
                introducedBookId: introducedBookId,
                introducedChapter: introducedChapter,
                writingStyle: writingStyle,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required int createdAt,
                required int updatedAt,
                Value<int> syncStatus = const Value.absent(),
                required String name,
                required StatBlock baseStats,
                Value<int> currentTier = const Value.absent(),
                Value<int> level = const Value.absent(),
                required String classId,
                Value<CharacterType> type = const Value.absent(),
                Value<List<String>> titleIds = const Value.absent(),
                Value<List<String>> equippedItems = const Value.absent(),
                Value<List<AssignedAbility>> abilities = const Value.absent(),
                Value<String?> speciesId = const Value.absent(),
                Value<Demographics> demographics = const Value.absent(),
                Value<List<LootEntry>> loot = const Value.absent(),
                Value<List<HomeHistoryEntry>> homeHistory =
                    const Value.absent(),
                Value<List<PlaceEvent>> places = const Value.absent(),
                Value<String?> introducedBookId = const Value.absent(),
                Value<String?> introducedChapter = const Value.absent(),
                Value<WritingStyle?> writingStyle = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CharactersCompanion.insert(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                syncStatus: syncStatus,
                name: name,
                baseStats: baseStats,
                currentTier: currentTier,
                level: level,
                classId: classId,
                type: type,
                titleIds: titleIds,
                equippedItems: equippedItems,
                abilities: abilities,
                speciesId: speciesId,
                demographics: demographics,
                loot: loot,
                homeHistory: homeHistory,
                places: places,
                introducedBookId: introducedBookId,
                introducedChapter: introducedChapter,
                writingStyle: writingStyle,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CharactersTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CharactersTable,
      Character,
      $$CharactersTableFilterComposer,
      $$CharactersTableOrderingComposer,
      $$CharactersTableAnnotationComposer,
      $$CharactersTableCreateCompanionBuilder,
      $$CharactersTableUpdateCompanionBuilder,
      (Character, BaseReferences<_$AppDatabase, $CharactersTable, Character>),
      Character,
      PrefetchHooks Function()
    >;
typedef $$ClassesTableCreateCompanionBuilder =
    ClassesCompanion Function({
      required String id,
      required int createdAt,
      required int updatedAt,
      Value<int> syncStatus,
      required String name,
      required StatBlock statGrowth,
      required String rarityId,
      Value<int> rowid,
    });
typedef $$ClassesTableUpdateCompanionBuilder =
    ClassesCompanion Function({
      Value<String> id,
      Value<int> createdAt,
      Value<int> updatedAt,
      Value<int> syncStatus,
      Value<String> name,
      Value<StatBlock> statGrowth,
      Value<String> rarityId,
      Value<int> rowid,
    });

class $$ClassesTableFilterComposer
    extends Composer<_$AppDatabase, $ClassesTable> {
  $$ClassesTableFilterComposer({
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

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<StatBlock, StatBlock, String> get statGrowth =>
      $composableBuilder(
        column: $table.statGrowth,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<String> get rarityId => $composableBuilder(
    column: $table.rarityId,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ClassesTableOrderingComposer
    extends Composer<_$AppDatabase, $ClassesTable> {
  $$ClassesTableOrderingComposer({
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

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get statGrowth => $composableBuilder(
    column: $table.statGrowth,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get rarityId => $composableBuilder(
    column: $table.rarityId,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ClassesTableAnnotationComposer
    extends Composer<_$AppDatabase, $ClassesTable> {
  $$ClassesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<int> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => column,
  );

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumnWithTypeConverter<StatBlock, String> get statGrowth =>
      $composableBuilder(
        column: $table.statGrowth,
        builder: (column) => column,
      );

  GeneratedColumn<String> get rarityId =>
      $composableBuilder(column: $table.rarityId, builder: (column) => column);
}

class $$ClassesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ClassesTable,
          RpgClass,
          $$ClassesTableFilterComposer,
          $$ClassesTableOrderingComposer,
          $$ClassesTableAnnotationComposer,
          $$ClassesTableCreateCompanionBuilder,
          $$ClassesTableUpdateCompanionBuilder,
          (RpgClass, BaseReferences<_$AppDatabase, $ClassesTable, RpgClass>),
          RpgClass,
          PrefetchHooks Function()
        > {
  $$ClassesTableTableManager(_$AppDatabase db, $ClassesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ClassesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ClassesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ClassesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> syncStatus = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<StatBlock> statGrowth = const Value.absent(),
                Value<String> rarityId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ClassesCompanion(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                syncStatus: syncStatus,
                name: name,
                statGrowth: statGrowth,
                rarityId: rarityId,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required int createdAt,
                required int updatedAt,
                Value<int> syncStatus = const Value.absent(),
                required String name,
                required StatBlock statGrowth,
                required String rarityId,
                Value<int> rowid = const Value.absent(),
              }) => ClassesCompanion.insert(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                syncStatus: syncStatus,
                name: name,
                statGrowth: statGrowth,
                rarityId: rarityId,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ClassesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ClassesTable,
      RpgClass,
      $$ClassesTableFilterComposer,
      $$ClassesTableOrderingComposer,
      $$ClassesTableAnnotationComposer,
      $$ClassesTableCreateCompanionBuilder,
      $$ClassesTableUpdateCompanionBuilder,
      (RpgClass, BaseReferences<_$AppDatabase, $ClassesTable, RpgClass>),
      RpgClass,
      PrefetchHooks Function()
    >;
typedef $$TitlesTableCreateCompanionBuilder =
    TitlesCompanion Function({
      required String id,
      required int createdAt,
      required int updatedAt,
      Value<int> syncStatus,
      required String name,
      Value<Map<String, double>> percentModifiers,
      Value<Map<String, double>> flatModifiers,
      Value<int> rowid,
    });
typedef $$TitlesTableUpdateCompanionBuilder =
    TitlesCompanion Function({
      Value<String> id,
      Value<int> createdAt,
      Value<int> updatedAt,
      Value<int> syncStatus,
      Value<String> name,
      Value<Map<String, double>> percentModifiers,
      Value<Map<String, double>> flatModifiers,
      Value<int> rowid,
    });

class $$TitlesTableFilterComposer
    extends Composer<_$AppDatabase, $TitlesTable> {
  $$TitlesTableFilterComposer({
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

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<
    Map<String, double>,
    Map<String, double>,
    String
  >
  get percentModifiers => $composableBuilder(
    column: $table.percentModifiers,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<
    Map<String, double>,
    Map<String, double>,
    String
  >
  get flatModifiers => $composableBuilder(
    column: $table.flatModifiers,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );
}

class $$TitlesTableOrderingComposer
    extends Composer<_$AppDatabase, $TitlesTable> {
  $$TitlesTableOrderingComposer({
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

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get percentModifiers => $composableBuilder(
    column: $table.percentModifiers,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get flatModifiers => $composableBuilder(
    column: $table.flatModifiers,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TitlesTableAnnotationComposer
    extends Composer<_$AppDatabase, $TitlesTable> {
  $$TitlesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<int> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => column,
  );

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumnWithTypeConverter<Map<String, double>, String>
  get percentModifiers => $composableBuilder(
    column: $table.percentModifiers,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<Map<String, double>, String>
  get flatModifiers => $composableBuilder(
    column: $table.flatModifiers,
    builder: (column) => column,
  );
}

class $$TitlesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TitlesTable,
          Title,
          $$TitlesTableFilterComposer,
          $$TitlesTableOrderingComposer,
          $$TitlesTableAnnotationComposer,
          $$TitlesTableCreateCompanionBuilder,
          $$TitlesTableUpdateCompanionBuilder,
          (Title, BaseReferences<_$AppDatabase, $TitlesTable, Title>),
          Title,
          PrefetchHooks Function()
        > {
  $$TitlesTableTableManager(_$AppDatabase db, $TitlesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TitlesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TitlesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TitlesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> syncStatus = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<Map<String, double>> percentModifiers =
                    const Value.absent(),
                Value<Map<String, double>> flatModifiers = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TitlesCompanion(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                syncStatus: syncStatus,
                name: name,
                percentModifiers: percentModifiers,
                flatModifiers: flatModifiers,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required int createdAt,
                required int updatedAt,
                Value<int> syncStatus = const Value.absent(),
                required String name,
                Value<Map<String, double>> percentModifiers =
                    const Value.absent(),
                Value<Map<String, double>> flatModifiers = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TitlesCompanion.insert(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                syncStatus: syncStatus,
                name: name,
                percentModifiers: percentModifiers,
                flatModifiers: flatModifiers,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$TitlesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TitlesTable,
      Title,
      $$TitlesTableFilterComposer,
      $$TitlesTableOrderingComposer,
      $$TitlesTableAnnotationComposer,
      $$TitlesTableCreateCompanionBuilder,
      $$TitlesTableUpdateCompanionBuilder,
      (Title, BaseReferences<_$AppDatabase, $TitlesTable, Title>),
      Title,
      PrefetchHooks Function()
    >;
typedef $$ItemsTableCreateCompanionBuilder =
    ItemsCompanion Function({
      required String id,
      required int createdAt,
      required int updatedAt,
      Value<int> syncStatus,
      required String name,
      required String itemTypeId,
      Value<List<String>> itemTypeTags,
      Value<String?> materialId,
      Value<String?> rarityId,
      Value<Map<String, double>> flatBonuses,
      Value<Map<String, double>> percentBonuses,
      Value<DurationVal?> duration,
      Value<String?> effectNote,
      Value<String?> description,
      Value<BookRef?> introducedIn,
      Value<int> rowid,
    });
typedef $$ItemsTableUpdateCompanionBuilder =
    ItemsCompanion Function({
      Value<String> id,
      Value<int> createdAt,
      Value<int> updatedAt,
      Value<int> syncStatus,
      Value<String> name,
      Value<String> itemTypeId,
      Value<List<String>> itemTypeTags,
      Value<String?> materialId,
      Value<String?> rarityId,
      Value<Map<String, double>> flatBonuses,
      Value<Map<String, double>> percentBonuses,
      Value<DurationVal?> duration,
      Value<String?> effectNote,
      Value<String?> description,
      Value<BookRef?> introducedIn,
      Value<int> rowid,
    });

class $$ItemsTableFilterComposer extends Composer<_$AppDatabase, $ItemsTable> {
  $$ItemsTableFilterComposer({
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

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get itemTypeId => $composableBuilder(
    column: $table.itemTypeId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<List<String>, List<String>, String>
  get itemTypeTags => $composableBuilder(
    column: $table.itemTypeTags,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<String> get materialId => $composableBuilder(
    column: $table.materialId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get rarityId => $composableBuilder(
    column: $table.rarityId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<
    Map<String, double>,
    Map<String, double>,
    String
  >
  get flatBonuses => $composableBuilder(
    column: $table.flatBonuses,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<
    Map<String, double>,
    Map<String, double>,
    String
  >
  get percentBonuses => $composableBuilder(
    column: $table.percentBonuses,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<DurationVal?, DurationVal, String>
  get duration => $composableBuilder(
    column: $table.duration,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<String> get effectNote => $composableBuilder(
    column: $table.effectNote,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<BookRef?, BookRef, String> get introducedIn =>
      $composableBuilder(
        column: $table.introducedIn,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );
}

class $$ItemsTableOrderingComposer
    extends Composer<_$AppDatabase, $ItemsTable> {
  $$ItemsTableOrderingComposer({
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

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get itemTypeId => $composableBuilder(
    column: $table.itemTypeId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get itemTypeTags => $composableBuilder(
    column: $table.itemTypeTags,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get materialId => $composableBuilder(
    column: $table.materialId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get rarityId => $composableBuilder(
    column: $table.rarityId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get flatBonuses => $composableBuilder(
    column: $table.flatBonuses,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get percentBonuses => $composableBuilder(
    column: $table.percentBonuses,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get duration => $composableBuilder(
    column: $table.duration,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get effectNote => $composableBuilder(
    column: $table.effectNote,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get introducedIn => $composableBuilder(
    column: $table.introducedIn,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ItemsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ItemsTable> {
  $$ItemsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<int> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => column,
  );

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get itemTypeId => $composableBuilder(
    column: $table.itemTypeId,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<List<String>, String> get itemTypeTags =>
      $composableBuilder(
        column: $table.itemTypeTags,
        builder: (column) => column,
      );

  GeneratedColumn<String> get materialId => $composableBuilder(
    column: $table.materialId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get rarityId =>
      $composableBuilder(column: $table.rarityId, builder: (column) => column);

  GeneratedColumnWithTypeConverter<Map<String, double>, String>
  get flatBonuses => $composableBuilder(
    column: $table.flatBonuses,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<Map<String, double>, String>
  get percentBonuses => $composableBuilder(
    column: $table.percentBonuses,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<DurationVal?, String> get duration =>
      $composableBuilder(column: $table.duration, builder: (column) => column);

  GeneratedColumn<String> get effectNote => $composableBuilder(
    column: $table.effectNote,
    builder: (column) => column,
  );

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<BookRef?, String> get introducedIn =>
      $composableBuilder(
        column: $table.introducedIn,
        builder: (column) => column,
      );
}

class $$ItemsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ItemsTable,
          Item,
          $$ItemsTableFilterComposer,
          $$ItemsTableOrderingComposer,
          $$ItemsTableAnnotationComposer,
          $$ItemsTableCreateCompanionBuilder,
          $$ItemsTableUpdateCompanionBuilder,
          (Item, BaseReferences<_$AppDatabase, $ItemsTable, Item>),
          Item,
          PrefetchHooks Function()
        > {
  $$ItemsTableTableManager(_$AppDatabase db, $ItemsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ItemsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ItemsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ItemsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> syncStatus = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> itemTypeId = const Value.absent(),
                Value<List<String>> itemTypeTags = const Value.absent(),
                Value<String?> materialId = const Value.absent(),
                Value<String?> rarityId = const Value.absent(),
                Value<Map<String, double>> flatBonuses = const Value.absent(),
                Value<Map<String, double>> percentBonuses =
                    const Value.absent(),
                Value<DurationVal?> duration = const Value.absent(),
                Value<String?> effectNote = const Value.absent(),
                Value<String?> description = const Value.absent(),
                Value<BookRef?> introducedIn = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ItemsCompanion(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                syncStatus: syncStatus,
                name: name,
                itemTypeId: itemTypeId,
                itemTypeTags: itemTypeTags,
                materialId: materialId,
                rarityId: rarityId,
                flatBonuses: flatBonuses,
                percentBonuses: percentBonuses,
                duration: duration,
                effectNote: effectNote,
                description: description,
                introducedIn: introducedIn,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required int createdAt,
                required int updatedAt,
                Value<int> syncStatus = const Value.absent(),
                required String name,
                required String itemTypeId,
                Value<List<String>> itemTypeTags = const Value.absent(),
                Value<String?> materialId = const Value.absent(),
                Value<String?> rarityId = const Value.absent(),
                Value<Map<String, double>> flatBonuses = const Value.absent(),
                Value<Map<String, double>> percentBonuses =
                    const Value.absent(),
                Value<DurationVal?> duration = const Value.absent(),
                Value<String?> effectNote = const Value.absent(),
                Value<String?> description = const Value.absent(),
                Value<BookRef?> introducedIn = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ItemsCompanion.insert(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                syncStatus: syncStatus,
                name: name,
                itemTypeId: itemTypeId,
                itemTypeTags: itemTypeTags,
                materialId: materialId,
                rarityId: rarityId,
                flatBonuses: flatBonuses,
                percentBonuses: percentBonuses,
                duration: duration,
                effectNote: effectNote,
                description: description,
                introducedIn: introducedIn,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ItemsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ItemsTable,
      Item,
      $$ItemsTableFilterComposer,
      $$ItemsTableOrderingComposer,
      $$ItemsTableAnnotationComposer,
      $$ItemsTableCreateCompanionBuilder,
      $$ItemsTableUpdateCompanionBuilder,
      (Item, BaseReferences<_$AppDatabase, $ItemsTable, Item>),
      Item,
      PrefetchHooks Function()
    >;
typedef $$AbilitiesTableCreateCompanionBuilder =
    AbilitiesCompanion Function({
      required String id,
      required int createdAt,
      required int updatedAt,
      Value<int> syncStatus,
      required String name,
      Value<String?> description,
      required AbilityType type,
      Value<Activation> activation,
      Value<bool> toggleable,
      Value<MechanicSubtype?> mechanicSubtype,
      Value<AbilityRequirements> baseRequirements,
      Value<List<String>> classIds,
      Value<int> rowid,
    });
typedef $$AbilitiesTableUpdateCompanionBuilder =
    AbilitiesCompanion Function({
      Value<String> id,
      Value<int> createdAt,
      Value<int> updatedAt,
      Value<int> syncStatus,
      Value<String> name,
      Value<String?> description,
      Value<AbilityType> type,
      Value<Activation> activation,
      Value<bool> toggleable,
      Value<MechanicSubtype?> mechanicSubtype,
      Value<AbilityRequirements> baseRequirements,
      Value<List<String>> classIds,
      Value<int> rowid,
    });

class $$AbilitiesTableFilterComposer
    extends Composer<_$AppDatabase, $AbilitiesTable> {
  $$AbilitiesTableFilterComposer({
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

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<AbilityType, AbilityType, String> get type =>
      $composableBuilder(
        column: $table.type,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnWithTypeConverterFilters<Activation, Activation, String>
  get activation => $composableBuilder(
    column: $table.activation,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<bool> get toggleable => $composableBuilder(
    column: $table.toggleable,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<MechanicSubtype?, MechanicSubtype, String>
  get mechanicSubtype => $composableBuilder(
    column: $table.mechanicSubtype,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<
    AbilityRequirements,
    AbilityRequirements,
    String
  >
  get baseRequirements => $composableBuilder(
    column: $table.baseRequirements,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<List<String>, List<String>, String>
  get classIds => $composableBuilder(
    column: $table.classIds,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );
}

class $$AbilitiesTableOrderingComposer
    extends Composer<_$AppDatabase, $AbilitiesTable> {
  $$AbilitiesTableOrderingComposer({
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

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get activation => $composableBuilder(
    column: $table.activation,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get toggleable => $composableBuilder(
    column: $table.toggleable,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get mechanicSubtype => $composableBuilder(
    column: $table.mechanicSubtype,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get baseRequirements => $composableBuilder(
    column: $table.baseRequirements,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get classIds => $composableBuilder(
    column: $table.classIds,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AbilitiesTableAnnotationComposer
    extends Composer<_$AppDatabase, $AbilitiesTable> {
  $$AbilitiesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<int> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => column,
  );

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<AbilityType, String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumnWithTypeConverter<Activation, String> get activation =>
      $composableBuilder(
        column: $table.activation,
        builder: (column) => column,
      );

  GeneratedColumn<bool> get toggleable => $composableBuilder(
    column: $table.toggleable,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<MechanicSubtype?, String>
  get mechanicSubtype => $composableBuilder(
    column: $table.mechanicSubtype,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<AbilityRequirements, String>
  get baseRequirements => $composableBuilder(
    column: $table.baseRequirements,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<List<String>, String> get classIds =>
      $composableBuilder(column: $table.classIds, builder: (column) => column);
}

class $$AbilitiesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AbilitiesTable,
          Ability,
          $$AbilitiesTableFilterComposer,
          $$AbilitiesTableOrderingComposer,
          $$AbilitiesTableAnnotationComposer,
          $$AbilitiesTableCreateCompanionBuilder,
          $$AbilitiesTableUpdateCompanionBuilder,
          (Ability, BaseReferences<_$AppDatabase, $AbilitiesTable, Ability>),
          Ability,
          PrefetchHooks Function()
        > {
  $$AbilitiesTableTableManager(_$AppDatabase db, $AbilitiesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AbilitiesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AbilitiesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AbilitiesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> syncStatus = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String?> description = const Value.absent(),
                Value<AbilityType> type = const Value.absent(),
                Value<Activation> activation = const Value.absent(),
                Value<bool> toggleable = const Value.absent(),
                Value<MechanicSubtype?> mechanicSubtype = const Value.absent(),
                Value<AbilityRequirements> baseRequirements =
                    const Value.absent(),
                Value<List<String>> classIds = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AbilitiesCompanion(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                syncStatus: syncStatus,
                name: name,
                description: description,
                type: type,
                activation: activation,
                toggleable: toggleable,
                mechanicSubtype: mechanicSubtype,
                baseRequirements: baseRequirements,
                classIds: classIds,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required int createdAt,
                required int updatedAt,
                Value<int> syncStatus = const Value.absent(),
                required String name,
                Value<String?> description = const Value.absent(),
                required AbilityType type,
                Value<Activation> activation = const Value.absent(),
                Value<bool> toggleable = const Value.absent(),
                Value<MechanicSubtype?> mechanicSubtype = const Value.absent(),
                Value<AbilityRequirements> baseRequirements =
                    const Value.absent(),
                Value<List<String>> classIds = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AbilitiesCompanion.insert(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                syncStatus: syncStatus,
                name: name,
                description: description,
                type: type,
                activation: activation,
                toggleable: toggleable,
                mechanicSubtype: mechanicSubtype,
                baseRequirements: baseRequirements,
                classIds: classIds,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AbilitiesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AbilitiesTable,
      Ability,
      $$AbilitiesTableFilterComposer,
      $$AbilitiesTableOrderingComposer,
      $$AbilitiesTableAnnotationComposer,
      $$AbilitiesTableCreateCompanionBuilder,
      $$AbilitiesTableUpdateCompanionBuilder,
      (Ability, BaseReferences<_$AppDatabase, $AbilitiesTable, Ability>),
      Ability,
      PrefetchHooks Function()
    >;
typedef $$SnapshotsTableCreateCompanionBuilder =
    SnapshotsCompanion Function({
      required String id,
      required int createdAt,
      required int updatedAt,
      Value<int> syncStatus,
      required String characterId,
      required SnapshotType type,
      Value<String?> name,
      Value<String?> notes,
      required int tier,
      required int level,
      required String classId,
      Value<List<String>> titleIds,
      Value<String?> bookId,
      Value<String?> chapter,
      required SnapshotData snapshotData,
      Value<int> rowid,
    });
typedef $$SnapshotsTableUpdateCompanionBuilder =
    SnapshotsCompanion Function({
      Value<String> id,
      Value<int> createdAt,
      Value<int> updatedAt,
      Value<int> syncStatus,
      Value<String> characterId,
      Value<SnapshotType> type,
      Value<String?> name,
      Value<String?> notes,
      Value<int> tier,
      Value<int> level,
      Value<String> classId,
      Value<List<String>> titleIds,
      Value<String?> bookId,
      Value<String?> chapter,
      Value<SnapshotData> snapshotData,
      Value<int> rowid,
    });

class $$SnapshotsTableFilterComposer
    extends Composer<_$AppDatabase, $SnapshotsTable> {
  $$SnapshotsTableFilterComposer({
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

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get characterId => $composableBuilder(
    column: $table.characterId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<SnapshotType, SnapshotType, String> get type =>
      $composableBuilder(
        column: $table.type,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get tier => $composableBuilder(
    column: $table.tier,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get level => $composableBuilder(
    column: $table.level,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get classId => $composableBuilder(
    column: $table.classId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<List<String>, List<String>, String>
  get titleIds => $composableBuilder(
    column: $table.titleIds,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<String> get bookId => $composableBuilder(
    column: $table.bookId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get chapter => $composableBuilder(
    column: $table.chapter,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<SnapshotData, SnapshotData, String>
  get snapshotData => $composableBuilder(
    column: $table.snapshotData,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );
}

class $$SnapshotsTableOrderingComposer
    extends Composer<_$AppDatabase, $SnapshotsTable> {
  $$SnapshotsTableOrderingComposer({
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

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get characterId => $composableBuilder(
    column: $table.characterId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get tier => $composableBuilder(
    column: $table.tier,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get level => $composableBuilder(
    column: $table.level,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get classId => $composableBuilder(
    column: $table.classId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get titleIds => $composableBuilder(
    column: $table.titleIds,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get bookId => $composableBuilder(
    column: $table.bookId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get chapter => $composableBuilder(
    column: $table.chapter,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get snapshotData => $composableBuilder(
    column: $table.snapshotData,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SnapshotsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SnapshotsTable> {
  $$SnapshotsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<int> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => column,
  );

  GeneratedColumn<String> get characterId => $composableBuilder(
    column: $table.characterId,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<SnapshotType, String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<int> get tier =>
      $composableBuilder(column: $table.tier, builder: (column) => column);

  GeneratedColumn<int> get level =>
      $composableBuilder(column: $table.level, builder: (column) => column);

  GeneratedColumn<String> get classId =>
      $composableBuilder(column: $table.classId, builder: (column) => column);

  GeneratedColumnWithTypeConverter<List<String>, String> get titleIds =>
      $composableBuilder(column: $table.titleIds, builder: (column) => column);

  GeneratedColumn<String> get bookId =>
      $composableBuilder(column: $table.bookId, builder: (column) => column);

  GeneratedColumn<String> get chapter =>
      $composableBuilder(column: $table.chapter, builder: (column) => column);

  GeneratedColumnWithTypeConverter<SnapshotData, String> get snapshotData =>
      $composableBuilder(
        column: $table.snapshotData,
        builder: (column) => column,
      );
}

class $$SnapshotsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SnapshotsTable,
          Snapshot,
          $$SnapshotsTableFilterComposer,
          $$SnapshotsTableOrderingComposer,
          $$SnapshotsTableAnnotationComposer,
          $$SnapshotsTableCreateCompanionBuilder,
          $$SnapshotsTableUpdateCompanionBuilder,
          (Snapshot, BaseReferences<_$AppDatabase, $SnapshotsTable, Snapshot>),
          Snapshot,
          PrefetchHooks Function()
        > {
  $$SnapshotsTableTableManager(_$AppDatabase db, $SnapshotsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SnapshotsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SnapshotsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SnapshotsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> syncStatus = const Value.absent(),
                Value<String> characterId = const Value.absent(),
                Value<SnapshotType> type = const Value.absent(),
                Value<String?> name = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<int> tier = const Value.absent(),
                Value<int> level = const Value.absent(),
                Value<String> classId = const Value.absent(),
                Value<List<String>> titleIds = const Value.absent(),
                Value<String?> bookId = const Value.absent(),
                Value<String?> chapter = const Value.absent(),
                Value<SnapshotData> snapshotData = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SnapshotsCompanion(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                syncStatus: syncStatus,
                characterId: characterId,
                type: type,
                name: name,
                notes: notes,
                tier: tier,
                level: level,
                classId: classId,
                titleIds: titleIds,
                bookId: bookId,
                chapter: chapter,
                snapshotData: snapshotData,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required int createdAt,
                required int updatedAt,
                Value<int> syncStatus = const Value.absent(),
                required String characterId,
                required SnapshotType type,
                Value<String?> name = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                required int tier,
                required int level,
                required String classId,
                Value<List<String>> titleIds = const Value.absent(),
                Value<String?> bookId = const Value.absent(),
                Value<String?> chapter = const Value.absent(),
                required SnapshotData snapshotData,
                Value<int> rowid = const Value.absent(),
              }) => SnapshotsCompanion.insert(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                syncStatus: syncStatus,
                characterId: characterId,
                type: type,
                name: name,
                notes: notes,
                tier: tier,
                level: level,
                classId: classId,
                titleIds: titleIds,
                bookId: bookId,
                chapter: chapter,
                snapshotData: snapshotData,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SnapshotsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SnapshotsTable,
      Snapshot,
      $$SnapshotsTableFilterComposer,
      $$SnapshotsTableOrderingComposer,
      $$SnapshotsTableAnnotationComposer,
      $$SnapshotsTableCreateCompanionBuilder,
      $$SnapshotsTableUpdateCompanionBuilder,
      (Snapshot, BaseReferences<_$AppDatabase, $SnapshotsTable, Snapshot>),
      Snapshot,
      PrefetchHooks Function()
    >;
typedef $$LocationsTableCreateCompanionBuilder =
    LocationsCompanion Function({
      required String id,
      required int createdAt,
      required int updatedAt,
      Value<int> syncStatus,
      required String name,
      Value<String?> parentId,
      required String locationTypeId,
      Value<int?> population,
      Value<Map<String, double>> demographics,
      Value<List<String>> achievements,
      Value<String?> description,
      Value<List<LootEntry>> loot,
      Value<BookRef?> introducedIn,
      Value<int> rowid,
    });
typedef $$LocationsTableUpdateCompanionBuilder =
    LocationsCompanion Function({
      Value<String> id,
      Value<int> createdAt,
      Value<int> updatedAt,
      Value<int> syncStatus,
      Value<String> name,
      Value<String?> parentId,
      Value<String> locationTypeId,
      Value<int?> population,
      Value<Map<String, double>> demographics,
      Value<List<String>> achievements,
      Value<String?> description,
      Value<List<LootEntry>> loot,
      Value<BookRef?> introducedIn,
      Value<int> rowid,
    });

class $$LocationsTableFilterComposer
    extends Composer<_$AppDatabase, $LocationsTable> {
  $$LocationsTableFilterComposer({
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

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get parentId => $composableBuilder(
    column: $table.parentId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get locationTypeId => $composableBuilder(
    column: $table.locationTypeId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get population => $composableBuilder(
    column: $table.population,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<
    Map<String, double>,
    Map<String, double>,
    String
  >
  get demographics => $composableBuilder(
    column: $table.demographics,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<List<String>, List<String>, String>
  get achievements => $composableBuilder(
    column: $table.achievements,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<List<LootEntry>, List<LootEntry>, String>
  get loot => $composableBuilder(
    column: $table.loot,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<BookRef?, BookRef, String> get introducedIn =>
      $composableBuilder(
        column: $table.introducedIn,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );
}

class $$LocationsTableOrderingComposer
    extends Composer<_$AppDatabase, $LocationsTable> {
  $$LocationsTableOrderingComposer({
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

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get parentId => $composableBuilder(
    column: $table.parentId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get locationTypeId => $composableBuilder(
    column: $table.locationTypeId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get population => $composableBuilder(
    column: $table.population,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get demographics => $composableBuilder(
    column: $table.demographics,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get achievements => $composableBuilder(
    column: $table.achievements,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get loot => $composableBuilder(
    column: $table.loot,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get introducedIn => $composableBuilder(
    column: $table.introducedIn,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$LocationsTableAnnotationComposer
    extends Composer<_$AppDatabase, $LocationsTable> {
  $$LocationsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<int> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => column,
  );

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get parentId =>
      $composableBuilder(column: $table.parentId, builder: (column) => column);

  GeneratedColumn<String> get locationTypeId => $composableBuilder(
    column: $table.locationTypeId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get population => $composableBuilder(
    column: $table.population,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<Map<String, double>, String>
  get demographics => $composableBuilder(
    column: $table.demographics,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<List<String>, String> get achievements =>
      $composableBuilder(
        column: $table.achievements,
        builder: (column) => column,
      );

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<List<LootEntry>, String> get loot =>
      $composableBuilder(column: $table.loot, builder: (column) => column);

  GeneratedColumnWithTypeConverter<BookRef?, String> get introducedIn =>
      $composableBuilder(
        column: $table.introducedIn,
        builder: (column) => column,
      );
}

class $$LocationsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $LocationsTable,
          Location,
          $$LocationsTableFilterComposer,
          $$LocationsTableOrderingComposer,
          $$LocationsTableAnnotationComposer,
          $$LocationsTableCreateCompanionBuilder,
          $$LocationsTableUpdateCompanionBuilder,
          (Location, BaseReferences<_$AppDatabase, $LocationsTable, Location>),
          Location,
          PrefetchHooks Function()
        > {
  $$LocationsTableTableManager(_$AppDatabase db, $LocationsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LocationsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LocationsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LocationsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> syncStatus = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String?> parentId = const Value.absent(),
                Value<String> locationTypeId = const Value.absent(),
                Value<int?> population = const Value.absent(),
                Value<Map<String, double>> demographics = const Value.absent(),
                Value<List<String>> achievements = const Value.absent(),
                Value<String?> description = const Value.absent(),
                Value<List<LootEntry>> loot = const Value.absent(),
                Value<BookRef?> introducedIn = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LocationsCompanion(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                syncStatus: syncStatus,
                name: name,
                parentId: parentId,
                locationTypeId: locationTypeId,
                population: population,
                demographics: demographics,
                achievements: achievements,
                description: description,
                loot: loot,
                introducedIn: introducedIn,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required int createdAt,
                required int updatedAt,
                Value<int> syncStatus = const Value.absent(),
                required String name,
                Value<String?> parentId = const Value.absent(),
                required String locationTypeId,
                Value<int?> population = const Value.absent(),
                Value<Map<String, double>> demographics = const Value.absent(),
                Value<List<String>> achievements = const Value.absent(),
                Value<String?> description = const Value.absent(),
                Value<List<LootEntry>> loot = const Value.absent(),
                Value<BookRef?> introducedIn = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LocationsCompanion.insert(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                syncStatus: syncStatus,
                name: name,
                parentId: parentId,
                locationTypeId: locationTypeId,
                population: population,
                demographics: demographics,
                achievements: achievements,
                description: description,
                loot: loot,
                introducedIn: introducedIn,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$LocationsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $LocationsTable,
      Location,
      $$LocationsTableFilterComposer,
      $$LocationsTableOrderingComposer,
      $$LocationsTableAnnotationComposer,
      $$LocationsTableCreateCompanionBuilder,
      $$LocationsTableUpdateCompanionBuilder,
      (Location, BaseReferences<_$AppDatabase, $LocationsTable, Location>),
      Location,
      PrefetchHooks Function()
    >;
typedef $$NotablePeopleTableCreateCompanionBuilder =
    NotablePeopleCompanion Function({
      required String id,
      required int createdAt,
      required int updatedAt,
      Value<int> syncStatus,
      required String name,
      Value<String?> occupationId,
      Value<String?> description,
      Value<String?> speciesId,
      Value<Demographics> demographics,
      Value<List<RouteStop>> locationIds,
      Value<String?> characterId,
      Value<int> rowid,
    });
typedef $$NotablePeopleTableUpdateCompanionBuilder =
    NotablePeopleCompanion Function({
      Value<String> id,
      Value<int> createdAt,
      Value<int> updatedAt,
      Value<int> syncStatus,
      Value<String> name,
      Value<String?> occupationId,
      Value<String?> description,
      Value<String?> speciesId,
      Value<Demographics> demographics,
      Value<List<RouteStop>> locationIds,
      Value<String?> characterId,
      Value<int> rowid,
    });

class $$NotablePeopleTableFilterComposer
    extends Composer<_$AppDatabase, $NotablePeopleTable> {
  $$NotablePeopleTableFilterComposer({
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

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get occupationId => $composableBuilder(
    column: $table.occupationId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get speciesId => $composableBuilder(
    column: $table.speciesId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<Demographics, Demographics, String>
  get demographics => $composableBuilder(
    column: $table.demographics,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<List<RouteStop>, List<RouteStop>, String>
  get locationIds => $composableBuilder(
    column: $table.locationIds,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<String> get characterId => $composableBuilder(
    column: $table.characterId,
    builder: (column) => ColumnFilters(column),
  );
}

class $$NotablePeopleTableOrderingComposer
    extends Composer<_$AppDatabase, $NotablePeopleTable> {
  $$NotablePeopleTableOrderingComposer({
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

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get occupationId => $composableBuilder(
    column: $table.occupationId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get speciesId => $composableBuilder(
    column: $table.speciesId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get demographics => $composableBuilder(
    column: $table.demographics,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get locationIds => $composableBuilder(
    column: $table.locationIds,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get characterId => $composableBuilder(
    column: $table.characterId,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$NotablePeopleTableAnnotationComposer
    extends Composer<_$AppDatabase, $NotablePeopleTable> {
  $$NotablePeopleTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<int> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => column,
  );

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get occupationId => $composableBuilder(
    column: $table.occupationId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<String> get speciesId =>
      $composableBuilder(column: $table.speciesId, builder: (column) => column);

  GeneratedColumnWithTypeConverter<Demographics, String> get demographics =>
      $composableBuilder(
        column: $table.demographics,
        builder: (column) => column,
      );

  GeneratedColumnWithTypeConverter<List<RouteStop>, String> get locationIds =>
      $composableBuilder(
        column: $table.locationIds,
        builder: (column) => column,
      );

  GeneratedColumn<String> get characterId => $composableBuilder(
    column: $table.characterId,
    builder: (column) => column,
  );
}

class $$NotablePeopleTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $NotablePeopleTable,
          NotablePerson,
          $$NotablePeopleTableFilterComposer,
          $$NotablePeopleTableOrderingComposer,
          $$NotablePeopleTableAnnotationComposer,
          $$NotablePeopleTableCreateCompanionBuilder,
          $$NotablePeopleTableUpdateCompanionBuilder,
          (
            NotablePerson,
            BaseReferences<_$AppDatabase, $NotablePeopleTable, NotablePerson>,
          ),
          NotablePerson,
          PrefetchHooks Function()
        > {
  $$NotablePeopleTableTableManager(_$AppDatabase db, $NotablePeopleTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$NotablePeopleTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$NotablePeopleTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$NotablePeopleTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> syncStatus = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String?> occupationId = const Value.absent(),
                Value<String?> description = const Value.absent(),
                Value<String?> speciesId = const Value.absent(),
                Value<Demographics> demographics = const Value.absent(),
                Value<List<RouteStop>> locationIds = const Value.absent(),
                Value<String?> characterId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => NotablePeopleCompanion(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                syncStatus: syncStatus,
                name: name,
                occupationId: occupationId,
                description: description,
                speciesId: speciesId,
                demographics: demographics,
                locationIds: locationIds,
                characterId: characterId,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required int createdAt,
                required int updatedAt,
                Value<int> syncStatus = const Value.absent(),
                required String name,
                Value<String?> occupationId = const Value.absent(),
                Value<String?> description = const Value.absent(),
                Value<String?> speciesId = const Value.absent(),
                Value<Demographics> demographics = const Value.absent(),
                Value<List<RouteStop>> locationIds = const Value.absent(),
                Value<String?> characterId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => NotablePeopleCompanion.insert(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                syncStatus: syncStatus,
                name: name,
                occupationId: occupationId,
                description: description,
                speciesId: speciesId,
                demographics: demographics,
                locationIds: locationIds,
                characterId: characterId,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$NotablePeopleTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $NotablePeopleTable,
      NotablePerson,
      $$NotablePeopleTableFilterComposer,
      $$NotablePeopleTableOrderingComposer,
      $$NotablePeopleTableAnnotationComposer,
      $$NotablePeopleTableCreateCompanionBuilder,
      $$NotablePeopleTableUpdateCompanionBuilder,
      (
        NotablePerson,
        BaseReferences<_$AppDatabase, $NotablePeopleTable, NotablePerson>,
      ),
      NotablePerson,
      PrefetchHooks Function()
    >;
typedef $$AppSettingsTableCreateCompanionBuilder =
    AppSettingsCompanion Function({
      required String id,
      required int createdAt,
      required int updatedAt,
      Value<int> syncStatus,
      required AppSettingType type,
      required String name,
      Value<String?> parentId,
      Value<String?> color,
      Value<String?> abbrev,
      Value<String?> icon,
      Value<int> sortOrder,
      Value<int> rowid,
    });
typedef $$AppSettingsTableUpdateCompanionBuilder =
    AppSettingsCompanion Function({
      Value<String> id,
      Value<int> createdAt,
      Value<int> updatedAt,
      Value<int> syncStatus,
      Value<AppSettingType> type,
      Value<String> name,
      Value<String?> parentId,
      Value<String?> color,
      Value<String?> abbrev,
      Value<String?> icon,
      Value<int> sortOrder,
      Value<int> rowid,
    });

class $$AppSettingsTableFilterComposer
    extends Composer<_$AppDatabase, $AppSettingsTable> {
  $$AppSettingsTableFilterComposer({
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

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<AppSettingType, AppSettingType, String>
  get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get parentId => $composableBuilder(
    column: $table.parentId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get color => $composableBuilder(
    column: $table.color,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get abbrev => $composableBuilder(
    column: $table.abbrev,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get icon => $composableBuilder(
    column: $table.icon,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AppSettingsTableOrderingComposer
    extends Composer<_$AppDatabase, $AppSettingsTable> {
  $$AppSettingsTableOrderingComposer({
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

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get parentId => $composableBuilder(
    column: $table.parentId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get color => $composableBuilder(
    column: $table.color,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get abbrev => $composableBuilder(
    column: $table.abbrev,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get icon => $composableBuilder(
    column: $table.icon,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AppSettingsTableAnnotationComposer
    extends Composer<_$AppDatabase, $AppSettingsTable> {
  $$AppSettingsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<int> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<AppSettingType, String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get parentId =>
      $composableBuilder(column: $table.parentId, builder: (column) => column);

  GeneratedColumn<String> get color =>
      $composableBuilder(column: $table.color, builder: (column) => column);

  GeneratedColumn<String> get abbrev =>
      $composableBuilder(column: $table.abbrev, builder: (column) => column);

  GeneratedColumn<String> get icon =>
      $composableBuilder(column: $table.icon, builder: (column) => column);

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);
}

class $$AppSettingsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AppSettingsTable,
          AppSetting,
          $$AppSettingsTableFilterComposer,
          $$AppSettingsTableOrderingComposer,
          $$AppSettingsTableAnnotationComposer,
          $$AppSettingsTableCreateCompanionBuilder,
          $$AppSettingsTableUpdateCompanionBuilder,
          (
            AppSetting,
            BaseReferences<_$AppDatabase, $AppSettingsTable, AppSetting>,
          ),
          AppSetting,
          PrefetchHooks Function()
        > {
  $$AppSettingsTableTableManager(_$AppDatabase db, $AppSettingsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AppSettingsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AppSettingsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AppSettingsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> syncStatus = const Value.absent(),
                Value<AppSettingType> type = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String?> parentId = const Value.absent(),
                Value<String?> color = const Value.absent(),
                Value<String?> abbrev = const Value.absent(),
                Value<String?> icon = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AppSettingsCompanion(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                syncStatus: syncStatus,
                type: type,
                name: name,
                parentId: parentId,
                color: color,
                abbrev: abbrev,
                icon: icon,
                sortOrder: sortOrder,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required int createdAt,
                required int updatedAt,
                Value<int> syncStatus = const Value.absent(),
                required AppSettingType type,
                required String name,
                Value<String?> parentId = const Value.absent(),
                Value<String?> color = const Value.absent(),
                Value<String?> abbrev = const Value.absent(),
                Value<String?> icon = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AppSettingsCompanion.insert(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                syncStatus: syncStatus,
                type: type,
                name: name,
                parentId: parentId,
                color: color,
                abbrev: abbrev,
                icon: icon,
                sortOrder: sortOrder,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AppSettingsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AppSettingsTable,
      AppSetting,
      $$AppSettingsTableFilterComposer,
      $$AppSettingsTableOrderingComposer,
      $$AppSettingsTableAnnotationComposer,
      $$AppSettingsTableCreateCompanionBuilder,
      $$AppSettingsTableUpdateCompanionBuilder,
      (
        AppSetting,
        BaseReferences<_$AppDatabase, $AppSettingsTable, AppSetting>,
      ),
      AppSetting,
      PrefetchHooks Function()
    >;
typedef $$BooksTableCreateCompanionBuilder =
    BooksCompanion Function({
      required String id,
      required int createdAt,
      required int updatedAt,
      Value<int> syncStatus,
      required String title,
      Value<String?> seriesId,
      Value<List<String>> chapters,
      Value<String?> author,
      Value<int?> orderInSeries,
      Value<String?> description,
      Value<int> rowid,
    });
typedef $$BooksTableUpdateCompanionBuilder =
    BooksCompanion Function({
      Value<String> id,
      Value<int> createdAt,
      Value<int> updatedAt,
      Value<int> syncStatus,
      Value<String> title,
      Value<String?> seriesId,
      Value<List<String>> chapters,
      Value<String?> author,
      Value<int?> orderInSeries,
      Value<String?> description,
      Value<int> rowid,
    });

class $$BooksTableFilterComposer extends Composer<_$AppDatabase, $BooksTable> {
  $$BooksTableFilterComposer({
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

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get seriesId => $composableBuilder(
    column: $table.seriesId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<List<String>, List<String>, String>
  get chapters => $composableBuilder(
    column: $table.chapters,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<String> get author => $composableBuilder(
    column: $table.author,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get orderInSeries => $composableBuilder(
    column: $table.orderInSeries,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );
}

class $$BooksTableOrderingComposer
    extends Composer<_$AppDatabase, $BooksTable> {
  $$BooksTableOrderingComposer({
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

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get seriesId => $composableBuilder(
    column: $table.seriesId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get chapters => $composableBuilder(
    column: $table.chapters,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get author => $composableBuilder(
    column: $table.author,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get orderInSeries => $composableBuilder(
    column: $table.orderInSeries,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$BooksTableAnnotationComposer
    extends Composer<_$AppDatabase, $BooksTable> {
  $$BooksTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<int> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => column,
  );

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get seriesId =>
      $composableBuilder(column: $table.seriesId, builder: (column) => column);

  GeneratedColumnWithTypeConverter<List<String>, String> get chapters =>
      $composableBuilder(column: $table.chapters, builder: (column) => column);

  GeneratedColumn<String> get author =>
      $composableBuilder(column: $table.author, builder: (column) => column);

  GeneratedColumn<int> get orderInSeries => $composableBuilder(
    column: $table.orderInSeries,
    builder: (column) => column,
  );

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );
}

class $$BooksTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $BooksTable,
          Book,
          $$BooksTableFilterComposer,
          $$BooksTableOrderingComposer,
          $$BooksTableAnnotationComposer,
          $$BooksTableCreateCompanionBuilder,
          $$BooksTableUpdateCompanionBuilder,
          (Book, BaseReferences<_$AppDatabase, $BooksTable, Book>),
          Book,
          PrefetchHooks Function()
        > {
  $$BooksTableTableManager(_$AppDatabase db, $BooksTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$BooksTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$BooksTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$BooksTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> syncStatus = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String?> seriesId = const Value.absent(),
                Value<List<String>> chapters = const Value.absent(),
                Value<String?> author = const Value.absent(),
                Value<int?> orderInSeries = const Value.absent(),
                Value<String?> description = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => BooksCompanion(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                syncStatus: syncStatus,
                title: title,
                seriesId: seriesId,
                chapters: chapters,
                author: author,
                orderInSeries: orderInSeries,
                description: description,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required int createdAt,
                required int updatedAt,
                Value<int> syncStatus = const Value.absent(),
                required String title,
                Value<String?> seriesId = const Value.absent(),
                Value<List<String>> chapters = const Value.absent(),
                Value<String?> author = const Value.absent(),
                Value<int?> orderInSeries = const Value.absent(),
                Value<String?> description = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => BooksCompanion.insert(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                syncStatus: syncStatus,
                title: title,
                seriesId: seriesId,
                chapters: chapters,
                author: author,
                orderInSeries: orderInSeries,
                description: description,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$BooksTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $BooksTable,
      Book,
      $$BooksTableFilterComposer,
      $$BooksTableOrderingComposer,
      $$BooksTableAnnotationComposer,
      $$BooksTableCreateCompanionBuilder,
      $$BooksTableUpdateCompanionBuilder,
      (Book, BaseReferences<_$AppDatabase, $BooksTable, Book>),
      Book,
      PrefetchHooks Function()
    >;
typedef $$NotesTableCreateCompanionBuilder =
    NotesCompanion Function({
      required String id,
      required int createdAt,
      required int updatedAt,
      Value<int> syncStatus,
      Value<String?> bookId,
      Value<String?> chapter,
      Value<DateTime?> date,
      Value<String?> title,
      required String body,
      Value<int> rowid,
    });
typedef $$NotesTableUpdateCompanionBuilder =
    NotesCompanion Function({
      Value<String> id,
      Value<int> createdAt,
      Value<int> updatedAt,
      Value<int> syncStatus,
      Value<String?> bookId,
      Value<String?> chapter,
      Value<DateTime?> date,
      Value<String?> title,
      Value<String> body,
      Value<int> rowid,
    });

class $$NotesTableFilterComposer extends Composer<_$AppDatabase, $NotesTable> {
  $$NotesTableFilterComposer({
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

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get bookId => $composableBuilder(
    column: $table.bookId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get chapter => $composableBuilder(
    column: $table.chapter,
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

  ColumnFilters<String> get body => $composableBuilder(
    column: $table.body,
    builder: (column) => ColumnFilters(column),
  );
}

class $$NotesTableOrderingComposer
    extends Composer<_$AppDatabase, $NotesTable> {
  $$NotesTableOrderingComposer({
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

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get bookId => $composableBuilder(
    column: $table.bookId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get chapter => $composableBuilder(
    column: $table.chapter,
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

  ColumnOrderings<String> get body => $composableBuilder(
    column: $table.body,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$NotesTableAnnotationComposer
    extends Composer<_$AppDatabase, $NotesTable> {
  $$NotesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<int> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => column,
  );

  GeneratedColumn<String> get bookId =>
      $composableBuilder(column: $table.bookId, builder: (column) => column);

  GeneratedColumn<String> get chapter =>
      $composableBuilder(column: $table.chapter, builder: (column) => column);

  GeneratedColumn<DateTime> get date =>
      $composableBuilder(column: $table.date, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get body =>
      $composableBuilder(column: $table.body, builder: (column) => column);
}

class $$NotesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $NotesTable,
          Note,
          $$NotesTableFilterComposer,
          $$NotesTableOrderingComposer,
          $$NotesTableAnnotationComposer,
          $$NotesTableCreateCompanionBuilder,
          $$NotesTableUpdateCompanionBuilder,
          (Note, BaseReferences<_$AppDatabase, $NotesTable, Note>),
          Note,
          PrefetchHooks Function()
        > {
  $$NotesTableTableManager(_$AppDatabase db, $NotesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$NotesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$NotesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$NotesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> syncStatus = const Value.absent(),
                Value<String?> bookId = const Value.absent(),
                Value<String?> chapter = const Value.absent(),
                Value<DateTime?> date = const Value.absent(),
                Value<String?> title = const Value.absent(),
                Value<String> body = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => NotesCompanion(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                syncStatus: syncStatus,
                bookId: bookId,
                chapter: chapter,
                date: date,
                title: title,
                body: body,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required int createdAt,
                required int updatedAt,
                Value<int> syncStatus = const Value.absent(),
                Value<String?> bookId = const Value.absent(),
                Value<String?> chapter = const Value.absent(),
                Value<DateTime?> date = const Value.absent(),
                Value<String?> title = const Value.absent(),
                required String body,
                Value<int> rowid = const Value.absent(),
              }) => NotesCompanion.insert(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                syncStatus: syncStatus,
                bookId: bookId,
                chapter: chapter,
                date: date,
                title: title,
                body: body,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$NotesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $NotesTable,
      Note,
      $$NotesTableFilterComposer,
      $$NotesTableOrderingComposer,
      $$NotesTableAnnotationComposer,
      $$NotesTableCreateCompanionBuilder,
      $$NotesTableUpdateCompanionBuilder,
      (Note, BaseReferences<_$AppDatabase, $NotesTable, Note>),
      Note,
      PrefetchHooks Function()
    >;
typedef $$JournalsTableCreateCompanionBuilder =
    JournalsCompanion Function({
      required String id,
      required int createdAt,
      required int updatedAt,
      Value<int> syncStatus,
      Value<List<String>> characterIds,
      required String title,
      Value<String?> description,
      Value<int> rowid,
    });
typedef $$JournalsTableUpdateCompanionBuilder =
    JournalsCompanion Function({
      Value<String> id,
      Value<int> createdAt,
      Value<int> updatedAt,
      Value<int> syncStatus,
      Value<List<String>> characterIds,
      Value<String> title,
      Value<String?> description,
      Value<int> rowid,
    });

class $$JournalsTableFilterComposer
    extends Composer<_$AppDatabase, $JournalsTable> {
  $$JournalsTableFilterComposer({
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

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<List<String>, List<String>, String>
  get characterIds => $composableBuilder(
    column: $table.characterIds,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );
}

class $$JournalsTableOrderingComposer
    extends Composer<_$AppDatabase, $JournalsTable> {
  $$JournalsTableOrderingComposer({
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

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get characterIds => $composableBuilder(
    column: $table.characterIds,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$JournalsTableAnnotationComposer
    extends Composer<_$AppDatabase, $JournalsTable> {
  $$JournalsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<int> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<List<String>, String> get characterIds =>
      $composableBuilder(
        column: $table.characterIds,
        builder: (column) => column,
      );

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );
}

class $$JournalsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $JournalsTable,
          Journal,
          $$JournalsTableFilterComposer,
          $$JournalsTableOrderingComposer,
          $$JournalsTableAnnotationComposer,
          $$JournalsTableCreateCompanionBuilder,
          $$JournalsTableUpdateCompanionBuilder,
          (Journal, BaseReferences<_$AppDatabase, $JournalsTable, Journal>),
          Journal,
          PrefetchHooks Function()
        > {
  $$JournalsTableTableManager(_$AppDatabase db, $JournalsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$JournalsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$JournalsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$JournalsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> syncStatus = const Value.absent(),
                Value<List<String>> characterIds = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String?> description = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => JournalsCompanion(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                syncStatus: syncStatus,
                characterIds: characterIds,
                title: title,
                description: description,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required int createdAt,
                required int updatedAt,
                Value<int> syncStatus = const Value.absent(),
                Value<List<String>> characterIds = const Value.absent(),
                required String title,
                Value<String?> description = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => JournalsCompanion.insert(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                syncStatus: syncStatus,
                characterIds: characterIds,
                title: title,
                description: description,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$JournalsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $JournalsTable,
      Journal,
      $$JournalsTableFilterComposer,
      $$JournalsTableOrderingComposer,
      $$JournalsTableAnnotationComposer,
      $$JournalsTableCreateCompanionBuilder,
      $$JournalsTableUpdateCompanionBuilder,
      (Journal, BaseReferences<_$AppDatabase, $JournalsTable, Journal>),
      Journal,
      PrefetchHooks Function()
    >;
typedef $$JournalEntriesTableCreateCompanionBuilder =
    JournalEntriesCompanion Function({
      required String id,
      required int createdAt,
      required int updatedAt,
      Value<int> syncStatus,
      required String journalId,
      required int order,
      Value<String?> authorId,
      Value<String?> authorName,
      Value<String?> dateLabel,
      Value<String?> bookId,
      Value<String?> chapter,
      Value<String?> title,
      required String body,
      Value<WritingStyle?> styleOverride,
      Value<int> rowid,
    });
typedef $$JournalEntriesTableUpdateCompanionBuilder =
    JournalEntriesCompanion Function({
      Value<String> id,
      Value<int> createdAt,
      Value<int> updatedAt,
      Value<int> syncStatus,
      Value<String> journalId,
      Value<int> order,
      Value<String?> authorId,
      Value<String?> authorName,
      Value<String?> dateLabel,
      Value<String?> bookId,
      Value<String?> chapter,
      Value<String?> title,
      Value<String> body,
      Value<WritingStyle?> styleOverride,
      Value<int> rowid,
    });

class $$JournalEntriesTableFilterComposer
    extends Composer<_$AppDatabase, $JournalEntriesTable> {
  $$JournalEntriesTableFilterComposer({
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

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get journalId => $composableBuilder(
    column: $table.journalId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get order => $composableBuilder(
    column: $table.order,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get authorId => $composableBuilder(
    column: $table.authorId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get authorName => $composableBuilder(
    column: $table.authorName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dateLabel => $composableBuilder(
    column: $table.dateLabel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get bookId => $composableBuilder(
    column: $table.bookId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get chapter => $composableBuilder(
    column: $table.chapter,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get body => $composableBuilder(
    column: $table.body,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<WritingStyle?, WritingStyle, String>
  get styleOverride => $composableBuilder(
    column: $table.styleOverride,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );
}

class $$JournalEntriesTableOrderingComposer
    extends Composer<_$AppDatabase, $JournalEntriesTable> {
  $$JournalEntriesTableOrderingComposer({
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

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get journalId => $composableBuilder(
    column: $table.journalId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get order => $composableBuilder(
    column: $table.order,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get authorId => $composableBuilder(
    column: $table.authorId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get authorName => $composableBuilder(
    column: $table.authorName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dateLabel => $composableBuilder(
    column: $table.dateLabel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get bookId => $composableBuilder(
    column: $table.bookId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get chapter => $composableBuilder(
    column: $table.chapter,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get body => $composableBuilder(
    column: $table.body,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get styleOverride => $composableBuilder(
    column: $table.styleOverride,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$JournalEntriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $JournalEntriesTable> {
  $$JournalEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<int> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => column,
  );

  GeneratedColumn<String> get journalId =>
      $composableBuilder(column: $table.journalId, builder: (column) => column);

  GeneratedColumn<int> get order =>
      $composableBuilder(column: $table.order, builder: (column) => column);

  GeneratedColumn<String> get authorId =>
      $composableBuilder(column: $table.authorId, builder: (column) => column);

  GeneratedColumn<String> get authorName => $composableBuilder(
    column: $table.authorName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get dateLabel =>
      $composableBuilder(column: $table.dateLabel, builder: (column) => column);

  GeneratedColumn<String> get bookId =>
      $composableBuilder(column: $table.bookId, builder: (column) => column);

  GeneratedColumn<String> get chapter =>
      $composableBuilder(column: $table.chapter, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get body =>
      $composableBuilder(column: $table.body, builder: (column) => column);

  GeneratedColumnWithTypeConverter<WritingStyle?, String> get styleOverride =>
      $composableBuilder(
        column: $table.styleOverride,
        builder: (column) => column,
      );
}

class $$JournalEntriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $JournalEntriesTable,
          JournalEntry,
          $$JournalEntriesTableFilterComposer,
          $$JournalEntriesTableOrderingComposer,
          $$JournalEntriesTableAnnotationComposer,
          $$JournalEntriesTableCreateCompanionBuilder,
          $$JournalEntriesTableUpdateCompanionBuilder,
          (
            JournalEntry,
            BaseReferences<_$AppDatabase, $JournalEntriesTable, JournalEntry>,
          ),
          JournalEntry,
          PrefetchHooks Function()
        > {
  $$JournalEntriesTableTableManager(
    _$AppDatabase db,
    $JournalEntriesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$JournalEntriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$JournalEntriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$JournalEntriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> syncStatus = const Value.absent(),
                Value<String> journalId = const Value.absent(),
                Value<int> order = const Value.absent(),
                Value<String?> authorId = const Value.absent(),
                Value<String?> authorName = const Value.absent(),
                Value<String?> dateLabel = const Value.absent(),
                Value<String?> bookId = const Value.absent(),
                Value<String?> chapter = const Value.absent(),
                Value<String?> title = const Value.absent(),
                Value<String> body = const Value.absent(),
                Value<WritingStyle?> styleOverride = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => JournalEntriesCompanion(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                syncStatus: syncStatus,
                journalId: journalId,
                order: order,
                authorId: authorId,
                authorName: authorName,
                dateLabel: dateLabel,
                bookId: bookId,
                chapter: chapter,
                title: title,
                body: body,
                styleOverride: styleOverride,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required int createdAt,
                required int updatedAt,
                Value<int> syncStatus = const Value.absent(),
                required String journalId,
                required int order,
                Value<String?> authorId = const Value.absent(),
                Value<String?> authorName = const Value.absent(),
                Value<String?> dateLabel = const Value.absent(),
                Value<String?> bookId = const Value.absent(),
                Value<String?> chapter = const Value.absent(),
                Value<String?> title = const Value.absent(),
                required String body,
                Value<WritingStyle?> styleOverride = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => JournalEntriesCompanion.insert(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                syncStatus: syncStatus,
                journalId: journalId,
                order: order,
                authorId: authorId,
                authorName: authorName,
                dateLabel: dateLabel,
                bookId: bookId,
                chapter: chapter,
                title: title,
                body: body,
                styleOverride: styleOverride,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$JournalEntriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $JournalEntriesTable,
      JournalEntry,
      $$JournalEntriesTableFilterComposer,
      $$JournalEntriesTableOrderingComposer,
      $$JournalEntriesTableAnnotationComposer,
      $$JournalEntriesTableCreateCompanionBuilder,
      $$JournalEntriesTableUpdateCompanionBuilder,
      (
        JournalEntry,
        BaseReferences<_$AppDatabase, $JournalEntriesTable, JournalEntry>,
      ),
      JournalEntry,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$CharactersTableTableManager get characters =>
      $$CharactersTableTableManager(_db, _db.characters);
  $$ClassesTableTableManager get classes =>
      $$ClassesTableTableManager(_db, _db.classes);
  $$TitlesTableTableManager get titles =>
      $$TitlesTableTableManager(_db, _db.titles);
  $$ItemsTableTableManager get items =>
      $$ItemsTableTableManager(_db, _db.items);
  $$AbilitiesTableTableManager get abilities =>
      $$AbilitiesTableTableManager(_db, _db.abilities);
  $$SnapshotsTableTableManager get snapshots =>
      $$SnapshotsTableTableManager(_db, _db.snapshots);
  $$LocationsTableTableManager get locations =>
      $$LocationsTableTableManager(_db, _db.locations);
  $$NotablePeopleTableTableManager get notablePeople =>
      $$NotablePeopleTableTableManager(_db, _db.notablePeople);
  $$AppSettingsTableTableManager get appSettings =>
      $$AppSettingsTableTableManager(_db, _db.appSettings);
  $$BooksTableTableManager get books =>
      $$BooksTableTableManager(_db, _db.books);
  $$NotesTableTableManager get notes =>
      $$NotesTableTableManager(_db, _db.notes);
  $$JournalsTableTableManager get journals =>
      $$JournalsTableTableManager(_db, _db.journals);
  $$JournalEntriesTableTableManager get journalEntries =>
      $$JournalEntriesTableTableManager(_db, _db.journalEntries);
}
