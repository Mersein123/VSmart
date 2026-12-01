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
import 'package:serverpod_client/serverpod_client.dart' as _isc;

abstract class Alert
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Alert._({
    this.id,
    required this.userId,
    this.deviceId,
    required this.type,
    required this.severity,
    this.message,
    required this.status,
    required this.createdAt,
    this.resolvedAt,
  });

  factory Alert({
    int? id,
    required int userId,
    int? deviceId,
    required String type,
    required String severity,
    String? message,
    required String status,
    required DateTime createdAt,
    DateTime? resolvedAt,
  }) = _AlertImpl;

  factory Alert.fromJson(Map<String, dynamic> jsonSerialization) {
    return Alert(
      id: jsonSerialization['id'] as int?,
      userId: jsonSerialization['userId'] as int,
      deviceId: jsonSerialization['deviceId'] as int?,
      type: jsonSerialization['type'] as String,
      severity: jsonSerialization['severity'] as String,
      message: jsonSerialization['message'] as String?,
      status: jsonSerialization['status'] as String,
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      resolvedAt: jsonSerialization['resolvedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['resolvedAt'],
            ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int userId;

  int? deviceId;

  String type;

  String severity;

  String? message;

  String status;

  DateTime createdAt;

  DateTime? resolvedAt;

  /// Returns a shallow copy of this [Alert]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Alert copyWith({
    int? id,
    int? userId,
    int? deviceId,
    String? type,
    String? severity,
    String? message,
    String? status,
    DateTime? createdAt,
    DateTime? resolvedAt = const _isc.$UndefinedDateTime(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Alert',
      if (id != null) 'id': id,
      'userId': userId,
      if (deviceId != null) 'deviceId': deviceId,
      'type': type,
      'severity': severity,
      if (message != null) 'message': message,
      'status': status,
      'createdAt': createdAt.toJson(),
      if (resolvedAt != null) 'resolvedAt': resolvedAt?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Alert',
      if (id != null) 'id': id,
      'userId': userId,
      if (deviceId != null) 'deviceId': deviceId,
      'type': type,
      'severity': severity,
      if (message != null) 'message': message,
      'status': status,
      'createdAt': createdAt.toJson(),
      if (resolvedAt != null) 'resolvedAt': resolvedAt?.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _AlertImpl extends Alert {
  _AlertImpl({
    int? id,
    required int userId,
    int? deviceId,
    required String type,
    required String severity,
    String? message,
    required String status,
    required DateTime createdAt,
    DateTime? resolvedAt,
  }) : super._(
         id: id,
         userId: userId,
         deviceId: deviceId,
         type: type,
         severity: severity,
         message: message,
         status: status,
         createdAt: createdAt,
         resolvedAt: resolvedAt,
       );

  /// Returns a shallow copy of this [Alert]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Alert copyWith({
    Object? id = _Undefined,
    int? userId,
    Object? deviceId = _Undefined,
    String? type,
    String? severity,
    Object? message = _Undefined,
    String? status,
    DateTime? createdAt,
    DateTime? resolvedAt = const _isc.$UndefinedDateTime(),
  }) {
    return Alert(
      id: id is int? ? id : this.id,
      userId: userId ?? this.userId,
      deviceId: deviceId is int? ? deviceId : this.deviceId,
      type: type ?? this.type,
      severity: severity ?? this.severity,
      message: message is String? ? message : this.message,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      resolvedAt: resolvedAt is _isc.UndefinedSentinel
          ? this.resolvedAt
          : resolvedAt,
    );
  }
}
