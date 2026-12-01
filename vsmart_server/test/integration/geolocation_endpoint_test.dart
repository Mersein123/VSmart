import 'package:serverpod/serverpod.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given a tracked user', (sessionBuilder, endpoints) {
    final userAuthId = UuidValue.fromString(
      '55555555-5555-4555-8555-555555555555',
    );
    final tutorAuthId = UuidValue.fromString(
      '66666666-6666-4666-8666-666666666666',
    );
    late int userId;
    late int tutorId;
    late TestSessionBuilder userSession;
    late TestSessionBuilder tutorSession;

    setUp(() async {
      final session = sessionBuilder.build();
      await session.db.unsafeQuery(
        '''
        INSERT INTO "serverpod_auth_core_user"
          ("id", "createdAt", "scopeNames", "blocked")
        VALUES
          (@userAuthId, @createdAt, '[]'::json, false),
          (@tutorAuthId, @createdAt, '[]'::json, false)
        ''',
        parameters: QueryParameters.named({
          'userAuthId': userAuthId.toString(),
          'tutorAuthId': tutorAuthId.toString(),
          'createdAt': DateTime.now().toUtc(),
        }),
      );

      final userRows = await session.db.unsafeQuery(
        '''
        INSERT INTO "user"
          ("authUserId", "displayName", "role", "createdAt")
        VALUES (@authUserId, 'Tracked User', 'user', @createdAt)
        RETURNING "id"
        ''',
        parameters: QueryParameters.named({
          'authUserId': userAuthId.toString(),
          'createdAt': DateTime.now().toUtc(),
        }),
      );
      userId = userRows.first.toColumnMap()['id'] as int;

      final tutorRows = await session.db.unsafeQuery(
        '''
        INSERT INTO "user"
          ("authUserId", "displayName", "role", "createdAt")
        VALUES (@authUserId, 'Tutor', 'tutor', @createdAt)
        RETURNING "id"
        ''',
        parameters: QueryParameters.named({
          'authUserId': tutorAuthId.toString(),
          'createdAt': DateTime.now().toUtc(),
        }),
      );
      tutorId = tutorRows.first.toColumnMap()['id'] as int;

      userSession = sessionBuilder.copyWith(
        authentication: AuthenticationOverride.authenticationInfo(
          userAuthId.toString(),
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

    test('unauthenticated location recording is rejected', () async {
      await expectLater(
        endpoints.geolocation.recordLocation(
          sessionBuilder,
          latitude: 48.8566,
          longitude: 2.3522,
          recordedAt: DateTime.now().toUtc(),
          source: 'app',
        ),
        throwsA(
          isA<Exception>().having(
            (error) => error.toString(),
            'message',
            contains('Utilisateur non authentifié'),
          ),
        ),
      );
    });

    test('coordinates outside valid ranges are rejected', () async {
      await expectLater(
        endpoints.geolocation.recordLocation(
          userSession,
          latitude: 91,
          longitude: 2,
          recordedAt: DateTime.now().toUtc(),
          source: 'app',
        ),
        throwsA(
          isA<Exception>().having(
            (error) => error.toString(),
            'message',
            contains('Coordonnées GPS invalides'),
          ),
        ),
      );
    });

    test('location sync is deduplicated by syncId', () async {
      final first = await endpoints.geolocation.recordLocation(
        userSession,
        latitude: 48.8566,
        longitude: 2.3522,
        recordedAt: DateTime.now().toUtc(),
        accuracy: 12,
        source: 'app',
        syncId: 'sync-location-1',
      );
      final duplicate = await endpoints.geolocation.recordLocation(
        userSession,
        latitude: 48.8566,
        longitude: 2.3522,
        recordedAt: DateTime.now().toUtc(),
        accuracy: 12,
        source: 'app',
        syncId: 'sync-location-1',
      );

      expect(duplicate.id, first.id);
      final rows = await sessionBuilder.build().db.unsafeQuery(
        '''
        SELECT COUNT(*) AS count
        FROM "location_point"
        WHERE "syncId" = @syncId
        ''',
        parameters: QueryParameters.named({'syncId': 'sync-location-1'}),
      );
      expect(rows.first.toColumnMap()['count'], 1);
    });

    test('tutor needs an active relation and location permission', () async {
      await endpoints.geolocation.recordLocation(
        userSession,
        latitude: 48.8566,
        longitude: 2.3522,
        recordedAt: DateTime.now().toUtc(),
        source: 'app',
      );

      await expectLater(
        endpoints.geolocation.getTutorLocations(
          tutorSession,
          userId: userId,
          limit: 100,
        ),
        throwsA(
          isA<Exception>().having(
            (error) => error.toString(),
            'message',
            contains('Accès à la géolocalisation interdit'),
          ),
        ),
      );

      await sessionBuilder.build().db.unsafeQuery(
        '''
        INSERT INTO "tutor_relation"
          ("tutorId", "userId", "status", "canViewLocation",
           "canViewImages", "canMessage", "canReceiveAlerts", "createdAt")
        VALUES (@tutorId, @userId, 'active', true, false, false, false,
                @createdAt)
        ''',
        parameters: QueryParameters.named({
          'tutorId': tutorId,
          'userId': userId,
          'createdAt': DateTime.now().toUtc(),
        }),
      );

      final locations = await endpoints.geolocation.getTutorLocations(
        tutorSession,
        userId: userId,
        limit: 100,
      );
      expect(locations, hasLength(1));
      expect(locations.first.latitude, 48.8566);
    });

    test('owner can delete the complete location history', () async {
      await endpoints.geolocation.recordLocation(
        userSession,
        latitude: 48.8566,
        longitude: 2.3522,
        recordedAt: DateTime.now().toUtc(),
        source: 'app',
      );

      await endpoints.geolocation.deleteMyHistory(userSession);
      final locations = await endpoints.geolocation.getMyLocations(
        userSession,
        limit: 100,
      );
      expect(locations, isEmpty);
    });
  });
}
