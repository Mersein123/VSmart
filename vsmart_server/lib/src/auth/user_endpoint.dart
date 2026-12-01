import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';
import '../generated/protocol.dart';

class UserEndpoint extends Endpoint {
  Future<User?> getMyProfile(Session session) async {
    final authUserId = session.authenticated?.authUserId;
    if (authUserId == null) throw Exception('Utilisateur non authentifié');

    return await User.db.findFirstRow(
      session,
      where: (t) => t.authUserId.equals(authUserId),
    );
  }

  Future<User> createProfile(
    Session session, {
    required String displayName,
    required String role,
  }) async {
    final authUserId = session.authenticated?.authUserId;
    if (authUserId == null) throw Exception('Utilisateur non authentifié');
    if (role != 'user' && role != 'tutor') {
      throw Exception('Rôle invalide : $role');
    }

    final existing = await User.db.findFirstRow(
      session,
      where: (t) => t.authUserId.equals(authUserId),
    );
    if (existing != null) throw Exception('Profil déjà existant');

    return await User.db.insertRow(
      session,
      User(
        authUserId: authUserId,
        displayName: displayName,
        role: role,
        createdAt: DateTime.now().toUtc(),
      ),
    );
  }
}