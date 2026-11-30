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

abstract class TutorRelation
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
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
      canViewLocation: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['canViewLocation'],
      ),
      canViewImages: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['canViewImages'],
      ),
      canMessage: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['canMessage'],
      ),
      canReceiveAlerts: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['canReceiveAlerts'],
      ),
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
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

  /// Returns a shallow copy of this [TutorRelation]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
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
    DateTime? updatedAt = const _isc.$UndefinedDateTime(),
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

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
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
  @_isc.useResult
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
    DateTime? updatedAt = const _isc.$UndefinedDateTime(),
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
      updatedAt: updatedAt is _isc.UndefinedSentinel
          ? this.updatedAt
          : updatedAt,
    );
  }
}
