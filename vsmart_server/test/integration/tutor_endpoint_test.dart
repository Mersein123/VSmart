import 'package:serverpod/serverpod.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given tutor and invitee profiles', (
    sessionBuilder,
    endpoints,
  ) {
    final tutorAuthId = UuidValue.fromString(
      '22222222-2222-4222-8222-222222222222',
    );
    final inviteeAuthId = UuidValue.fromString(
      '33333333-3333-4333-8333-333333333333',
    );
    late int tutorId;
    late int inviteeId;
    late TestSessionBuilder tutorSession;
    late TestSessionBuilder inviteeSession;

    setUp(() async {
      final session = sessionBuilder.build();
      await session.db.unsafeQuery(
        '''
        INSERT INTO "serverpod_auth_core_user"
          ("id", "createdAt", "scopeNames", "blocked")
        VALUES
          (@tutorAuthId, @createdAt, '[]'::json, false),
          (@inviteeAuthId, @createdAt, '[]'::json, false)
        ''',
        parameters: QueryParameters.named({
          'tutorAuthId': tutorAuthId.toString(),
          'inviteeAuthId': inviteeAuthId.toString(),
          'createdAt': DateTime.now().toUtc(),
        }),
      );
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

      final inviteeRows = await session.db.unsafeQuery(
        '''
        INSERT INTO "user"
          ("authUserId", "displayName", "role", "createdAt")
        VALUES (@authUserId, 'Invitee', 'user', @createdAt)
        RETURNING "id"
        ''',
        parameters: QueryParameters.named({
          'authUserId': inviteeAuthId.toString(),
          'createdAt': DateTime.now().toUtc(),
        }),
      );
      inviteeId = inviteeRows.first.toColumnMap()['id'] as int;

      tutorSession = sessionBuilder.copyWith(
        authentication: AuthenticationOverride.authenticationInfo(
          tutorAuthId.toString(),
          {},
        ),
      );
      inviteeSession = sessionBuilder.copyWith(
        authentication: AuthenticationOverride.authenticationInfo(
          inviteeAuthId.toString(),
          {},
        ),
      );
    });

    test('unauthenticated invitation creation is rejected', () async {
      await expectLater(
        endpoints.tutor.createInvitation(
          sessionBuilder,
          inviteeId: inviteeId,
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

    test(
      'invitation acceptance activates a relation with denied permissions',
      () async {
        final created = await endpoints.tutor.createInvitation(
          tutorSession,
          inviteeId: inviteeId,
        );

        final relation = await endpoints.tutor.acceptInvitation(
          inviteeSession,
          invitationId: created.invitation.id!,
          invitationToken: created.invitationToken,
        );

        expect(relation.status, 'active');
        expect(relation.tutorId, tutorId);
        expect(relation.userId, inviteeId);
        expect(relation.canViewLocation, isFalse);
        expect(relation.canViewImages, isFalse);
        expect(relation.canMessage, isFalse);
        expect(relation.canReceiveAlerts, isFalse);
      },
    );

    test('wrong invitee cannot accept an invitation', () async {
      final created = await endpoints.tutor.createInvitation(
        tutorSession,
        inviteeId: inviteeId,
      );

      final outsiderAuthId = UuidValue.fromString(
        '44444444-4444-4444-8444-444444444444',
      );
      await sessionBuilder.build().db.unsafeQuery(
        '''
        INSERT INTO "serverpod_auth_core_user"
          ("id", "createdAt", "scopeNames", "blocked")
        VALUES (@authId, @createdAt, '[]'::json, false)
        ''',
        parameters: QueryParameters.named({
          'authId': outsiderAuthId.toString(),
          'createdAt': DateTime.now().toUtc(),
        }),
      );
      final outsiderRows = await sessionBuilder.build().db.unsafeQuery(
        '''
        INSERT INTO "user"
          ("authUserId", "displayName", "role", "createdAt")
        VALUES (@authId, 'Outsider', 'user', @createdAt)
        RETURNING "id"
        ''',
        parameters: QueryParameters.named({
          'authId': outsiderAuthId.toString(),
          'createdAt': DateTime.now().toUtc(),
        }),
      );
      expect(outsiderRows.first.toColumnMap()['id'], isNotNull);

      final outsiderSession = sessionBuilder.copyWith(
        authentication: AuthenticationOverride.authenticationInfo(
          outsiderAuthId.toString(),
          {},
        ),
      );
      await expectLater(
        endpoints.tutor.acceptInvitation(
          outsiderSession,
          invitationId: created.invitation.id!,
          invitationToken: created.invitationToken,
        ),
        throwsA(
          isA<Exception>().having(
            (error) => error.toString(),
            'message',
            contains('Invitation destinée à un autre utilisateur'),
          ),
        ),
      );
    });

    test('only the followed user can update permissions', () async {
      final created = await endpoints.tutor.createInvitation(
        tutorSession,
        inviteeId: inviteeId,
      );
      final relation = await endpoints.tutor.acceptInvitation(
        inviteeSession,
        invitationId: created.invitation.id!,
        invitationToken: created.invitationToken,
      );

      await expectLater(
        endpoints.tutor.updatePermissions(
          tutorSession,
          relationId: relation.id!,
          canViewLocation: true,
          canViewImages: true,
          canMessage: true,
          canReceiveAlerts: true,
        ),
        throwsA(
          isA<Exception>().having(
            (error) => error.toString(),
            'message',
            contains('Seule la personne suivie'),
          ),
        ),
      );

      final updated = await endpoints.tutor.updatePermissions(
        inviteeSession,
        relationId: relation.id!,
        canViewLocation: true,
        canViewImages: false,
        canMessage: true,
        canReceiveAlerts: true,
      );
      expect(updated.canViewLocation, isTrue);
      expect(updated.canViewImages, isFalse);
      expect(updated.canMessage, isTrue);
      expect(updated.canReceiveAlerts, isTrue);
    });

    test('revocation immediately disables every permission', () async {
      final created = await endpoints.tutor.createInvitation(
        tutorSession,
        inviteeId: inviteeId,
      );
      final relation = await endpoints.tutor.acceptInvitation(
        inviteeSession,
        invitationId: created.invitation.id!,
        invitationToken: created.invitationToken,
      );
      await endpoints.tutor.updatePermissions(
        inviteeSession,
        relationId: relation.id!,
        canViewLocation: true,
        canViewImages: true,
        canMessage: true,
        canReceiveAlerts: true,
      );

      await endpoints.tutor.revokeRelation(
        inviteeSession,
        relationId: relation.id!,
      );

      final rows = await sessionBuilder.build().db.unsafeQuery(
        '''
        SELECT "status", "canViewLocation", "canViewImages",
               "canMessage", "canReceiveAlerts"
        FROM "tutor_relation"
        WHERE "id" = @relationId
        ''',
        parameters: QueryParameters.named({'relationId': relation.id}),
      );
      final revoked = rows.first.toColumnMap();
      expect(revoked['status'], 'revoked');
      expect(revoked['canViewLocation'], isFalse);
      expect(revoked['canViewImages'], isFalse);
      expect(revoked['canMessage'], isFalse);
      expect(revoked['canReceiveAlerts'], isFalse);

      await expectLater(
        endpoints.tutor.updatePermissions(
          inviteeSession,
          relationId: relation.id!,
          canViewLocation: true,
          canViewImages: false,
          canMessage: false,
          canReceiveAlerts: false,
        ),
        throwsA(
          isA<Exception>().having(
            (error) => error.toString(),
            'message',
            contains('Relation inactive'),
          ),
        ),
      );
    });
  });
}
