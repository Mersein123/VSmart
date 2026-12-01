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

abstract class MediaAsset
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  MediaAsset._({
    this.id,
    required this.ownerId,
    required this.kind,
    required this.mimeType,
    required this.objectKey,
    required this.sizeBytes,
    this.expiresAt,
    required this.createdAt,
  });

  factory MediaAsset({
    int? id,
    required int ownerId,
    required String kind,
    required String mimeType,
    required String objectKey,
    required int sizeBytes,
    DateTime? expiresAt,
    required DateTime createdAt,
  }) = _MediaAssetImpl;

  factory MediaAsset.fromJson(Map<String, dynamic> jsonSerialization) {
    return MediaAsset(
      id: jsonSerialization['id'] as int?,
      ownerId: jsonSerialization['ownerId'] as int,
      kind: jsonSerialization['kind'] as String,
      mimeType: jsonSerialization['mimeType'] as String,
      objectKey: jsonSerialization['objectKey'] as String,
      sizeBytes: jsonSerialization['sizeBytes'] as int,
      expiresAt: jsonSerialization['expiresAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['expiresAt']),
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int ownerId;

  String kind;

  String mimeType;

  String objectKey;

  int sizeBytes;

  DateTime? expiresAt;

  DateTime createdAt;

  /// Returns a shallow copy of this [MediaAsset]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  MediaAsset copyWith({
    int? id,
    int? ownerId,
    String? kind,
    String? mimeType,
    String? objectKey,
    int? sizeBytes,
    DateTime? expiresAt = const _isc.$UndefinedDateTime(),
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'MediaAsset',
      if (id != null) 'id': id,
      'ownerId': ownerId,
      'kind': kind,
      'mimeType': mimeType,
      'objectKey': objectKey,
      'sizeBytes': sizeBytes,
      if (expiresAt != null) 'expiresAt': expiresAt?.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'MediaAsset',
      if (id != null) 'id': id,
      'ownerId': ownerId,
      'kind': kind,
      'mimeType': mimeType,
      'objectKey': objectKey,
      'sizeBytes': sizeBytes,
      if (expiresAt != null) 'expiresAt': expiresAt?.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _MediaAssetImpl extends MediaAsset {
  _MediaAssetImpl({
    int? id,
    required int ownerId,
    required String kind,
    required String mimeType,
    required String objectKey,
    required int sizeBytes,
    DateTime? expiresAt,
    required DateTime createdAt,
  }) : super._(
         id: id,
         ownerId: ownerId,
         kind: kind,
         mimeType: mimeType,
         objectKey: objectKey,
         sizeBytes: sizeBytes,
         expiresAt: expiresAt,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [MediaAsset]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  MediaAsset copyWith({
    Object? id = _Undefined,
    int? ownerId,
    String? kind,
    String? mimeType,
    String? objectKey,
    int? sizeBytes,
    DateTime? expiresAt = const _isc.$UndefinedDateTime(),
    DateTime? createdAt,
  }) {
    return MediaAsset(
      id: id is int? ? id : this.id,
      ownerId: ownerId ?? this.ownerId,
      kind: kind ?? this.kind,
      mimeType: mimeType ?? this.mimeType,
      objectKey: objectKey ?? this.objectKey,
      sizeBytes: sizeBytes ?? this.sizeBytes,
      expiresAt: expiresAt is _isc.UndefinedSentinel
          ? this.expiresAt
          : expiresAt,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
