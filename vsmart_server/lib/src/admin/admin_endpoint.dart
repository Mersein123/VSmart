import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';

import '../generated/protocol.dart';

class AdminEndpoint extends Endpoint {
  Future<Map<String, int>> getStats(Session session) async {
    final admin = await _requireAdmin(session);
    await _recordActivity(
      session,
      admin.id,
      'view_stats',
      'platform',
      null,
    );
    final users = await User.db.find(session);
    final devices = await Device.db.find(session);
    final activeRelations = await TutorRelation.db.find(
      session,
      where: (t) => t.status.equals('active'),
    );
    final openAlerts = await Alert.db.find(
      session,
      where: (t) => t.status.equals('open'),
    );
    return {
      'users': users.length,
      'devices': devices.length,
      'activeRelations': activeRelations.length,
      'openAlerts': openAlerts.length,
    };
  }

  Future<List<ActivityLog>> getActivityLogs(
    Session session, {
    int limit = 100,
  }) async {
    final admin = await _requireAdmin(session);
    await _recordActivity(
      session,
      admin.id,
      'view_activity_logs',
      'activity_log',
      null,
    );
    if (limit < 1 || limit > 1000) {
      throw Exception('Limite de journal invalide');
    }
    return ActivityLog.db.find(
      session,
      orderBy: (t) => t.createdAt.desc(),
      limit: limit,
    );
  }

  Future<ActivityLog> recordSensitiveAction(
    Session session, {
    required String action,
    required String targetType,
    String? targetId,
  }) async {
    final admin = await _requireAdmin(session);
    if (action.isEmpty ||
        action.length > 64 ||
        targetType.isEmpty ||
        targetType.length > 64 ||
        (targetId != null && targetId.length > 128)) {
      throw Exception('Entrée de journal invalide');
    }
    return _recordActivity(
      session,
      admin.id,
      action,
      targetType,
      targetId,
    );
  }

  Future<User> _requireAdmin(Session session) async {
    final authUserId = session.authenticated?.authUserId;
    if (authUserId == null) {
      throw Exception('Utilisateur non authentifié');
    }
    final user = await User.db.findFirstRow(
      session,
      where: (t) => t.authUserId.equals(authUserId),
    );
    if (user == null || user.role != 'admin') {
      throw Exception('Accès administrateur requis');
    }
    return user;
  }

  Future<ActivityLog> _recordActivity(
    Session session,
    int? actorUserId,
    String action,
    String targetType,
    String? targetId,
  ) {
    return ActivityLog.db.insertRow(
      session,
      ActivityLog(
        actorUserId: actorUserId,
        action: action,
        targetType: targetType,
        targetId: targetId,
        createdAt: DateTime.now().toUtc(),
      ),
    );
  }
}
