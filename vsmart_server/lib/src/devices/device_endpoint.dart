import 'dart:convert';
import 'dart:math';
import 'package:crypto/crypto.dart';
import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';
import '../generated/protocol.dart';

class DeviceEndpoint extends Endpoint {
  /// Enregistre un nouveau boîtier pour l'utilisateur connecté.
  /// Retourne le device créé et le secret d'appairage EN CLAIR
  /// (à transmettre une seule fois au boîtier via BLE).
  Future<({Device device, String pairingSecret})> register(
    Session session, {
    required String hardwareId,
    required String displayName,
  }) async {
    final authUserId = session.authenticated?.authUserId;
    if (authUserId == null) {
      throw Exception('Utilisateur non authentifié');
    }

    final user = await User.db.findFirstRow(
      session,
      where: (t) => t.authUserId.equals(authUserId),
    );
    if (user == null) {
      throw Exception('Profil métier introuvable');
    }

    final existing = await Device.db.findFirstRow(
      session,
      where: (t) => t.hardwareId.equals(hardwareId),
    );
    if (existing != null) {
      throw Exception('Ce boîtier est déjà enregistré');
    }

    // Génère un secret d'appairage aléatoire (32 octets → 64 hex chars)
    final secretBytes = List<int>.generate(
      32,
      (_) => Random.secure().nextInt(256),
    );
    final pairingSecret = secretBytes
        .map((b) => b.toRadixString(16).padLeft(2, '0'))
        .join();
    final pairingSecretHash = sha256
        .convert(utf8.encode(pairingSecret))
        .toString();

    final now = DateTime.now().toUtc();
    final device = await Device.db.insertRow(
      session,
      Device(
        hardwareId: hardwareId,
        displayName: displayName,
        ownerId: user.id!,
        pairingSecretHash: pairingSecretHash,
        status: 'pairing',
        createdAt: now,
      ),
    );

    return (device: device, pairingSecret: pairingSecret);
  }

  /// Liste les boîtiers de l'utilisateur connecté.
  Future<List<Device>> listMine(Session session) async {
    final authUserId = session.authenticated?.authUserId;
    if (authUserId == null) throw Exception('Utilisateur non authentifié');

    final user = await User.db.findFirstRow(
      session,
      where: (t) => t.authUserId.equals(authUserId),
    );
    if (user == null) return [];

    return Device.db.find(
      session,
      where: (t) => t.ownerId.equals(user.id!),
      orderBy: (t) => t.createdAt.desc(),
    );
  }

  /// Met à jour l'état d'un boîtier (heartbeat, batterie, firmware).
  /// Appelé par le serveur IoT ou par le boîtier lui-même.
  Future<void> heartbeat(
    Session session, {
    required int deviceId,
    required String pairingSecret,
    int? batteryLevel,
    String? firmwareVersion,
  }) async {
    if (batteryLevel != null && (batteryLevel < 0 || batteryLevel > 100)) {
      throw Exception('Niveau de batterie invalide');
    }
    if (firmwareVersion != null && firmwareVersion.length > 64) {
      throw Exception('Version du firmware invalide');
    }

    final device = await Device.db.findById(session, deviceId);
    if (device == null) throw Exception('Boîtier introuvable');

    final authUserId = session.authenticated?.authUserId;
    if (authUserId == null) {
      if (pairingSecret.isEmpty) {
        throw Exception('Secret d’appairage requis');
      }
      final pairingSecretHash = sha256
          .convert(utf8.encode(pairingSecret))
          .toString();
      if (pairingSecretHash != device.pairingSecretHash) {
        throw Exception('Secret d’appairage invalide');
      }
    } else {
      final user = await User.db.findFirstRow(
        session,
        where: (t) => t.authUserId.equals(authUserId),
      );
      if (user == null || device.ownerId != user.id) {
        throw Exception('Accès au boîtier interdit');
      }
    }

    await Device.db.updateRow(
      session,
      device.copyWith(
        batteryLevel: batteryLevel ?? device.batteryLevel,
        firmwareVersion: firmwareVersion ?? device.firmwareVersion,
        status: 'online',
        lastSeenAt: DateTime.now().toUtc(),
        updatedAt: DateTime.now().toUtc(),
      ),
    );
  }
}
