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

abstract class ScanHistoryEntry
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  ScanHistoryEntry._({
    this.id,
    this.userId,
    required this.mode,
    required this.text,
    required this.languageCode,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory ScanHistoryEntry({
    int? id,
    _is.UuidValue? userId,
    required String mode,
    required String text,
    required String languageCode,
    DateTime? createdAt,
  }) = _ScanHistoryEntryImpl;

  factory ScanHistoryEntry.fromJson(Map<String, dynamic> jsonSerialization) {
    return ScanHistoryEntry(
      id: jsonSerialization['id'] as int?,
      userId: jsonSerialization['userId'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(jsonSerialization['userId']),
      mode: jsonSerialization['mode'] as String,
      text: jsonSerialization['text'] as String,
      languageCode: jsonSerialization['languageCode'] as String,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  static final t = ScanHistoryEntryTable();

  static const db = ScanHistoryEntryRepository._();

  @override
  int? id;

  _is.UuidValue? userId;

  String mode;

  String text;

  String languageCode;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [ScanHistoryEntry]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  ScanHistoryEntry copyWith({
    int? id,
    _is.UuidValue? userId = const _is.$UndefinedUuidValue(),
    String? mode,
    String? text,
    String? languageCode,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ScanHistoryEntry',
      if (id != null) 'id': id,
      if (userId != null) 'userId': userId?.toJson(),
      'mode': mode,
      'text': text,
      'languageCode': languageCode,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ScanHistoryEntry',
      if (id != null) 'id': id,
      'mode': mode,
      'text': text,
      'languageCode': languageCode,
      'createdAt': createdAt.toJson(),
    };
  }

  static ScanHistoryEntryInclude include() {
    return ScanHistoryEntryInclude._();
  }

  static ScanHistoryEntryIncludeList includeList({
    _is.WhereExpressionBuilder<ScanHistoryEntryTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ScanHistoryEntryTable>? orderBy,
    _is.OrderByListBuilder<ScanHistoryEntryTable>? orderByList,
    ScanHistoryEntryInclude? include,
  }) {
    return ScanHistoryEntryIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ScanHistoryEntry.t),
      orderByList: orderByList?.call(ScanHistoryEntry.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ScanHistoryEntryImpl extends ScanHistoryEntry {
  _ScanHistoryEntryImpl({
    int? id,
    _is.UuidValue? userId,
    required String mode,
    required String text,
    required String languageCode,
    DateTime? createdAt,
  }) : super._(
         id: id,
         userId: userId,
         mode: mode,
         text: text,
         languageCode: languageCode,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [ScanHistoryEntry]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  ScanHistoryEntry copyWith({
    Object? id = _Undefined,
    _is.UuidValue? userId = const _is.$UndefinedUuidValue(),
    String? mode,
    String? text,
    String? languageCode,
    DateTime? createdAt,
  }) {
    return ScanHistoryEntry(
      id: id is int? ? id : this.id,
      userId: userId is _is.UndefinedSentinel ? this.userId : userId,
      mode: mode ?? this.mode,
      text: text ?? this.text,
      languageCode: languageCode ?? this.languageCode,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class ScanHistoryEntryUpdateTable
    extends _is.UpdateTable<ScanHistoryEntryTable> {
  ScanHistoryEntryUpdateTable(super.table);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> userId(_is.UuidValue? value) =>
      _is.ColumnValue(
        table.userId,
        value,
      );

  _is.ColumnValue<String, String> mode(String value) => _is.ColumnValue(
    table.mode,
    value,
  );

  _is.ColumnValue<String, String> text(String value) => _is.ColumnValue(
    table.text,
    value,
  );

  _is.ColumnValue<String, String> languageCode(String value) => _is.ColumnValue(
    table.languageCode,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class ScanHistoryEntryTable extends _is.Table<int?> {
  ScanHistoryEntryTable({super.tableRelation})
    : super(tableName: 'scan_history_entry') {
    updateTable = ScanHistoryEntryUpdateTable(this);
    userId = _is.ColumnUuid(
      'userId',
      this,
    );
    mode = _is.ColumnString(
      'mode',
      this,
    );
    text = _is.ColumnString(
      'text',
      this,
    );
    languageCode = _is.ColumnString(
      'languageCode',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
  }

  late final ScanHistoryEntryUpdateTable updateTable;

  late final _is.ColumnUuid userId;

  late final _is.ColumnString mode;

  late final _is.ColumnString text;

  late final _is.ColumnString languageCode;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    userId,
    mode,
    text,
    languageCode,
    createdAt,
  ];
}

class ScanHistoryEntryInclude extends _is.IncludeObject {
  ScanHistoryEntryInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => ScanHistoryEntry.t;
}

class ScanHistoryEntryIncludeList extends _is.IncludeList {
  ScanHistoryEntryIncludeList._({
    _is.WhereExpressionBuilder<ScanHistoryEntryTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(ScanHistoryEntry.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => ScanHistoryEntry.t;
}

class ScanHistoryEntryRepository {
  const ScanHistoryEntryRepository._();

  /// Returns a list of [ScanHistoryEntry]s matching the given query parameters.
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
  Future<List<ScanHistoryEntry>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ScanHistoryEntryTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ScanHistoryEntryTable>? orderBy,
    _is.OrderByListBuilder<ScanHistoryEntryTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<ScanHistoryEntry>(
      where: where?.call(ScanHistoryEntry.t),
      orderBy: orderBy?.call(ScanHistoryEntry.t),
      orderByList: orderByList?.call(ScanHistoryEntry.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [ScanHistoryEntry]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `ScanHistoryEntry.t`.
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
  _ida.Stream<List<ScanHistoryEntry>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ScanHistoryEntryTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ScanHistoryEntryTable>? orderBy,
    _is.OrderByListBuilder<ScanHistoryEntryTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<ScanHistoryEntry>(
      where: where?.call(ScanHistoryEntry.t),
      orderBy: orderBy?.call(ScanHistoryEntry.t),
      orderByList: orderByList?.call(ScanHistoryEntry.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [ScanHistoryEntry] matching the given query parameters.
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
  Future<ScanHistoryEntry?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ScanHistoryEntryTable>? where,
    int? offset,
    _is.OrderByBuilder<ScanHistoryEntryTable>? orderBy,
    _is.OrderByListBuilder<ScanHistoryEntryTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<ScanHistoryEntry>(
      where: where?.call(ScanHistoryEntry.t),
      orderBy: orderBy?.call(ScanHistoryEntry.t),
      orderByList: orderByList?.call(ScanHistoryEntry.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [ScanHistoryEntry] by its [id] or null if no such row exists.
  Future<ScanHistoryEntry?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<ScanHistoryEntry>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [ScanHistoryEntry]s in the list and returns the inserted rows.
  ///
  /// The returned [ScanHistoryEntry]s will have their `id` fields set.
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
  Future<List<ScanHistoryEntry>> insert(
    _is.DatabaseSession session,
    List<ScanHistoryEntry> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<ScanHistoryEntry>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [ScanHistoryEntry] and returns the inserted row.
  ///
  /// The returned [ScanHistoryEntry] will have its `id` field set.
  Future<ScanHistoryEntry> insertRow(
    _is.DatabaseSession session,
    ScanHistoryEntry row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<ScanHistoryEntry>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [ScanHistoryEntry]s in the list and returns the resulting rows.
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
  /// The returned [ScanHistoryEntry]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ScanHistoryEntry>> upsert(
    _is.DatabaseSession session,
    List<ScanHistoryEntry> rows, {
    required _is.ColumnSelections<ScanHistoryEntryTable> conflictColumns,
    _is.ColumnSelections<ScanHistoryEntryTable>? updateColumns,
    _is.WhereExpressionBuilder<ScanHistoryEntryTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<ScanHistoryEntry>(
      rows,
      conflictColumns: conflictColumns(ScanHistoryEntry.t),
      updateColumns: updateColumns?.call(ScanHistoryEntry.t),
      updateWhere: updateWhere?.call(ScanHistoryEntry.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [ScanHistoryEntry] and returns the resulting row.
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
  /// The returned [ScanHistoryEntry] will have its `id` field set.
  Future<ScanHistoryEntry?> upsertRow(
    _is.DatabaseSession session,
    ScanHistoryEntry row, {
    required _is.ColumnSelections<ScanHistoryEntryTable> conflictColumns,
    _is.ColumnSelections<ScanHistoryEntryTable>? updateColumns,
    _is.WhereExpressionBuilder<ScanHistoryEntryTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<ScanHistoryEntry>(
      row,
      conflictColumns: conflictColumns(ScanHistoryEntry.t),
      updateColumns: updateColumns?.call(ScanHistoryEntry.t),
      updateWhere: updateWhere?.call(ScanHistoryEntry.t),
      transaction: transaction,
    );
  }

  /// Updates all [ScanHistoryEntry]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ScanHistoryEntry>> update(
    _is.DatabaseSession session,
    List<ScanHistoryEntry> rows, {
    _is.ColumnSelections<ScanHistoryEntryTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<ScanHistoryEntry>(
      rows,
      columns: columns?.call(ScanHistoryEntry.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [ScanHistoryEntry]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<ScanHistoryEntry> updateRow(
    _is.DatabaseSession session,
    ScanHistoryEntry row, {
    _is.ColumnSelections<ScanHistoryEntryTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<ScanHistoryEntry>(
      row,
      columns: columns?.call(ScanHistoryEntry.t),
      transaction: transaction,
    );
  }

  /// Updates a single [ScanHistoryEntry] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<ScanHistoryEntry?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<ScanHistoryEntryUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<ScanHistoryEntry>(
      id,
      columnValues: columnValues(ScanHistoryEntry.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [ScanHistoryEntry]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ScanHistoryEntry>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<ScanHistoryEntryUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<ScanHistoryEntryTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ScanHistoryEntryTable>? orderBy,
    _is.OrderByListBuilder<ScanHistoryEntryTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<ScanHistoryEntry>(
      columnValues: columnValues(ScanHistoryEntry.t.updateTable),
      where: where(ScanHistoryEntry.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ScanHistoryEntry.t),
      orderByList: orderByList?.call(ScanHistoryEntry.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [ScanHistoryEntry]s in the list and returns the deleted rows.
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
  Future<List<ScanHistoryEntry>> delete(
    _is.DatabaseSession session,
    List<ScanHistoryEntry> rows, {
    _is.OrderByBuilder<ScanHistoryEntryTable>? orderBy,
    _is.OrderByListBuilder<ScanHistoryEntryTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<ScanHistoryEntry>(
      rows,
      orderBy: orderBy?.call(ScanHistoryEntry.t),
      orderByList: orderByList?.call(ScanHistoryEntry.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [ScanHistoryEntry].
  Future<ScanHistoryEntry> deleteRow(
    _is.DatabaseSession session,
    ScanHistoryEntry row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<ScanHistoryEntry>(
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
  Future<List<ScanHistoryEntry>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ScanHistoryEntryTable> where,
    _is.OrderByBuilder<ScanHistoryEntryTable>? orderBy,
    _is.OrderByListBuilder<ScanHistoryEntryTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<ScanHistoryEntry>(
      where: where(ScanHistoryEntry.t),
      orderBy: orderBy?.call(ScanHistoryEntry.t),
      orderByList: orderByList?.call(ScanHistoryEntry.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ScanHistoryEntryTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<ScanHistoryEntry>(
      where: where?.call(ScanHistoryEntry.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [ScanHistoryEntry] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ScanHistoryEntryTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<ScanHistoryEntry>(
      where: where(ScanHistoryEntry.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
