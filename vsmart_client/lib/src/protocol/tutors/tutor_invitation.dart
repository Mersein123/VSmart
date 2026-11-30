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

abstract class TutorInvitation
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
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
      expiresAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['expiresAt'],
      ),
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      usedAt: jsonSerialization['usedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['usedAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int inviterId;

  int inviteeId;

  String tokenHash;

  String status;

  DateTime expiresAt;

  DateTime createdAt;

  DateTime? usedAt;

  /// Returns a shallow copy of this [TutorInvitation]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  TutorInvitation copyWith({
    int? id,
    int? inviterId,
    int? inviteeId,
    String? tokenHash,
    String? status,
    DateTime? expiresAt,
    DateTime? createdAt,
    DateTime? usedAt = const _isc.$UndefinedDateTime(),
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

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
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
  @_isc.useResult
  @override
  TutorInvitation copyWith({
    Object? id = _Undefined,
    int? inviterId,
    int? inviteeId,
    String? tokenHash,
    String? status,
    DateTime? expiresAt,
    DateTime? createdAt,
    DateTime? usedAt = const _isc.$UndefinedDateTime(),
  }) {
    return TutorInvitation(
      id: id is int? ? id : this.id,
      inviterId: inviterId ?? this.inviterId,
      inviteeId: inviteeId ?? this.inviteeId,
      tokenHash: tokenHash ?? this.tokenHash,
      status: status ?? this.status,
      expiresAt: expiresAt ?? this.expiresAt,
      createdAt: createdAt ?? this.createdAt,
      usedAt: usedAt is _isc.UndefinedSentinel ? this.usedAt : usedAt,
    );
  }
}
