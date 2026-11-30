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

abstract class TutorRelation
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  TutorRelation._({
    this.id,
    required this.tutorId,
    required this.userId,
    required this.status,
    required this.canViewLocation,
    required this.canViewImages,
    required this.canMessage,
    required this.canReceiveAlerts,
    required this.createdAt,
    this.updatedAt,
  });

  factory TutorRelation({
    int? id,
    required int tutorId,
    required int userId,
    required String status,
    required bool canViewLocation,
    required bool canViewImages,
    required bool canMessage,
    required bool canReceiveAlerts,
    required DateTime createdAt,
    DateTime? updatedAt,
  }) = _TutorRelationImpl;

  factory TutorRelation.fromJson(Map<String, dynamic> jsonSerialization) {
    return TutorRelation(
      id: jsonSerialization['id'] as int?,
      tutorId: jsonSerialization['tutorId'] as int,
      userId: jsonSerialization['userId'] as int,
      status: jsonSerialization['status'] as String,
      canViewLocation: _is.BoolJsonExtension.fromJson(
        jsonSerialization['canViewLocation'],
      ),
      canViewImages: _is.BoolJsonExtension.fromJson(
        jsonSerialization['canViewImages'],
      ),
      canMessage: _is.BoolJsonExtension.fromJson(
        jsonSerialization['canMessage'],
      ),
      canReceiveAlerts: _is.BoolJsonExtension.fromJson(
        jsonSerialization['canReceiveAlerts'],
      ),
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  static final t = TutorRelationTable();

  static const db = TutorRelationRepository._();

  @override
  int? id;

  int tutorId;

  int userId;

  String status;

  bool canViewLocation;

  bool canViewImages;

  bool canMessage;

  bool canReceiveAlerts;

  DateTime createdAt;

  DateTime? updatedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [TutorRelation]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  TutorRelation copyWith({
    int? id,
    int? tutorId,
    int? userId,
    String? status,
    bool? canViewLocation,
    bool? canViewImages,
    bool? canMessage,
    bool? canReceiveAlerts,
    DateTime? createdAt,
    DateTime? updatedAt = const _is.$UndefinedDateTime(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'TutorRelation',
      if (id != null) 'id': id,
      'tutorId': tutorId,
      'userId': userId,
      'status': status,
      'canViewLocation': canViewLocation,
      'canViewImages': canViewImages,
      'canMessage': canMessage,
      'canReceiveAlerts': canReceiveAlerts,
      'createdAt': createdAt.toJson(),
      if (updatedAt != null) 'updatedAt': updatedAt?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'TutorRelation',
      if (id != null) 'id': id,
      'tutorId': tutorId,
      'userId': userId,
      'status': status,
      'canViewLocation': canViewLocation,
      'canViewImages': canViewImages,
      'canMessage': canMessage,
      'canReceiveAlerts': canReceiveAlerts,
      'createdAt': createdAt.toJson(),
      if (updatedAt != null) 'updatedAt': updatedAt?.toJson(),
    };
  }

  static TutorRelationInclude include() {
    return TutorRelationInclude._();
  }

  static TutorRelationIncludeList includeList({
    _is.WhereExpressionBuilder<TutorRelationTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<TutorRelationTable>? orderBy,
    _is.OrderByListBuilder<TutorRelationTable>? orderByList,
    TutorRelationInclude? include,
  }) {
    return TutorRelationIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(TutorRelation.t),
      orderByList: orderByList?.call(TutorRelation.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _TutorRelationImpl extends TutorRelation {
  _TutorRelationImpl({
    int? id,
    required int tutorId,
    required int userId,
    required String status,
    required bool canViewLocation,
    required bool canViewImages,
    required bool canMessage,
    required bool canReceiveAlerts,
    required DateTime createdAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         tutorId: tutorId,
         userId: userId,
         status: status,
         canViewLocation: canViewLocation,
         canViewImages: canViewImages,
         canMessage: canMessage,
         canReceiveAlerts: canReceiveAlerts,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [TutorRelation]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  TutorRelation copyWith({
    Object? id = _Undefined,
    int? tutorId,
    int? userId,
    String? status,
    bool? canViewLocation,
    bool? canViewImages,
    bool? canMessage,
    bool? canReceiveAlerts,
    DateTime? createdAt,
    DateTime? updatedAt = const _is.$UndefinedDateTime(),
  }) {
    return TutorRelation(
      id: id is int? ? id : this.id,
      tutorId: tutorId ?? this.tutorId,
      userId: userId ?? this.userId,
      status: status ?? this.status,
      canViewLocation: canViewLocation ?? this.canViewLocation,
      canViewImages: canViewImages ?? this.canViewImages,
      canMessage: canMessage ?? this.canMessage,
      canReceiveAlerts: canReceiveAlerts ?? this.canReceiveAlerts,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt is _is.UndefinedSentinel
          ? this.updatedAt
          : updatedAt,
    );
  }
}

class TutorRelationUpdateTable extends _is.UpdateTable<TutorRelationTable> {
  TutorRelationUpdateTable(super.table);

  _is.ColumnValue<int, int> tutorId(int value) => _is.ColumnValue(
    table.tutorId,
    value,
  );

  _is.ColumnValue<int, int> userId(int value) => _is.ColumnValue(
    table.userId,
    value,
  );

  _is.ColumnValue<String, String> status(String value) => _is.ColumnValue(
    table.status,
    value,
  );

  _is.ColumnValue<bool, bool> canViewLocation(bool value) => _is.ColumnValue(
    table.canViewLocation,
    value,
  );

  _is.ColumnValue<bool, bool> canViewImages(bool value) => _is.ColumnValue(
    table.canViewImages,
    value,
  );

  _is.ColumnValue<bool, bool> canMessage(bool value) => _is.ColumnValue(
    table.canMessage,
    value,
  );

  _is.ColumnValue<bool, bool> canReceiveAlerts(bool value) => _is.ColumnValue(
    table.canReceiveAlerts,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> updatedAt(DateTime? value) =>
      _is.ColumnValue(
        table.updatedAt,
        value,
      );
}

class TutorRelationTable extends _is.Table<int?> {
  TutorRelationTable({super.tableRelation})
    : super(tableName: 'tutor_relation') {
    updateTable = TutorRelationUpdateTable(this);
    tutorId = _is.ColumnInt(
      'tutorId',
      this,
    );
    userId = _is.ColumnInt(
      'userId',
      this,
    );
    status = _is.ColumnString(
      'status',
      this,
    );
    canViewLocation = _is.ColumnBool(
      'canViewLocation',
      this,
    );
    canViewImages = _is.ColumnBool(
      'canViewImages',
      this,
    );
    canMessage = _is.ColumnBool(
      'canMessage',
      this,
    );
    canReceiveAlerts = _is.ColumnBool(
      'canReceiveAlerts',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
    );
    updatedAt = _is.ColumnDateTime(
      'updatedAt',
      this,
    );
  }

  late final TutorRelationUpdateTable updateTable;

  late final _is.ColumnInt tutorId;

  late final _is.ColumnInt userId;

  late final _is.ColumnString status;

  late final _is.ColumnBool canViewLocation;

  late final _is.ColumnBool canViewImages;

  late final _is.ColumnBool canMessage;

  late final _is.ColumnBool canReceiveAlerts;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime updatedAt;

  @override
  List<_is.Column> get columns => [
    id,
    tutorId,
    userId,
    status,
    canViewLocation,
    canViewImages,
    canMessage,
    canReceiveAlerts,
    createdAt,
    updatedAt,
  ];
}

class TutorRelationInclude extends _is.IncludeObject {
  TutorRelationInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => TutorRelation.t;
}

class TutorRelationIncludeList extends _is.IncludeList {
  TutorRelationIncludeList._({
    _is.WhereExpressionBuilder<TutorRelationTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(TutorRelation.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => TutorRelation.t;
}

class TutorRelationRepository {
  const TutorRelationRepository._();

  /// Returns a list of [TutorRelation]s matching the given query parameters.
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
  Future<List<TutorRelation>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<TutorRelationTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<TutorRelationTable>? orderBy,
    _is.OrderByListBuilder<TutorRelationTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<TutorRelation>(
      where: where?.call(TutorRelation.t),
      orderBy: orderBy?.call(TutorRelation.t),
      orderByList: orderByList?.call(TutorRelation.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [TutorRelation]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `TutorRelation.t`.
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
  _ida.Stream<List<TutorRelation>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<TutorRelationTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<TutorRelationTable>? orderBy,
    _is.OrderByListBuilder<TutorRelationTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<TutorRelation>(
      where: where?.call(TutorRelation.t),
      orderBy: orderBy?.call(TutorRelation.t),
      orderByList: orderByList?.call(TutorRelation.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [TutorRelation] matching the given query parameters.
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
  Future<TutorRelation?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<TutorRelationTable>? where,
    int? offset,
    _is.OrderByBuilder<TutorRelationTable>? orderBy,
    _is.OrderByListBuilder<TutorRelationTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<TutorRelation>(
      where: where?.call(TutorRelation.t),
      orderBy: orderBy?.call(TutorRelation.t),
      orderByList: orderByList?.call(TutorRelation.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [TutorRelation] by its [id] or null if no such row exists.
  Future<TutorRelation?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<TutorRelation>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [TutorRelation]s in the list and returns the inserted rows.
  ///
  /// The returned [TutorRelation]s will have their `id` fields set.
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
  Future<List<TutorRelation>> insert(
    _is.DatabaseSession session,
    List<TutorRelation> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<TutorRelation>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [TutorRelation] and returns the inserted row.
  ///
  /// The returned [TutorRelation] will have its `id` field set.
  Future<TutorRelation> insertRow(
    _is.DatabaseSession session,
    TutorRelation row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<TutorRelation>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [TutorRelation]s in the list and returns the resulting rows.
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
  /// The returned [TutorRelation]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<TutorRelation>> upsert(
    _is.DatabaseSession session,
    List<TutorRelation> rows, {
    required _is.ColumnSelections<TutorRelationTable> conflictColumns,
    _is.ColumnSelections<TutorRelationTable>? updateColumns,
    _is.WhereExpressionBuilder<TutorRelationTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<TutorRelation>(
      rows,
      conflictColumns: conflictColumns(TutorRelation.t),
      updateColumns: updateColumns?.call(TutorRelation.t),
      updateWhere: updateWhere?.call(TutorRelation.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [TutorRelation] and returns the resulting row.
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
  /// The returned [TutorRelation] will have its `id` field set.
  Future<TutorRelation?> upsertRow(
    _is.DatabaseSession session,
    TutorRelation row, {
    required _is.ColumnSelections<TutorRelationTable> conflictColumns,
    _is.ColumnSelections<TutorRelationTable>? updateColumns,
    _is.WhereExpressionBuilder<TutorRelationTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<TutorRelation>(
      row,
      conflictColumns: conflictColumns(TutorRelation.t),
      updateColumns: updateColumns?.call(TutorRelation.t),
      updateWhere: updateWhere?.call(TutorRelation.t),
      transaction: transaction,
    );
  }

  /// Updates all [TutorRelation]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<TutorRelation>> update(
    _is.DatabaseSession session,
    List<TutorRelation> rows, {
    _is.ColumnSelections<TutorRelationTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<TutorRelation>(
      rows,
      columns: columns?.call(TutorRelation.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [TutorRelation]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<TutorRelation> updateRow(
    _is.DatabaseSession session,
    TutorRelation row, {
    _is.ColumnSelections<TutorRelationTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<TutorRelation>(
      row,
      columns: columns?.call(TutorRelation.t),
      transaction: transaction,
    );
  }

  /// Updates a single [TutorRelation] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<TutorRelation?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<TutorRelationUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<TutorRelation>(
      id,
      columnValues: columnValues(TutorRelation.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [TutorRelation]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<TutorRelation>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<TutorRelationUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<TutorRelationTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<TutorRelationTable>? orderBy,
    _is.OrderByListBuilder<TutorRelationTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<TutorRelation>(
      columnValues: columnValues(TutorRelation.t.updateTable),
      where: where(TutorRelation.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(TutorRelation.t),
      orderByList: orderByList?.call(TutorRelation.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [TutorRelation]s in the list and returns the deleted rows.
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
  Future<List<TutorRelation>> delete(
    _is.DatabaseSession session,
    List<TutorRelation> rows, {
    _is.OrderByBuilder<TutorRelationTable>? orderBy,
    _is.OrderByListBuilder<TutorRelationTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<TutorRelation>(
      rows,
      orderBy: orderBy?.call(TutorRelation.t),
      orderByList: orderByList?.call(TutorRelation.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [TutorRelation].
  Future<TutorRelation> deleteRow(
    _is.DatabaseSession session,
    TutorRelation row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<TutorRelation>(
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
  Future<List<TutorRelation>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<TutorRelationTable> where,
    _is.OrderByBuilder<TutorRelationTable>? orderBy,
    _is.OrderByListBuilder<TutorRelationTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<TutorRelation>(
      where: where(TutorRelation.t),
      orderBy: orderBy?.call(TutorRelation.t),
      orderByList: orderByList?.call(TutorRelation.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<TutorRelationTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<TutorRelation>(
      where: where?.call(TutorRelation.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [TutorRelation] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<TutorRelationTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<TutorRelation>(
      where: where(TutorRelation.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
