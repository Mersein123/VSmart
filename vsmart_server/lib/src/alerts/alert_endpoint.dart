import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';

import '../generated/protocol.dart';

class AlertEndpoint extends Endpoint {
  static const allowedTypes = {'fall', 'obstacle', 'battery', 'custom'};
  static const allowedSeverities = {'low', 'medium', 'high', 'critical'};

  Future<Alert?> createAlert(
    Session session, {
    required int userId,
    int? deviceId,
    required String type,
    required String severity,
    String? message,
  }) async {
    final actor = await _authenticatedUser(session);
    if (actor.id != userId && actor.role != 'admin') {
      throw Exception('Création d’alerte interdite');
    }
    if (!allowedTypes.contains(type)) {
      throw Exception('Type d’alerte invalide');
    }
    if (!allowedSeverities.contains(severity)) {
      throw Exception('Niveau d’alerte invalide');
    }
    if (message != null && message.length > 500) {
      throw Exception('Message d’alerte trop long');
    }
    if (deviceId != null) {
      final device = await Device.db.findById(session, deviceId);
      if (device == null || device.ownerId != userId) {
        throw Exception('Boîtier associé invalide');
      }
    }

    final now = DateTime.now().toUtc();
    final cutoff = now.subtract(const Duration(seconds: 60));
    final recent = await Alert.db.find(
      session,
      where: (t) =>
          t.userId.equals(userId) &
          t.type.equals(type) &
          t.severity.equals(severity),
      orderBy: (t) => t.createdAt.desc(),
      limit: 10,
    );
    if (recent.any(
      (alert) => alert.createdAt.isAfter(cutoff) && alert.message == message,
    )) {
      return null;
    }

    return Alert.db.insertRow(
      session,
      Alert(
        userId: userId,
        deviceId: deviceId,
        type: type,
        severity: severity,
        message: message,
        status: 'open',
        createdAt: now,
      ),
    );
  }

  Future<List<Alert>> getMyAlerts(
    Session session, {
    int limit = 100,
  }) async {
    final user = await _authenticatedUser(session);
    return Alert.db.find(
      session,
      where: (t) => t.userId.equals(user.id!),
      orderBy: (t) => t.createdAt.desc(),
      limit: limit,
    );
  }

  Future<List<Alert>> getTutorAlerts(
    Session session, {
    required int userId,
    int limit = 100,
  }) async {
    final tutor = await _authenticatedUser(session);
    final relation = await TutorRelation.db.findFirstRow(
      session,
      where: (t) =>
          t.tutorId.equals(tutor.id!) &
          t.userId.equals(userId) &
          t.status.equals('active'),
    );
    if (relation == null || !relation.canReceiveAlerts) {
      throw Exception('Accès aux alertes interdit');
    }
    return Alert.db.find(
      session,
      where: (t) => t.userId.equals(userId),
      orderBy: (t) => t.createdAt.desc(),
      limit: limit,
    );
  }

  Future<Alert> resolveAlert(
    Session session, {
    required int alertId,
  }) async {
    final actor = await _authenticatedUser(session);
    final alert = await Alert.db.findById(session, alertId);
    if (alert == null) {
      throw Exception('Alerte introuvable');
    }
    if (alert.userId != actor.id && actor.role != 'admin') {
      throw Exception('Résolution d’alerte interdite');
    }
    if (alert.status != 'open') {
      throw Exception('Alerte déjà résolue');
    }
    return Alert.db.updateRow(
      session,
      alert.copyWith(
        status: 'resolved',
        resolvedAt: DateTime.now().toUtc(),
      ),
    );
  }

  Future<User> _authenticatedUser(Session session) async {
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
    return user;
  }
}
