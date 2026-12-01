import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';

import '../generated/protocol.dart';

class MediaEndpoint extends Endpoint {
  static const allowedImageTypes = {
    'image/jpeg',
    'image/png',
    'image/webp',
  };
  static const allowedAudioTypes = {
    'audio/mpeg',
    'audio/ogg',
    'audio/mp4',
  };
  static const maxImageBytes = 10 * 1024 * 1024;
  static const maxAudioBytes = 25 * 1024 * 1024;

  Future<MediaAsset> registerMetadata(
    Session session, {
    required String kind,
    required String mimeType,
    required String objectKey,
    required int sizeBytes,
  }) async {
    final owner = await _authenticatedUser(session);
    if (objectKey.isEmpty || objectKey.length > 512) {
      throw Exception('Clé de stockage invalide');
    }
    if (kind == 'image') {
      if (!allowedImageTypes.contains(mimeType)) {
        throw Exception('Type MIME image invalide');
      }
      if (sizeBytes < 1 || sizeBytes > maxImageBytes) {
        throw Exception('Taille de l’image invalide');
      }
    } else if (kind == 'audio') {
      if (!allowedAudioTypes.contains(mimeType)) {
        throw Exception('Type MIME audio invalide');
      }
      if (sizeBytes < 1 || sizeBytes > maxAudioBytes) {
        throw Exception('Taille du fichier audio invalide');
      }
    } else {
      throw Exception('Type de média invalide');
    }

    return MediaAsset.db.insertRow(
      session,
      MediaAsset(
        ownerId: owner.id!,
        kind: kind,
        mimeType: mimeType,
        objectKey: objectKey,
        sizeBytes: sizeBytes,
        createdAt: DateTime.now().toUtc(),
      ),
    );
  }

  Future<List<MediaAsset>> getMyMedia(Session session) async {
    final owner = await _authenticatedUser(session);
    return MediaAsset.db.find(
      session,
      where: (t) => t.ownerId.equals(owner.id!),
      orderBy: (t) => t.createdAt.desc(),
    );
  }

  Future<List<MediaAsset>> getTutorMedia(
    Session session, {
    required int ownerId,
  }) async {
    final tutor = await _authenticatedUser(session);
    final relation = await TutorRelation.db.findFirstRow(
      session,
      where: (t) =>
          t.tutorId.equals(tutor.id!) &
          t.userId.equals(ownerId) &
          t.status.equals('active'),
    );
    if (relation == null || !relation.canViewImages) {
      throw Exception('Accès aux médias interdit');
    }
    return MediaAsset.db.find(
      session,
      where: (t) => t.ownerId.equals(ownerId),
      orderBy: (t) => t.createdAt.desc(),
    );
  }

  Future<void> deleteMedia(
    Session session, {
    required int mediaId,
  }) async {
    final owner = await _authenticatedUser(session);
    final media = await MediaAsset.db.findById(session, mediaId);
    if (media == null) {
      throw Exception('Média introuvable');
    }
    if (media.ownerId != owner.id) {
      throw Exception('Suppression de média interdite');
    }
    await MediaAsset.db.deleteRow(session, media);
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
