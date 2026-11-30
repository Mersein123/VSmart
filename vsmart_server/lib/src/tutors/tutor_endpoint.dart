import 'dart:convert';
import 'dart:math';

import 'package:crypto/crypto.dart';
import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';

import '../generated/protocol.dart';

class TutorEndpoint extends Endpoint {
  Future<({TutorInvitation invitation, String invitationToken})>
  createInvitation(
    Session session, {
    required int inviteeId,
  }) async {
    final inviter = await _authenticatedUser(session);
    if (inviter.role != 'tutor') {
      throw Exception('Seul un tuteur peut créer une invitation');
    }
    if (inviter.id == inviteeId) {
      throw Exception('Une personne ne peut pas devenir son propre tuteur');
    }

    final invitee = await User.db.findById(session, inviteeId);
    if (invitee == null) {
      throw Exception('Utilisateur introuvable');
    }
    if (invitee.role == 'admin') {
      throw Exception('Cette invitation est interdite');
    }

    await TutorInvitation.db.deleteWhere(
      session,
      where: (t) =>
          t.inviterId.equals(inviter.id!) &
          t.inviteeId.equals(inviteeId) &
          t.status.equals('pending'),
    );

    final secretBytes = List<int>.generate(
      32,
      (_) => Random.secure().nextInt(256),
    );
    final token = baseUrlSafeEncode(secretBytes);
    final tokenHash = sha256.convert(utf8.encode(token)).toString();
    final now = DateTime.now().toUtc();

    final invitation = await TutorInvitation.db.insertRow(
      session,
      TutorInvitation(
        inviterId: inviter.id!,
        inviteeId: inviteeId,
        tokenHash: tokenHash,
        status: 'pending',
        expiresAt: now.add(const Duration(hours: 24)),
        createdAt: now,
      ),
    );
    return (invitation: invitation, invitationToken: token);
  }

  Future<TutorRelation> acceptInvitation(
    Session session, {
    required int invitationId,
    required String invitationToken,
  }) async {
    final invitee = await _authenticatedUser(session);
    final invitation = await TutorInvitation.db.findById(
      session,
      invitationId,
    );
    if (invitation == null) {
      throw Exception('Invitation introuvable');
    }
    if (invitation.inviteeId != invitee.id) {
      throw Exception('Invitation destinée à un autre utilisateur');
    }
    if (invitation.status != 'pending') {
      throw Exception('Invitation non disponible');
    }
    if (invitation.expiresAt.isBefore(DateTime.now().toUtc())) {
      await TutorInvitation.db.updateRow(
        session,
        invitation.copyWith(status: 'expired'),
      );
      throw Exception('Invitation expirée');
    }

    final tokenHash = sha256.convert(utf8.encode(invitationToken)).toString();
    if (tokenHash != invitation.tokenHash) {
      throw Exception('Jeton d’invitation invalide');
    }

    final existing = await TutorRelation.db.findFirstRow(
      session,
      where: (t) =>
          t.tutorId.equals(invitation.inviterId) &
          t.userId.equals(invitation.inviteeId),
    );
    if (existing != null && existing.status == 'active') {
      throw Exception('Relation déjà active');
    }

    final now = DateTime.now().toUtc();
    final relation = existing == null
        ? await TutorRelation.db.insertRow(
            session,
            TutorRelation(
              tutorId: invitation.inviterId,
              userId: invitation.inviteeId,
              status: 'active',
              canViewLocation: false,
              canViewImages: false,
              canMessage: false,
              canReceiveAlerts: false,
              createdAt: now,
            ),
          )
        : await TutorRelation.db.updateRow(
            session,
            existing.copyWith(
              status: 'active',
              canViewLocation: false,
              canViewImages: false,
              canMessage: false,
              canReceiveAlerts: false,
              updatedAt: now,
            ),
          );

    await TutorInvitation.db.updateRow(
      session,
      invitation.copyWith(status: 'accepted', usedAt: now),
    );
    return relation;
  }

  Future<void> revokeRelation(
    Session session, {
    required int relationId,
  }) async {
    final actor = await _authenticatedUser(session);
    final relation = await TutorRelation.db.findById(session, relationId);
    if (relation == null) {
      throw Exception('Relation introuvable');
    }
    if (relation.tutorId != actor.id && relation.userId != actor.id) {
      throw Exception('Accès à la relation interdit');
    }

    await TutorRelation.db.updateRow(
      session,
      relation.copyWith(
        status: 'revoked',
        canViewLocation: false,
        canViewImages: false,
        canMessage: false,
        canReceiveAlerts: false,
        updatedAt: DateTime.now().toUtc(),
      ),
    );
  }

  Future<TutorRelation> updatePermissions(
    Session session, {
    required int relationId,
    required bool canViewLocation,
    required bool canViewImages,
    required bool canMessage,
    required bool canReceiveAlerts,
  }) async {
    final user = await _authenticatedUser(session);
    final relation = await TutorRelation.db.findById(session, relationId);
    if (relation == null) {
      throw Exception('Relation introuvable');
    }
    if (relation.userId != user.id) {
      throw Exception('Seule la personne suivie peut modifier les permissions');
    }
    if (relation.status != 'active') {
      throw Exception('Relation inactive');
    }

    return TutorRelation.db.updateRow(
      session,
      relation.copyWith(
        canViewLocation: canViewLocation,
        canViewImages: canViewImages,
        canMessage: canMessage,
        canReceiveAlerts: canReceiveAlerts,
        updatedAt: DateTime.now().toUtc(),
      ),
    );
  }

  Future<List<TutorRelation>> listMyRelations(Session session) async {
    final user = await _authenticatedUser(session);
    return TutorRelation.db.find(
      session,
      where: (t) => t.tutorId.equals(user.id!) | t.userId.equals(user.id!),
      orderBy: (t) => t.createdAt.desc(),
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

String baseUrlSafeEncode(List<int> bytes) {
  return base64Url.encode(bytes).replaceAll('=', '');
}
