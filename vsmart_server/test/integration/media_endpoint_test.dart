import 'package:serverpod/serverpod.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given media metadata', (sessionBuilder, endpoints) {
    final ownerAuthId = UuidValue.fromString(
      'cccccccc-cccc-4ccc-8ccc-cccccccccccc',
    );
    final tutorAuthId = UuidValue.fromString(
      'dddddddd-dddd-4ddd-8ddd-dddddddddddd',
    );
    late int ownerId;
    late int tutorId;
    late TestSessionBuilder ownerSession;
    late TestSessionBuilder tutorSession;

    setUp(() async {
      final session = sessionBuilder.build();
      await session.db.unsafeQuery(
        '''
        INSERT INTO "serverpod_auth_core_user"
          ("id", "createdAt", "scopeNames", "blocked")
        VALUES
          (@ownerAuthId, @createdAt, '[]'::json, false),
          (@tutorAuthId, @createdAt, '[]'::json, false)
        ''',
        parameters: QueryParameters.named({
          'ownerAuthId': ownerAuthId.toString(),
          'tutorAuthId': tutorAuthId.toString(),
          'createdAt': DateTime.now().toUtc(),
        }),
      );
      final ownerRows = await session.db.unsafeQuery(
        '''
        INSERT INTO "user" ("authUserId", "displayName", "role", "createdAt")
        VALUES (@authId, 'Owner', 'user', @createdAt) RETURNING "id"
        ''',
        parameters: QueryParameters.named({
          'authId': ownerAuthId.toString(),
          'createdAt': DateTime.now().toUtc(),
        }),
      );
      ownerId = ownerRows.first.toColumnMap()['id'] as int;
      final tutorRows = await session.db.unsafeQuery(
        '''
        INSERT INTO "user" ("authUserId", "displayName", "role", "createdAt")
        VALUES (@authId, 'Tutor', 'tutor', @createdAt) RETURNING "id"
        ''',
        parameters: QueryParameters.named({
          'authId': tutorAuthId.toString(),
          'createdAt': DateTime.now().toUtc(),
        }),
      );
      tutorId = tutorRows.first.toColumnMap()['id'] as int;
      ownerSession = sessionBuilder.copyWith(
        authentication: AuthenticationOverride.authenticationInfo(
          ownerAuthId.toString(),
          {},
        ),
      );
      tutorSession = sessionBuilder.copyWith(
        authentication: AuthenticationOverride.authenticationInfo(
          tutorAuthId.toString(),
          {},
        ),
      );
    });

    test('invalid MIME and excessive size are rejected', () async {
      await expectLater(
        endpoints.media.registerMetadata(
          ownerSession,
          kind: 'image',
          mimeType: 'text/html',
          objectKey: 'private/forbidden.html',
          sizeBytes: 100,
        ),
        throwsA(
          isA<Exception>().having(
            (error) => error.toString(),
            'message',
            contains('Type MIME image invalide'),
          ),
        ),
      );
      await expectLater(
        endpoints.media.registerMetadata(
          ownerSession,
          kind: 'image',
          mimeType: 'image/jpeg',
          objectKey: 'private/huge.jpg',
          sizeBytes: 11 * 1024 * 1024,
        ),
        throwsA(
          isA<Exception>().having(
            (error) => error.toString(),
            'message',
            contains('Taille de l’image invalide'),
          ),
        ),
      );
    });

    test('owner can register and delete metadata', () async {
      final media = await endpoints.media.registerMetadata(
        ownerSession,
        kind: 'image',
        mimeType: 'image/jpeg',
        objectKey: 'private/photo-1.jpg',
        sizeBytes: 2048,
      );
      expect(media.ownerId, ownerId);

      await endpoints.media.deleteMedia(
        ownerSession,
        mediaId: media.id!,
      );
      final remaining = await endpoints.media.getMyMedia(ownerSession);
      expect(remaining, isEmpty);
    });

    test('tutor needs canViewImages permission', () async {
      await endpoints.media.registerMetadata(
        ownerSession,
        kind: 'image',
        mimeType: 'image/png',
        objectKey: 'private/photo-2.png',
        sizeBytes: 4096,
      );
      await expectLater(
        endpoints.media.getTutorMedia(
          tutorSession,
          ownerId: ownerId,
        ),
        throwsA(
          isA<Exception>().having(
            (error) => error.toString(),
            'message',
            contains('Accès aux médias interdit'),
          ),
        ),
      );

      await sessionBuilder.build().db.unsafeQuery(
        '''
        INSERT INTO "tutor_relation"
          ("tutorId", "userId", "status", "canViewLocation",
           "canViewImages", "canMessage", "canReceiveAlerts", "createdAt")
        VALUES (@tutorId, @ownerId, 'active', false, true, false, false,
                @createdAt)
        ''',
        parameters: QueryParameters.named({
          'tutorId': tutorId,
          'ownerId': ownerId,
          'createdAt': DateTime.now().toUtc(),
        }),
      );
      final media = await endpoints.media.getTutorMedia(
        tutorSession,
        ownerId: ownerId,
      );
      expect(media, hasLength(1));
    });
  });
}
