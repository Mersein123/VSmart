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

abstract class TutorInvitation
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  TutorInvitation._({
    this.id,
    required this.inviterId,
    required this.inviteeId,
    required this.tokenHash,
    required this.status,
    required this.expiresAt,
    required this.createdAt,
    this.usedAt,
  });

  factory TutorInvitation({
    int? id,
    required int inviterId,
    required int inviteeId,
    required String tokenHash,
    required String status,
    required DateTime expiresAt,
    required DateTime createdAt,
    DateTime? usedAt,
  }) = _TutorInvitationImpl;

  factory TutorInvitation.fromJson(Map<String, dynamic> jsonSerialization) {
    return TutorInvitation(
      id: jsonSerialization['id'] as int?,
      inviterId: jsonSerialization['inviterId'] as int,
      inviteeId: jsonSerialization['inviteeId'] as int,
      tokenHash: jsonSerialization['tokenHash'] as String,
      status: jsonSerialization['status'] as String,
      expiresAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['expiresAt'],
      ),
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      usedAt: jsonSerialization['usedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['usedAt']),
    );
  }

  static final t = TutorInvitationTable();

  static const db = TutorInvitationRepository._();

  @override
  int? id;

  int inviterId;

  int inviteeId;

  String tokenHash;

  String status;

  DateTime expiresAt;

  DateTime createdAt;

  DateTime? usedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [TutorInvitation]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  TutorInvitation copyWith({
    int? id,
    int? inviterId,
    int? inviteeId,
    String? tokenHash,
    String? status,
    DateTime? expiresAt,
    DateTime? createdAt,
    DateTime? usedAt = const _is.$UndefinedDateTime(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'TutorInvitation',
      if (id != null) 'id': id,
      'inviterId': inviterId,
      'inviteeId': inviteeId,
      'tokenHash': tokenHash,
      'status': status,
      'expiresAt': expiresAt.toJson(),
      'createdAt': createdAt.toJson(),
      if (usedAt != null) 'usedAt': usedAt?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'TutorInvitation',
      if (id != null) 'id': id,
      'inviterId': inviterId,
      'inviteeId': inviteeId,
      'tokenHash': tokenHash,
      'status': status,
      'expiresAt': expiresAt.toJson(),
      'createdAt': createdAt.toJson(),
      if (usedAt != null) 'usedAt': usedAt?.toJson(),
    };
  }

  static TutorInvitationInclude include() {
    return TutorInvitationInclude._();
  }

  static TutorInvitationIncludeList includeList({
    _is.WhereExpressionBuilder<TutorInvitationTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<TutorInvitationTable>? orderBy,
    _is.OrderByListBuilder<TutorInvitationTable>? orderByList,
    TutorInvitationInclude? include,
  }) {
    return TutorInvitationIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(TutorInvitation.t),
      orderByList: orderByList?.call(TutorInvitation.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _TutorInvitationImpl extends TutorInvitation {
  _TutorInvitationImpl({
    int? id,
    required int inviterId,
    required int inviteeId,
    required String tokenHash,
    required String status,
    required DateTime expiresAt,
    required DateTime createdAt,
    DateTime? usedAt,
  }) : super._(
         id: id,
         inviterId: inviterId,
         inviteeId: inviteeId,
         tokenHash: tokenHash,
         status: status,
         expiresAt: expiresAt,
         createdAt: createdAt,
         usedAt: usedAt,
       );

  /// Returns a shallow copy of this [TutorInvitation]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  TutorInvitation copyWith({
    Object? id = _Undefined,
    int? inviterId,
    int? inviteeId,
    String? tokenHash,
    String? status,
    DateTime? expiresAt,
    DateTime? createdAt,
    DateTime? usedAt = const _is.$UndefinedDateTime(),
  }) {
    return TutorInvitation(
      id: id is int? ? id : this.id,
      inviterId: inviterId ?? this.inviterId,
      inviteeId: inviteeId ?? this.inviteeId,
      tokenHash: tokenHash ?? this.tokenHash,
      status: status ?? this.status,
      expiresAt: expiresAt ?? this.expiresAt,
      createdAt: createdAt ?? this.createdAt,
      usedAt: usedAt is _is.UndefinedSentinel ? this.usedAt : usedAt,
    );
  }
}

class TutorInvitationUpdateTable extends _is.UpdateTable<TutorInvitationTable> {
  TutorInvitationUpdateTable(super.table);

  _is.ColumnValue<int, int> inviterId(int value) => _is.ColumnValue(
    table.inviterId,
    value,
  );

  _is.ColumnValue<int, int> inviteeId(int value) => _is.ColumnValue(
    table.inviteeId,
    value,
  );

  _is.ColumnValue<String, String> tokenHash(String value) => _is.ColumnValue(
    table.tokenHash,
    value,
  );

  _is.ColumnValue<String, String> status(String value) => _is.ColumnValue(
    table.status,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> expiresAt(DateTime value) =>
      _is.ColumnValue(
        table.expiresAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> usedAt(DateTime? value) =>
      _is.ColumnValue(
        table.usedAt,
        value,
      );
}

class TutorInvitationTable extends _is.Table<int?> {
  TutorInvitationTable({super.tableRelation})
    : super(tableName: 'tutor_invitation') {
    updateTable = TutorInvitationUpdateTable(this);
    inviterId = _is.ColumnInt(
      'inviterId',
      this,
    );
    inviteeId = _is.ColumnInt(
      'inviteeId',
      this,
    );
    tokenHash = _is.ColumnString(
      'tokenHash',
      this,
    );
    status = _is.ColumnString(
      'status',
      this,
    );
    expiresAt = _is.ColumnDateTime(
      'expiresAt',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
    );
    usedAt = _is.ColumnDateTime(
      'usedAt',
      this,
    );
  }

  late final TutorInvitationUpdateTable updateTable;

  late final _is.ColumnInt inviterId;

  late final _is.ColumnInt inviteeId;

  late final _is.ColumnString tokenHash;

  late final _is.ColumnString status;

  late final _is.ColumnDateTime expiresAt;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime usedAt;

  @override
  List<_is.Column> get columns => [
    id,
    inviterId,
    inviteeId,
    tokenHash,
    status,
    expiresAt,
    createdAt,
    usedAt,
  ];
}

class TutorInvitationInclude extends _is.IncludeObject {
  TutorInvitationInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => TutorInvitation.t;
}

class TutorInvitationIncludeList extends _is.IncludeList {
  TutorInvitationIncludeList._({
    _is.WhereExpressionBuilder<TutorInvitationTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(TutorInvitation.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => TutorInvitation.t;
}

class TutorInvitationRepository {
  const TutorInvitationRepository._();

  /// Returns a list of [TutorInvitation]s matching the given query parameters.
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
  Future<List<TutorInvitation>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<TutorInvitationTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<TutorInvitationTable>? orderBy,
    _is.OrderByListBuilder<TutorInvitationTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<TutorInvitation>(
      where: where?.call(TutorInvitation.t),
      orderBy: orderBy?.call(TutorInvitation.t),
      orderByList: orderByList?.call(TutorInvitation.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [TutorInvitation]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `TutorInvitation.t`.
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
  _ida.Stream<List<TutorInvitation>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<TutorInvitationTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<TutorInvitationTable>? orderBy,
    _is.OrderByListBuilder<TutorInvitationTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<TutorInvitation>(
      where: where?.call(TutorInvitation.t),
      orderBy: orderBy?.call(TutorInvitation.t),
      orderByList: orderByList?.call(TutorInvitation.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [TutorInvitation] matching the given query parameters.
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
  Future<TutorInvitation?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<TutorInvitationTable>? where,
    int? offset,
    _is.OrderByBuilder<TutorInvitationTable>? orderBy,
    _is.OrderByListBuilder<TutorInvitationTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<TutorInvitation>(
      where: where?.call(TutorInvitation.t),
      orderBy: orderBy?.call(TutorInvitation.t),
      orderByList: orderByList?.call(TutorInvitation.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [TutorInvitation] by its [id] or null if no such row exists.
  Future<TutorInvitation?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<TutorInvitation>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [TutorInvitation]s in the list and returns the inserted rows.
  ///
  /// The returned [TutorInvitation]s will have their `id` fields set.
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
  Future<List<TutorInvitation>> insert(
    _is.DatabaseSession session,
    List<TutorInvitation> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<TutorInvitation>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [TutorInvitation] and returns the inserted row.
  ///
  /// The returned [TutorInvitation] will have its `id` field set.
  Future<TutorInvitation> insertRow(
    _is.DatabaseSession session,
    TutorInvitation row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<TutorInvitation>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [TutorInvitation]s in the list and returns the resulting rows.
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
  /// The returned [TutorInvitation]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<TutorInvitation>> upsert(
    _is.DatabaseSession session,
    List<TutorInvitation> rows, {
    required _is.ColumnSelections<TutorInvitationTable> conflictColumns,
    _is.ColumnSelections<TutorInvitationTable>? updateColumns,
    _is.WhereExpressionBuilder<TutorInvitationTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<TutorInvitation>(
      rows,
      conflictColumns: conflictColumns(TutorInvitation.t),
      updateColumns: updateColumns?.call(TutorInvitation.t),
      updateWhere: updateWhere?.call(TutorInvitation.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [TutorInvitation] and returns the resulting row.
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
  /// The returned [TutorInvitation] will have its `id` field set.
  Future<TutorInvitation?> upsertRow(
    _is.DatabaseSession session,
    TutorInvitation row, {
    required _is.ColumnSelections<TutorInvitationTable> conflictColumns,
    _is.ColumnSelections<TutorInvitationTable>? updateColumns,
    _is.WhereExpressionBuilder<TutorInvitationTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<TutorInvitation>(
      row,
      conflictColumns: conflictColumns(TutorInvitation.t),
      updateColumns: updateColumns?.call(TutorInvitation.t),
      updateWhere: updateWhere?.call(TutorInvitation.t),
      transaction: transaction,
    );
  }

  /// Updates all [TutorInvitation]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<TutorInvitation>> update(
    _is.DatabaseSession session,
    List<TutorInvitation> rows, {
    _is.ColumnSelections<TutorInvitationTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<TutorInvitation>(
      rows,
      columns: columns?.call(TutorInvitation.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [TutorInvitation]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<TutorInvitation> updateRow(
    _is.DatabaseSession session,
    TutorInvitation row, {
    _is.ColumnSelections<TutorInvitationTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<TutorInvitation>(
      row,
      columns: columns?.call(TutorInvitation.t),
      transaction: transaction,
    );
  }

  /// Updates a single [TutorInvitation] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<TutorInvitation?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<TutorInvitationUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<TutorInvitation>(
      id,
      columnValues: columnValues(TutorInvitation.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [TutorInvitation]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<TutorInvitation>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<TutorInvitationUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<TutorInvitationTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<TutorInvitationTable>? orderBy,
    _is.OrderByListBuilder<TutorInvitationTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<TutorInvitation>(
      columnValues: columnValues(TutorInvitation.t.updateTable),
      where: where(TutorInvitation.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(TutorInvitation.t),
      orderByList: orderByList?.call(TutorInvitation.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [TutorInvitation]s in the list and returns the deleted rows.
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
  Future<List<TutorInvitation>> delete(
    _is.DatabaseSession session,
    List<TutorInvitation> rows, {
    _is.OrderByBuilder<TutorInvitationTable>? orderBy,
    _is.OrderByListBuilder<TutorInvitationTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<TutorInvitation>(
      rows,
      orderBy: orderBy?.call(TutorInvitation.t),
      orderByList: orderByList?.call(TutorInvitation.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [TutorInvitation].
  Future<TutorInvitation> deleteRow(
    _is.DatabaseSession session,
    TutorInvitation row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<TutorInvitation>(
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
  Future<List<TutorInvitation>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<TutorInvitationTable> where,
    _is.OrderByBuilder<TutorInvitationTable>? orderBy,
    _is.OrderByListBuilder<TutorInvitationTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<TutorInvitation>(
      where: where(TutorInvitation.t),
      orderBy: orderBy?.call(TutorInvitation.t),
      orderByList: orderByList?.call(TutorInvitation.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<TutorInvitationTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<TutorInvitation>(
      where: where?.call(TutorInvitation.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [TutorInvitation] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<TutorInvitationTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<TutorInvitation>(
      where: where(TutorInvitation.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
