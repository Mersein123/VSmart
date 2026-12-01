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

abstract class LocationPoint
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  LocationPoint._({
    this.id,
    required this.userId,
    this.deviceId,
    required this.latitude,
    required this.longitude,
    this.accuracy,
    required this.recordedAt,
    required this.source,
    this.syncId,
    required this.createdAt,
  });

  factory LocationPoint({
    int? id,
    required int userId,
    int? deviceId,
    required double latitude,
    required double longitude,
    double? accuracy,
    required DateTime recordedAt,
    required String source,
    String? syncId,
    required DateTime createdAt,
  }) = _LocationPointImpl;

  factory LocationPoint.fromJson(Map<String, dynamic> jsonSerialization) {
    return LocationPoint(
      id: jsonSerialization['id'] as int?,
      userId: jsonSerialization['userId'] as int,
      deviceId: jsonSerialization['deviceId'] as int?,
      latitude: (jsonSerialization['latitude'] as num).toDouble(),
      longitude: (jsonSerialization['longitude'] as num).toDouble(),
      accuracy: (jsonSerialization['accuracy'] as num?)?.toDouble(),
      recordedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['recordedAt'],
      ),
      source: jsonSerialization['source'] as String,
      syncId: jsonSerialization['syncId'] as String?,
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  static final t = LocationPointTable();

  static const db = LocationPointRepository._();

  @override
  int? id;

  int userId;

  int? deviceId;

  double latitude;

  double longitude;

  double? accuracy;

  DateTime recordedAt;

  String source;

  String? syncId;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [LocationPoint]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  LocationPoint copyWith({
    int? id,
    int? userId,
    int? deviceId,
    double? latitude,
    double? longitude,
    double? accuracy,
    DateTime? recordedAt,
    String? source,
    String? syncId,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'LocationPoint',
      if (id != null) 'id': id,
      'userId': userId,
      if (deviceId != null) 'deviceId': deviceId,
      'latitude': latitude,
      'longitude': longitude,
      if (accuracy != null) 'accuracy': accuracy,
      'recordedAt': recordedAt.toJson(),
      'source': source,
      if (syncId != null) 'syncId': syncId,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'LocationPoint',
      if (id != null) 'id': id,
      'userId': userId,
      if (deviceId != null) 'deviceId': deviceId,
      'latitude': latitude,
      'longitude': longitude,
      if (accuracy != null) 'accuracy': accuracy,
      'recordedAt': recordedAt.toJson(),
      'source': source,
      if (syncId != null) 'syncId': syncId,
      'createdAt': createdAt.toJson(),
    };
  }

  static LocationPointInclude include() {
    return LocationPointInclude._();
  }

  static LocationPointIncludeList includeList({
    _is.WhereExpressionBuilder<LocationPointTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<LocationPointTable>? orderBy,
    _is.OrderByListBuilder<LocationPointTable>? orderByList,
    LocationPointInclude? include,
  }) {
    return LocationPointIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(LocationPoint.t),
      orderByList: orderByList?.call(LocationPoint.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _LocationPointImpl extends LocationPoint {
  _LocationPointImpl({
    int? id,
    required int userId,
    int? deviceId,
    required double latitude,
    required double longitude,
    double? accuracy,
    required DateTime recordedAt,
    required String source,
    String? syncId,
    required DateTime createdAt,
  }) : super._(
         id: id,
         userId: userId,
         deviceId: deviceId,
         latitude: latitude,
         longitude: longitude,
         accuracy: accuracy,
         recordedAt: recordedAt,
         source: source,
         syncId: syncId,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [LocationPoint]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  LocationPoint copyWith({
    Object? id = _Undefined,
    int? userId,
    Object? deviceId = _Undefined,
    double? latitude,
    double? longitude,
    Object? accuracy = _Undefined,
    DateTime? recordedAt,
    String? source,
    Object? syncId = _Undefined,
    DateTime? createdAt,
  }) {
    return LocationPoint(
      id: id is int? ? id : this.id,
      userId: userId ?? this.userId,
      deviceId: deviceId is int? ? deviceId : this.deviceId,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      accuracy: accuracy is double? ? accuracy : this.accuracy,
      recordedAt: recordedAt ?? this.recordedAt,
      source: source ?? this.source,
      syncId: syncId is String? ? syncId : this.syncId,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class LocationPointUpdateTable extends _is.UpdateTable<LocationPointTable> {
  LocationPointUpdateTable(super.table);

  _is.ColumnValue<int, int> userId(int value) => _is.ColumnValue(
    table.userId,
    value,
  );

  _is.ColumnValue<int, int> deviceId(int? value) => _is.ColumnValue(
    table.deviceId,
    value,
  );

  _is.ColumnValue<double, double> latitude(double value) => _is.ColumnValue(
    table.latitude,
    value,
  );

  _is.ColumnValue<double, double> longitude(double value) => _is.ColumnValue(
    table.longitude,
    value,
  );

  _is.ColumnValue<double, double> accuracy(double? value) => _is.ColumnValue(
    table.accuracy,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> recordedAt(DateTime value) =>
      _is.ColumnValue(
        table.recordedAt,
        value,
      );

  _is.ColumnValue<String, String> source(String value) => _is.ColumnValue(
    table.source,
    value,
  );

  _is.ColumnValue<String, String> syncId(String? value) => _is.ColumnValue(
    table.syncId,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class LocationPointTable extends _is.Table<int?> {
  LocationPointTable({super.tableRelation})
    : super(tableName: 'location_point') {
    updateTable = LocationPointUpdateTable(this);
    userId = _is.ColumnInt(
      'userId',
      this,
    );
    deviceId = _is.ColumnInt(
      'deviceId',
      this,
    );
    latitude = _is.ColumnDouble(
      'latitude',
      this,
    );
    longitude = _is.ColumnDouble(
      'longitude',
      this,
    );
    accuracy = _is.ColumnDouble(
      'accuracy',
      this,
    );
    recordedAt = _is.ColumnDateTime(
      'recordedAt',
      this,
    );
    source = _is.ColumnString(
      'source',
      this,
    );
    syncId = _is.ColumnString(
      'syncId',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
    );
  }

  late final LocationPointUpdateTable updateTable;

  late final _is.ColumnInt userId;

  late final _is.ColumnInt deviceId;

  late final _is.ColumnDouble latitude;

  late final _is.ColumnDouble longitude;

  late final _is.ColumnDouble accuracy;

  late final _is.ColumnDateTime recordedAt;

  late final _is.ColumnString source;

  late final _is.ColumnString syncId;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    userId,
    deviceId,
    latitude,
    longitude,
    accuracy,
    recordedAt,
    source,
    syncId,
    createdAt,
  ];
}

class LocationPointInclude extends _is.IncludeObject {
  LocationPointInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => LocationPoint.t;
}

class LocationPointIncludeList extends _is.IncludeList {
  LocationPointIncludeList._({
    _is.WhereExpressionBuilder<LocationPointTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(LocationPoint.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => LocationPoint.t;
}

class LocationPointRepository {
  const LocationPointRepository._();

  /// Returns a list of [LocationPoint]s matching the given query parameters.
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
  Future<List<LocationPoint>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<LocationPointTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<LocationPointTable>? orderBy,
    _is.OrderByListBuilder<LocationPointTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<LocationPoint>(
      where: where?.call(LocationPoint.t),
      orderBy: orderBy?.call(LocationPoint.t),
      orderByList: orderByList?.call(LocationPoint.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [LocationPoint]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `LocationPoint.t`.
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
  _ida.Stream<List<LocationPoint>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<LocationPointTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<LocationPointTable>? orderBy,
    _is.OrderByListBuilder<LocationPointTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<LocationPoint>(
      where: where?.call(LocationPoint.t),
      orderBy: orderBy?.call(LocationPoint.t),
      orderByList: orderByList?.call(LocationPoint.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [LocationPoint] matching the given query parameters.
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
  Future<LocationPoint?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<LocationPointTable>? where,
    int? offset,
    _is.OrderByBuilder<LocationPointTable>? orderBy,
    _is.OrderByListBuilder<LocationPointTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<LocationPoint>(
      where: where?.call(LocationPoint.t),
      orderBy: orderBy?.call(LocationPoint.t),
      orderByList: orderByList?.call(LocationPoint.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [LocationPoint] by its [id] or null if no such row exists.
  Future<LocationPoint?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<LocationPoint>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [LocationPoint]s in the list and returns the inserted rows.
  ///
  /// The returned [LocationPoint]s will have their `id` fields set.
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
  Future<List<LocationPoint>> insert(
    _is.DatabaseSession session,
    List<LocationPoint> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<LocationPoint>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [LocationPoint] and returns the inserted row.
  ///
  /// The returned [LocationPoint] will have its `id` field set.
  Future<LocationPoint> insertRow(
    _is.DatabaseSession session,
    LocationPoint row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<LocationPoint>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [LocationPoint]s in the list and returns the resulting rows.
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
  /// The returned [LocationPoint]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<LocationPoint>> upsert(
    _is.DatabaseSession session,
    List<LocationPoint> rows, {
    required _is.ColumnSelections<LocationPointTable> conflictColumns,
    _is.ColumnSelections<LocationPointTable>? updateColumns,
    _is.WhereExpressionBuilder<LocationPointTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<LocationPoint>(
      rows,
      conflictColumns: conflictColumns(LocationPoint.t),
      updateColumns: updateColumns?.call(LocationPoint.t),
      updateWhere: updateWhere?.call(LocationPoint.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [LocationPoint] and returns the resulting row.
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
  /// The returned [LocationPoint] will have its `id` field set.
  Future<LocationPoint?> upsertRow(
    _is.DatabaseSession session,
    LocationPoint row, {
    required _is.ColumnSelections<LocationPointTable> conflictColumns,
    _is.ColumnSelections<LocationPointTable>? updateColumns,
    _is.WhereExpressionBuilder<LocationPointTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<LocationPoint>(
      row,
      conflictColumns: conflictColumns(LocationPoint.t),
      updateColumns: updateColumns?.call(LocationPoint.t),
      updateWhere: updateWhere?.call(LocationPoint.t),
      transaction: transaction,
    );
  }

  /// Updates all [LocationPoint]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<LocationPoint>> update(
    _is.DatabaseSession session,
    List<LocationPoint> rows, {
    _is.ColumnSelections<LocationPointTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<LocationPoint>(
      rows,
      columns: columns?.call(LocationPoint.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [LocationPoint]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<LocationPoint> updateRow(
    _is.DatabaseSession session,
    LocationPoint row, {
    _is.ColumnSelections<LocationPointTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<LocationPoint>(
      row,
      columns: columns?.call(LocationPoint.t),
      transaction: transaction,
    );
  }

  /// Updates a single [LocationPoint] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<LocationPoint?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<LocationPointUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<LocationPoint>(
      id,
      columnValues: columnValues(LocationPoint.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [LocationPoint]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<LocationPoint>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<LocationPointUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<LocationPointTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<LocationPointTable>? orderBy,
    _is.OrderByListBuilder<LocationPointTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<LocationPoint>(
      columnValues: columnValues(LocationPoint.t.updateTable),
      where: where(LocationPoint.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(LocationPoint.t),
      orderByList: orderByList?.call(LocationPoint.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [LocationPoint]s in the list and returns the deleted rows.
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
  Future<List<LocationPoint>> delete(
    _is.DatabaseSession session,
    List<LocationPoint> rows, {
    _is.OrderByBuilder<LocationPointTable>? orderBy,
    _is.OrderByListBuilder<LocationPointTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<LocationPoint>(
      rows,
      orderBy: orderBy?.call(LocationPoint.t),
      orderByList: orderByList?.call(LocationPoint.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [LocationPoint].
  Future<LocationPoint> deleteRow(
    _is.DatabaseSession session,
    LocationPoint row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<LocationPoint>(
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
  Future<List<LocationPoint>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<LocationPointTable> where,
    _is.OrderByBuilder<LocationPointTable>? orderBy,
    _is.OrderByListBuilder<LocationPointTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<LocationPoint>(
      where: where(LocationPoint.t),
      orderBy: orderBy?.call(LocationPoint.t),
      orderByList: orderByList?.call(LocationPoint.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<LocationPointTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<LocationPoint>(
      where: where?.call(LocationPoint.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [LocationPoint] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<LocationPointTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<LocationPoint>(
      where: where(LocationPoint.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
