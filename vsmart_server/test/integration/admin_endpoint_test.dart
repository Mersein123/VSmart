import 'package:serverpod/serverpod.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given admin and regular users', (
    sessionBuilder,
    endpoints,
  ) {
    final adminAuthId = UuidValue.fromString(
      'eeeeeeee-eeee-4eee-8eee-eeeeeeeeeeee',
    );
    final userAuthId = UuidValue.fromString(
      'ffffffff-ffff-4fff-8fff-ffffffffffff',
    );
    late TestSessionBuilder adminSession;
    late TestSessionBuilder userSession;

    setUp(() async {
      final session = sessionBuilder.build();
      await session.db.unsafeQuery(
        '''
        INSERT INTO "serverpod_auth_core_user"
          ("id", "createdAt", "scopeNames", "blocked")
        VALUES
          (@adminAuthId, @createdAt, '[]'::json, false),
          (@userAuthId, @createdAt, '[]'::json, false)
        ''',
        parameters: QueryParameters.named({
          'adminAuthId': adminAuthId.toString(),
          'userAuthId': userAuthId.toString(),
          'createdAt': DateTime.now().toUtc(),
        }),
      );
      await session.db.unsafeQuery(
        '''
        INSERT INTO "user" ("authUserId", "displayName", "role", "createdAt")
        VALUES
          (@adminAuthId, 'Admin', 'admin', @createdAt),
          (@userAuthId, 'User', 'user', @createdAt)
        ''',
        parameters: QueryParameters.named({
          'adminAuthId': adminAuthId.toString(),
          'userAuthId': userAuthId.toString(),
          'createdAt': DateTime.now().toUtc(),
        }),
      );
      adminSession = sessionBuilder.copyWith(
        authentication: AuthenticationOverride.authenticationInfo(
          adminAuthId.toString(),
          {},
        ),
      );
      userSession = sessionBuilder.copyWith(
        authentication: AuthenticationOverride.authenticationInfo(
          userAuthId.toString(),
          {},
        ),
      );
    });

    test('regular user cannot access statistics', () async {
      await expectLater(
        endpoints.admin.getStats(userSession),
        throwsA(
          isA<Exception>().having(
            (error) => error.toString(),
            'message',
            contains('Accès administrateur requis'),
          ),
        ),
      );
    });

    test('admin can access stats and sensitive action logs', () async {
      final stats = await endpoints.admin.getStats(adminSession);
      expect(stats['users'], 2);

      await endpoints.admin.recordSensitiveAction(
        adminSession,
        action: 'revoke_device',
        targetType: 'device',
        targetId: '42',
      );
      final logs = await endpoints.admin.getActivityLogs(
        adminSession,
        limit: 100,
      );
      expect(logs.any((log) => log.action == 'revoke_device'), isTrue);
      expect(logs.any((log) => log.action == 'view_stats'), isTrue);
    });
  });
}
