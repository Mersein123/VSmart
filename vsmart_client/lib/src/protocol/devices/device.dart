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

abstract class Device
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Device._({
    this.id,
    required this.hardwareId,
    required this.displayName,
    required this.ownerId,
    required this.pairingSecretHash,
    this.firmwareVersion,
    this.batteryLevel,
    this.lastSeenAt,
    required this.status,
    required this.createdAt,
    this.updatedAt,
  });

  factory Device({
    int? id,
    required String hardwareId,
    required String displayName,
    required int ownerId,
    required String pairingSecretHash,
    String? firmwareVersion,
    int? batteryLevel,
    DateTime? lastSeenAt,
    required String status,
    required DateTime createdAt,
    DateTime? updatedAt,
  }) = _DeviceImpl;

  factory Device.fromJson(Map<String, dynamic> jsonSerialization) {
    return Device(
      id: jsonSerialization['id'] as int?,
      hardwareId: jsonSerialization['hardwareId'] as String,
      displayName: jsonSerialization['displayName'] as String,
      ownerId: jsonSerialization['ownerId'] as int,
      pairingSecretHash: jsonSerialization['pairingSecretHash'] as String,
      firmwareVersion: jsonSerialization['firmwareVersion'] as String?,
      batteryLevel: jsonSerialization['batteryLevel'] as int?,
      lastSeenAt: jsonSerialization['lastSeenAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['lastSeenAt'],
            ),
      status: jsonSerialization['status'] as String,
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

  /// Identifiant matériel stable (MAC address ou numéro de série)
  String hardwareId;

  /// Nom convivial donné par l'utilisateur
  String displayName;

  /// Propriétaire du boîtier (relation vers User)
  int ownerId;

  /// Secret d'appairage (hash), pour empêcher un appairage non autorisé
  String pairingSecretHash;

  /// Version du firmware actuellement installée
  String? firmwareVersion;

  /// Dernier niveau de batterie connu (0-100)
  int? batteryLevel;

  /// Dernière date où le boîtier a été vu en ligne
  DateTime? lastSeenAt;

  /// État : 'online', 'offline', 'pairing'
  String status;

  /// Date de création
  DateTime createdAt;

  /// Date de dernière modification
  DateTime? updatedAt;

  /// Returns a shallow copy of this [Device]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Device copyWith({
    int? id,
    String? hardwareId,
    String? displayName,
    int? ownerId,
    String? pairingSecretHash,
    String? firmwareVersion,
    int? batteryLevel,
    DateTime? lastSeenAt = const _isc.$UndefinedDateTime(),
    String? status,
    DateTime? createdAt,
    DateTime? updatedAt = const _isc.$UndefinedDateTime(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Device',
      if (id != null) 'id': id,
      'hardwareId': hardwareId,
      'displayName': displayName,
      'ownerId': ownerId,
      'pairingSecretHash': pairingSecretHash,
      if (firmwareVersion != null) 'firmwareVersion': firmwareVersion,
      if (batteryLevel != null) 'batteryLevel': batteryLevel,
      if (lastSeenAt != null) 'lastSeenAt': lastSeenAt?.toJson(),
      'status': status,
      'createdAt': createdAt.toJson(),
      if (updatedAt != null) 'updatedAt': updatedAt?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Device',
      if (id != null) 'id': id,
      'hardwareId': hardwareId,
      'displayName': displayName,
      'ownerId': ownerId,
      'pairingSecretHash': pairingSecretHash,
      if (firmwareVersion != null) 'firmwareVersion': firmwareVersion,
      if (batteryLevel != null) 'batteryLevel': batteryLevel,
      if (lastSeenAt != null) 'lastSeenAt': lastSeenAt?.toJson(),
      'status': status,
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

class _DeviceImpl extends Device {
  _DeviceImpl({
    int? id,
    required String hardwareId,
    required String displayName,
    required int ownerId,
    required String pairingSecretHash,
    String? firmwareVersion,
    int? batteryLevel,
    DateTime? lastSeenAt,
    required String status,
    required DateTime createdAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         hardwareId: hardwareId,
         displayName: displayName,
         ownerId: ownerId,
         pairingSecretHash: pairingSecretHash,
         firmwareVersion: firmwareVersion,
         batteryLevel: batteryLevel,
         lastSeenAt: lastSeenAt,
         status: status,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [Device]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Device copyWith({
    Object? id = _Undefined,
    String? hardwareId,
    String? displayName,
    int? ownerId,
    String? pairingSecretHash,
    Object? firmwareVersion = _Undefined,
    Object? batteryLevel = _Undefined,
    DateTime? lastSeenAt = const _isc.$UndefinedDateTime(),
    String? status,
    DateTime? createdAt,
    DateTime? updatedAt = const _isc.$UndefinedDateTime(),
  }) {
    return Device(
      id: id is int? ? id : this.id,
      hardwareId: hardwareId ?? this.hardwareId,
      displayName: displayName ?? this.displayName,
      ownerId: ownerId ?? this.ownerId,
      pairingSecretHash: pairingSecretHash ?? this.pairingSecretHash,
      firmwareVersion: firmwareVersion is String?
          ? firmwareVersion
          : this.firmwareVersion,
      batteryLevel: batteryLevel is int? ? batteryLevel : this.batteryLevel,
      lastSeenAt: lastSeenAt is _isc.UndefinedSentinel
          ? this.lastSeenAt
          : lastSeenAt,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt is _isc.UndefinedSentinel
          ? this.updatedAt
          : updatedAt,
    );
  }
}
