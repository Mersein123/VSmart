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

abstract class LocationPoint
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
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
      recordedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['recordedAt'],
      ),
      source: jsonSerialization['source'] as String,
      syncId: jsonSerialization['syncId'] as String?,
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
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

  /// Returns a shallow copy of this [LocationPoint]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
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

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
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
  @_isc.useResult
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
