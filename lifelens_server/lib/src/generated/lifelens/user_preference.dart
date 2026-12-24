/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:async' as _ida;
import 'package:serverpod/serverpod.dart' as _is;

abstract class UserPreference
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  UserPreference._({
    this.id,
    this.userId,
    String? languageCode,
    double? speechRate,
    String? selectedVoiceName,
    bool? cloudConsentGranted,
    bool? historyEnabled,
    bool? respectTalkBack,
    bool? useExpressiveAiVoice,
    String? geminiVoiceName,
    bool? nightVisionEnabled,
    bool? autoNightVision,
    bool? wakeWordEnabled,
    DateTime? updatedAt,
  }) : languageCode = languageCode ?? 'en',
       speechRate = speechRate ?? 0.95,
       selectedVoiceName = selectedVoiceName ?? '',
       cloudConsentGranted = cloudConsentGranted ?? false,
       historyEnabled = historyEnabled ?? false,
       respectTalkBack = respectTalkBack ?? true,
       useExpressiveAiVoice = useExpressiveAiVoice ?? true,
       geminiVoiceName = geminiVoiceName ?? 'Aoede',
       nightVisionEnabled = nightVisionEnabled ?? false,
       autoNightVision = autoNightVision ?? true,
       wakeWordEnabled = wakeWordEnabled ?? true,
       updatedAt = updatedAt ?? DateTime.now();

  factory UserPreference({
    int? id,
    _is.UuidValue? userId,
    String? languageCode,
    double? speechRate,
    String? selectedVoiceName,
    bool? cloudConsentGranted,
    bool? historyEnabled,
    bool? respectTalkBack,
    bool? useExpressiveAiVoice,
    String? geminiVoiceName,
    bool? nightVisionEnabled,
    bool? autoNightVision,
    bool? wakeWordEnabled,
    DateTime? updatedAt,
  }) = _UserPreferenceImpl;

  factory UserPreference.fromJson(Map<String, dynamic> jsonSerialization) {
    return UserPreference(
      id: jsonSerialization['id'] as int?,
      userId: jsonSerialization['userId'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(jsonSerialization['userId']),
      languageCode: jsonSerialization['languageCode'] as String?,
      speechRate: (jsonSerialization['speechRate'] as num?)?.toDouble(),
      selectedVoiceName: jsonSerialization['selectedVoiceName'] as String?,
      cloudConsentGranted: jsonSerialization['cloudConsentGranted'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(
              jsonSerialization['cloudConsentGranted'],
            ),
      historyEnabled: jsonSerialization['historyEnabled'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['historyEnabled']),
      respectTalkBack: jsonSerialization['respectTalkBack'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(
              jsonSerialization['respectTalkBack'],
            ),
      useExpressiveAiVoice: jsonSerialization['useExpressiveAiVoice'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(
              jsonSerialization['useExpressiveAiVoice'],
            ),
      geminiVoiceName: jsonSerialization['geminiVoiceName'] as String?,
      nightVisionEnabled: jsonSerialization['nightVisionEnabled'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(
              jsonSerialization['nightVisionEnabled'],
            ),
      autoNightVision: jsonSerialization['autoNightVision'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(
              jsonSerialization['autoNightVision'],
            ),
      wakeWordEnabled: jsonSerialization['wakeWordEnabled'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(
              jsonSerialization['wakeWordEnabled'],
            ),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  static final t = UserPreferenceTable();

  static const db = UserPreferenceRepository._();

  @override
  int? id;

  _is.UuidValue? userId;

  String languageCode;

  double speechRate;

  String selectedVoiceName;

  bool cloudConsentGranted;

  bool historyEnabled;

  bool respectTalkBack;

  bool useExpressiveAiVoice;

  String geminiVoiceName;

  bool nightVisionEnabled;

  bool autoNightVision;

  bool wakeWordEnabled;

  DateTime updatedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [UserPreference]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  UserPreference copyWith({
    int? id,
    _is.UuidValue? userId = const _is.$UndefinedUuidValue(),
    String? languageCode,
    double? speechRate,
    String? selectedVoiceName,
    bool? cloudConsentGranted,
    bool? historyEnabled,
    bool? respectTalkBack,
    bool? useExpressiveAiVoice,
    String? geminiVoiceName,
    bool? nightVisionEnabled,
    bool? autoNightVision,
    bool? wakeWordEnabled,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'UserPreference',
      if (id != null) 'id': id,
      if (userId != null) 'userId': userId?.toJson(),
      'languageCode': languageCode,
      'speechRate': speechRate,
      'selectedVoiceName': selectedVoiceName,
      'cloudConsentGranted': cloudConsentGranted,
      'historyEnabled': historyEnabled,
      'respectTalkBack': respectTalkBack,
      'useExpressiveAiVoice': useExpressiveAiVoice,
      'geminiVoiceName': geminiVoiceName,
      'nightVisionEnabled': nightVisionEnabled,
      'autoNightVision': autoNightVision,
      'wakeWordEnabled': wakeWordEnabled,
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'UserPreference',
      if (id != null) 'id': id,
      'languageCode': languageCode,
      'speechRate': speechRate,
      'selectedVoiceName': selectedVoiceName,
      'cloudConsentGranted': cloudConsentGranted,
      'historyEnabled': historyEnabled,
      'respectTalkBack': respectTalkBack,
      'useExpressiveAiVoice': useExpressiveAiVoice,
      'geminiVoiceName': geminiVoiceName,
      'nightVisionEnabled': nightVisionEnabled,
      'autoNightVision': autoNightVision,
      'wakeWordEnabled': wakeWordEnabled,
      'updatedAt': updatedAt.toJson(),
    };
  }

  static UserPreferenceInclude include() {
    return UserPreferenceInclude._();
  }

  static UserPreferenceIncludeList includeList({
    _is.WhereExpressionBuilder<UserPreferenceTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<UserPreferenceTable>? orderBy,
    _is.OrderByListBuilder<UserPreferenceTable>? orderByList,
    UserPreferenceInclude? include,
  }) {
    return UserPreferenceIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(UserPreference.t),
      orderByList: orderByList?.call(UserPreference.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UserPreferenceImpl extends UserPreference {
  _UserPreferenceImpl({
    int? id,
    _is.UuidValue? userId,
    String? languageCode,
    double? speechRate,
    String? selectedVoiceName,
    bool? cloudConsentGranted,
    bool? historyEnabled,
    bool? respectTalkBack,
    bool? useExpressiveAiVoice,
    String? geminiVoiceName,
    bool? nightVisionEnabled,
    bool? autoNightVision,
    bool? wakeWordEnabled,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         userId: userId,
         languageCode: languageCode,
         speechRate: speechRate,
         selectedVoiceName: selectedVoiceName,
         cloudConsentGranted: cloudConsentGranted,
         historyEnabled: historyEnabled,
         respectTalkBack: respectTalkBack,
         useExpressiveAiVoice: useExpressiveAiVoice,
         geminiVoiceName: geminiVoiceName,
         nightVisionEnabled: nightVisionEnabled,
         autoNightVision: autoNightVision,
         wakeWordEnabled: wakeWordEnabled,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [UserPreference]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  UserPreference copyWith({
    Object? id = _Undefined,
    _is.UuidValue? userId = const _is.$UndefinedUuidValue(),
    String? languageCode,
    double? speechRate,
    String? selectedVoiceName,
    bool? cloudConsentGranted,
    bool? historyEnabled,
    bool? respectTalkBack,
    bool? useExpressiveAiVoice,
    String? geminiVoiceName,
    bool? nightVisionEnabled,
    bool? autoNightVision,
    bool? wakeWordEnabled,
    DateTime? updatedAt,
  }) {
    return UserPreference(
      id: id is int? ? id : this.id,
      userId: userId is _is.UndefinedSentinel ? this.userId : userId,
      languageCode: languageCode ?? this.languageCode,
      speechRate: speechRate ?? this.speechRate,
      selectedVoiceName: selectedVoiceName ?? this.selectedVoiceName,
      cloudConsentGranted: cloudConsentGranted ?? this.cloudConsentGranted,
      historyEnabled: historyEnabled ?? this.historyEnabled,
      respectTalkBack: respectTalkBack ?? this.respectTalkBack,
      useExpressiveAiVoice: useExpressiveAiVoice ?? this.useExpressiveAiVoice,
      geminiVoiceName: geminiVoiceName ?? this.geminiVoiceName,
      nightVisionEnabled: nightVisionEnabled ?? this.nightVisionEnabled,
      autoNightVision: autoNightVision ?? this.autoNightVision,
      wakeWordEnabled: wakeWordEnabled ?? this.wakeWordEnabled,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class UserPreferenceUpdateTable extends _is.UpdateTable<UserPreferenceTable> {
  UserPreferenceUpdateTable(super.table);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> userId(_is.UuidValue? value) =>
      _is.ColumnValue(
        table.userId,
        value,
      );

  _is.ColumnValue<String, String> languageCode(String value) => _is.ColumnValue(
    table.languageCode,
    value,
  );

  _is.ColumnValue<double, double> speechRate(double value) => _is.ColumnValue(
    table.speechRate,
    value,
  );

  _is.ColumnValue<String, String> selectedVoiceName(String value) =>
      _is.ColumnValue(
        table.selectedVoiceName,
        value,
      );

  _is.ColumnValue<bool, bool> cloudConsentGranted(bool value) =>
      _is.ColumnValue(
        table.cloudConsentGranted,
        value,
      );

  _is.ColumnValue<bool, bool> historyEnabled(bool value) => _is.ColumnValue(
    table.historyEnabled,
    value,
  );

  _is.ColumnValue<bool, bool> respectTalkBack(bool value) => _is.ColumnValue(
    table.respectTalkBack,
    value,
  );

  _is.ColumnValue<bool, bool> useExpressiveAiVoice(bool value) =>
      _is.ColumnValue(
        table.useExpressiveAiVoice,
        value,
      );

  _is.ColumnValue<String, String> geminiVoiceName(String value) =>
      _is.ColumnValue(
        table.geminiVoiceName,
        value,
      );

  _is.ColumnValue<bool, bool> nightVisionEnabled(bool value) => _is.ColumnValue(
    table.nightVisionEnabled,
    value,
  );

  _is.ColumnValue<bool, bool> autoNightVision(bool value) => _is.ColumnValue(
    table.autoNightVision,
    value,
  );

  _is.ColumnValue<bool, bool> wakeWordEnabled(bool value) => _is.ColumnValue(
    table.wakeWordEnabled,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> updatedAt(DateTime value) =>
      _is.ColumnValue(
        table.updatedAt,
        value,
      );
}

class UserPreferenceTable extends _is.Table<int?> {
  UserPreferenceTable({super.tableRelation})
    : super(tableName: 'user_preference') {
    updateTable = UserPreferenceUpdateTable(this);
    userId = _is.ColumnUuid(
      'userId',
      this,
    );
    languageCode = _is.ColumnString(
      'languageCode',
      this,
      hasDefault: true,
    );
    speechRate = _is.ColumnDouble(
      'speechRate',
      this,
      hasDefault: true,
    );
    selectedVoiceName = _is.ColumnString(
      'selectedVoiceName',
      this,
      hasDefault: true,
    );
    cloudConsentGranted = _is.ColumnBool(
      'cloudConsentGranted',
      this,
      hasDefault: true,
    );
    historyEnabled = _is.ColumnBool(
      'historyEnabled',
      this,
      hasDefault: true,
    );
    respectTalkBack = _is.ColumnBool(
      'respectTalkBack',
      this,
      hasDefault: true,
    );
    useExpressiveAiVoice = _is.ColumnBool(
      'useExpressiveAiVoice',
      this,
      hasDefault: true,
    );
    geminiVoiceName = _is.ColumnString(
      'geminiVoiceName',
      this,
      hasDefault: true,
    );
    nightVisionEnabled = _is.ColumnBool(
      'nightVisionEnabled',
      this,
      hasDefault: true,
    );
    autoNightVision = _is.ColumnBool(
      'autoNightVision',
      this,
      hasDefault: true,
    );
    wakeWordEnabled = _is.ColumnBool(
      'wakeWordEnabled',
      this,
      hasDefault: true,
    );
    updatedAt = _is.ColumnDateTime(
      'updatedAt',
      this,
      hasDefault: true,
    );
  }

  late final UserPreferenceUpdateTable updateTable;

  late final _is.ColumnUuid userId;

  late final _is.ColumnString languageCode;

  late final _is.ColumnDouble speechRate;

  late final _is.ColumnString selectedVoiceName;

  late final _is.ColumnBool cloudConsentGranted;

  late final _is.ColumnBool historyEnabled;

  late final _is.ColumnBool respectTalkBack;

  late final _is.ColumnBool useExpressiveAiVoice;

  late final _is.ColumnString geminiVoiceName;

  late final _is.ColumnBool nightVisionEnabled;

  late final _is.ColumnBool autoNightVision;

  late final _is.ColumnBool wakeWordEnabled;

  late final _is.ColumnDateTime updatedAt;

  @override
  List<_is.Column> get columns => [
    id,
    userId,
    languageCode,
    speechRate,
    selectedVoiceName,
    cloudConsentGranted,
    historyEnabled,
    respectTalkBack,
    useExpressiveAiVoice,
    geminiVoiceName,
    nightVisionEnabled,
    autoNightVision,
    wakeWordEnabled,
    updatedAt,
  ];
}

class UserPreferenceInclude extends _is.IncludeObject {
  UserPreferenceInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => UserPreference.t;
}

class UserPreferenceIncludeList extends _is.IncludeList {
  UserPreferenceIncludeList._({
    _is.WhereExpressionBuilder<UserPreferenceTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(UserPreference.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => UserPreference.t;
}

class UserPreferenceRepository {
  const UserPreferenceRepository._();

  /// Returns a list of [UserPreference]s matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// ```dart
  /// var persons = await Persons.db.find(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// );
  /// ```
  Future<List<UserPreference>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<UserPreferenceTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<UserPreferenceTable>? orderBy,
    _is.OrderByListBuilder<UserPreferenceTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<UserPreference>(
      where: where?.call(UserPreference.t),
      orderBy: orderBy?.call(UserPreference.t),
      orderByList: orderByList?.call(UserPreference.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [UserPreference]s matching the given query parameters every time the
  /// source tables are modified.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// Use [throttle] to specify the minimum interval between queries. It can
  /// also be set to `null`, in which case the stream will only be throttled
  /// when its subscription is paused.
  ///
  /// Source tables are collected from the queried table, [where], [orderBy],
  /// [orderByList], and the [include] graph. [alsoTriggerOnTables] is added
  /// to that set. Pass [Table] instances such as `UserPreference.t`.
  ///
  /// Raw [Expression] SQL is not inspected. Tables referenced only in raw
  /// SQL must be passed via [alsoTriggerOnTables].
  ///
  /// The stream always reads committed state and never joins an ambient
  /// [Transaction]. Emissions for a write fire after that write commits.
  ///
  /// Currently only supported on SQLite. Calling this method on PostgreSQL
  /// throws an [UnsupportedError].
  ///
  /// ```dart
  /// var subscription = Persons.db.watch(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// ).listen((persons) {
  ///   // Handle the latest matching rows.
  /// });
  /// ```
  _ida.Stream<List<UserPreference>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<UserPreferenceTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<UserPreferenceTable>? orderBy,
    _is.OrderByListBuilder<UserPreferenceTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<UserPreference>(
      where: where?.call(UserPreference.t),
      orderBy: orderBy?.call(UserPreference.t),
      orderByList: orderByList?.call(UserPreference.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [UserPreference] matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// [offset] defines how many items to skip, after which the next one will be picked.
  ///
  /// ```dart
  /// var youngestPerson = await Persons.db.findFirstRow(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.age,
  /// );
  /// ```
  Future<UserPreference?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<UserPreferenceTable>? where,
    int? offset,
    _is.OrderByBuilder<UserPreferenceTable>? orderBy,
    _is.OrderByListBuilder<UserPreferenceTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<UserPreference>(
      where: where?.call(UserPreference.t),
      orderBy: orderBy?.call(UserPreference.t),
      orderByList: orderByList?.call(UserPreference.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [UserPreference] by its [id] or null if no such row exists.
  Future<UserPreference?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<UserPreference>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [UserPreference]s in the list and returns the inserted rows.
  ///
  /// The returned [UserPreference]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  ///
  /// If [noReturn] is set to `true`, the inserted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<UserPreference>> insert(
    _is.DatabaseSession session,
    List<UserPreference> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<UserPreference>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [UserPreference] and returns the inserted row.
  ///
  /// The returned [UserPreference] will have its `id` field set.
  Future<UserPreference> insertRow(
    _is.DatabaseSession session,
    UserPreference row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<UserPreference>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [UserPreference]s in the list and returns the resulting rows.
  ///
  /// If a row conflicts on the given [conflictColumns], the existing row is
  /// updated with the new values. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies to rows matching the
  /// given expression. Conflicting rows that don't match are skipped and not
  /// returned, so the resulting list may be shorter than [rows].
  ///
  /// The returned [UserPreference]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<UserPreference>> upsert(
    _is.DatabaseSession session,
    List<UserPreference> rows, {
    required _is.ColumnSelections<UserPreferenceTable> conflictColumns,
    _is.ColumnSelections<UserPreferenceTable>? updateColumns,
    _is.WhereExpressionBuilder<UserPreferenceTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<UserPreference>(
      rows,
      conflictColumns: conflictColumns(UserPreference.t),
      updateColumns: updateColumns?.call(UserPreference.t),
      updateWhere: updateWhere?.call(UserPreference.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [UserPreference] and returns the resulting row.
  ///
  /// If the row conflicts on the given [conflictColumns], the existing row is
  /// updated. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies when the existing
  /// row matches the expression. Returns `null` if no row was affected — for
  /// example when [updateWhere] does not match the conflicting row.
  ///
  /// The returned [UserPreference] will have its `id` field set.
  Future<UserPreference?> upsertRow(
    _is.DatabaseSession session,
    UserPreference row, {
    required _is.ColumnSelections<UserPreferenceTable> conflictColumns,
    _is.ColumnSelections<UserPreferenceTable>? updateColumns,
    _is.WhereExpressionBuilder<UserPreferenceTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<UserPreference>(
      row,
      conflictColumns: conflictColumns(UserPreference.t),
      updateColumns: updateColumns?.call(UserPreference.t),
      updateWhere: updateWhere?.call(UserPreference.t),
      transaction: transaction,
    );
  }

  /// Updates all [UserPreference]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<UserPreference>> update(
    _is.DatabaseSession session,
    List<UserPreference> rows, {
    _is.ColumnSelections<UserPreferenceTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<UserPreference>(
      rows,
      columns: columns?.call(UserPreference.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [UserPreference]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<UserPreference> updateRow(
    _is.DatabaseSession session,
    UserPreference row, {
    _is.ColumnSelections<UserPreferenceTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<UserPreference>(
      row,
      columns: columns?.call(UserPreference.t),
      transaction: transaction,
    );
  }

  /// Updates a single [UserPreference] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<UserPreference?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<UserPreferenceUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<UserPreference>(
      id,
      columnValues: columnValues(UserPreference.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [UserPreference]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<UserPreference>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<UserPreferenceUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<UserPreferenceTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<UserPreferenceTable>? orderBy,
    _is.OrderByListBuilder<UserPreferenceTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<UserPreference>(
      columnValues: columnValues(UserPreference.t.updateTable),
      where: where(UserPreference.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(UserPreference.t),
      orderByList: orderByList?.call(UserPreference.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [UserPreference]s in the list and returns the deleted rows.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<UserPreference>> delete(
    _is.DatabaseSession session,
    List<UserPreference> rows, {
    _is.OrderByBuilder<UserPreferenceTable>? orderBy,
    _is.OrderByListBuilder<UserPreferenceTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<UserPreference>(
      rows,
      orderBy: orderBy?.call(UserPreference.t),
      orderByList: orderByList?.call(UserPreference.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [UserPreference].
  Future<UserPreference> deleteRow(
    _is.DatabaseSession session,
    UserPreference row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<UserPreference>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<UserPreference>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<UserPreferenceTable> where,
    _is.OrderByBuilder<UserPreferenceTable>? orderBy,
    _is.OrderByListBuilder<UserPreferenceTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<UserPreference>(
      where: where(UserPreference.t),
      orderBy: orderBy?.call(UserPreference.t),
      orderByList: orderByList?.call(UserPreference.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<UserPreferenceTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<UserPreference>(
      where: where?.call(UserPreference.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [UserPreference] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<UserPreferenceTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<UserPreference>(
      where: where(UserPreference.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
