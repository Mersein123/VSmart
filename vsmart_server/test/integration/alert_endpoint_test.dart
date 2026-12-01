import 'package:serverpod/serverpod.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given an alert owner', (sessionBuilder, endpoints) {
    final ownerAuthId = UuidValue.fromString(
      '77777777-7777-4777-8777-777777777777',
    );
    final tutorAuthId = UuidValue.fromString(
      '88888888-8888-4888-8888-888888888888',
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
        INSERT INTO "user"
          ("authUserId", "displayName", "role", "createdAt")
        VALUES (@authUserId, 'Owner', 'user', @createdAt)
        RETURNING "id"
        ''',
        parameters: QueryParameters.named({
          'authUserId': ownerAuthId.toString(),
          'createdAt': DateTime.now().toUtc(),
        }),
      );
      ownerId = ownerRows.first.toColumnMap()['id'] as int;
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

    test('identical alert is suppressed for 60 seconds', () async {
      final first = await endpoints.alert.createAlert(
        ownerSession,
        userId: ownerId,
        type: 'fall',
        severity: 'high',
        message: 'Fall detected',
      );
      final duplicate = await endpoints.alert.createAlert(
        ownerSession,
        userId: ownerId,
        type: 'fall',
        severity: 'high',
        message: 'Fall detected',
      );
      expect(first, isNotNull);
      expect(duplicate, isNull);
    });

    test('invalid alert type and severity are rejected', () async {
      await expectLater(
        endpoints.alert.createAlert(
          ownerSession,
          userId: ownerId,
          type: 'unknown',
          severity: 'high',
        ),
        throwsA(
          isA<Exception>().having(
            (error) => error.toString(),
            'message',
            contains('Type d’alerte invalide'),
          ),
        ),
      );
    });

    test('tutor needs canReceiveAlerts permission', () async {
      await endpoints.alert.createAlert(
        ownerSession,
        userId: ownerId,
        type: 'fall',
        severity: 'high',
      );

      await expectLater(
        endpoints.alert.getTutorAlerts(
          tutorSession,
          userId: ownerId,
          limit: 100,
        ),
        throwsA(
          isA<Exception>().having(
            (error) => error.toString(),
            'message',
            contains('Accès aux alertes interdit'),
          ),
        ),
      );

      await sessionBuilder.build().db.unsafeQuery(
        '''
        INSERT INTO "tutor_relation"
          ("tutorId", "userId", "status", "canViewLocation",
           "canViewImages", "canMessage", "canReceiveAlerts", "createdAt")
        VALUES (@tutorId, @ownerId, 'active', false, false, false, true,
                @createdAt)
        ''',
        parameters: QueryParameters.named({
          'tutorId': tutorId,
          'ownerId': ownerId,
          'createdAt': DateTime.now().toUtc(),
        }),
      );
      final alerts = await endpoints.alert.getTutorAlerts(
        tutorSession,
        userId: ownerId,
        limit: 100,
      );
      expect(alerts, hasLength(1));
    });

    test('only owner or admin can resolve an alert', () async {
      final alert = await endpoints.alert.createAlert(
        ownerSession,
        userId: ownerId,
        type: 'battery',
        severity: 'medium',
      );

      await expectLater(
        endpoints.alert.resolveAlert(
          tutorSession,
          alertId: alert!.id!,
        ),
        throwsA(
          isA<Exception>().having(
            (error) => error.toString(),
            'message',
            contains('Résolution d’alerte interdite'),
          ),
        ),
      );
      final resolved = await endpoints.alert.resolveAlert(
        ownerSession,
        alertId: alert.id!,
      );
      expect(resolved.status, 'resolved');
      expect(resolved.resolvedAt, isNotNull);
    });
  });
}
