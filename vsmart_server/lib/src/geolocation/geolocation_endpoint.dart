import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';

import '../generated/protocol.dart';

class GeolocationEndpoint extends Endpoint {
  static const retention = Duration(days: 30);
  static const maxHistoryEntries = 1000;

  Future<LocationPoint> recordLocation(
    Session session, {
    required double latitude,
    required double longitude,
    required DateTime recordedAt,
    double? accuracy,
    int? deviceId,
    required String source,
    String? syncId,
  }) async {
    final user = await _authenticatedUser(session);
    _validateLocation(latitude, longitude, accuracy, recordedAt);
    _validateSource(source);

    if (syncId != null) {
      if (syncId.isEmpty || syncId.length > 128) {
        throw Exception('Identifiant de synchronisation invalide');
      }
      final duplicate = await LocationPoint.db.findFirstRow(
        session,
        where: (t) => t.userId.equals(user.id!) & t.syncId.equals(syncId),
      );
      if (duplicate != null) return duplicate;
    }

    if (deviceId != null) {
      final device = await Device.db.findById(session, deviceId);
      if (device == null || device.ownerId != user.id) {
        throw Exception('Boîtier associé invalide');
      }
    }

    final now = DateTime.now().toUtc();
    return LocationPoint.db.insertRow(
      session,
      LocationPoint(
        userId: user.id!,
        deviceId: deviceId,
        latitude: latitude,
        longitude: longitude,
        accuracy: accuracy,
        recordedAt: recordedAt.toUtc(),
        source: source,
        syncId: syncId,
        createdAt: now,
      ),
    );
  }

  Future<List<LocationPoint>> getMyLocations(
    Session session, {
    int limit = 100,
  }) async {
    final user = await _authenticatedUser(session);
    return _getLocations(session, user.id!, limit);
  }

  Future<LocationPoint?> getMyLatestLocation(Session session) async {
    final user = await _authenticatedUser(session);
    final locations = await _getLocations(session, user.id!, 1);
    return locations.isEmpty ? null : locations.first;
  }

  Future<List<LocationPoint>> getTutorLocations(
    Session session, {
    required int userId,
    int limit = 100,
  }) async {
    final tutor = await _authenticatedUser(session);
    await _requireLocationPermission(session, tutor.id!, userId);
    return _getLocations(session, userId, limit);
  }

  Future<LocationPoint?> getTutorLatestLocation(
    Session session, {
    required int userId,
  }) async {
    final locations = await getTutorLocations(
      session,
      userId: userId,
      limit: 1,
    );
    return locations.isEmpty ? null : locations.first;
  }

  Future<void> deleteMyHistory(Session session) async {
    final user = await _authenticatedUser(session);
    await LocationPoint.db.deleteWhere(
      session,
      where: (t) => t.userId.equals(user.id!),
    );
  }

  Future<int> purgeExpiredLocations(Session session) async {
    final actor = await _authenticatedUser(session);
    if (actor.role != 'admin') {
      throw Exception('Accès administrateur requis');
    }
    final cutoff = DateTime.now().toUtc().subtract(retention);
    final expired = await LocationPoint.db.find(
      session,
      where: (t) => t.recordedAt < cutoff,
    );
    if (expired.isEmpty) return 0;
    await LocationPoint.db.deleteWhere(
      session,
      where: (t) => t.recordedAt < cutoff,
    );
    return expired.length;
  }

  Future<List<LocationPoint>> _getLocations(
    Session session,
    int userId,
    int limit,
  ) async {
    if (limit < 1 || limit > maxHistoryEntries) {
      throw Exception('Limite d’historique invalide');
    }
    return LocationPoint.db.find(
      session,
      where: (t) => t.userId.equals(userId),
      orderBy: (t) => t.recordedAt.desc(),
      limit: limit,
    );
  }

  Future<void> _requireLocationPermission(
    Session session,
    int tutorId,
    int userId,
  ) async {
    final relation = await TutorRelation.db.findFirstRow(
      session,
      where: (t) =>
          t.tutorId.equals(tutorId) &
          t.userId.equals(userId) &
          t.status.equals('active'),
    );
    if (relation == null || !relation.canViewLocation) {
      throw Exception('Accès à la géolocalisation interdit');
    }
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

  void _validateLocation(
    double latitude,
    double longitude,
    double? accuracy,
    DateTime recordedAt,
  ) {
    if (!latitude.isFinite ||
        !longitude.isFinite ||
        latitude < -90 ||
        latitude > 90 ||
        longitude < -180 ||
        longitude > 180) {
      throw Exception('Coordonnées GPS invalides');
    }
    if (accuracy != null &&
        (!accuracy.isFinite || accuracy < 0 || accuracy > 100000)) {
      throw Exception('Précision GPS invalide');
    }

    final now = DateTime.now().toUtc();
    final utcRecordedAt = recordedAt.toUtc();
    if (utcRecordedAt.isAfter(now.add(const Duration(minutes: 5)))) {
      throw Exception('Horodatage GPS futur');
    }
    if (utcRecordedAt.isBefore(now.subtract(retention))) {
      throw Exception('Position trop ancienne pour la rétention');
    }
  }

  void _validateSource(String source) {
    if (source.isEmpty || source.length > 32) {
      throw Exception('Source GPS invalide');
    }
  }
}
