import 'package:serverpod/serverpod.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given an active tutor conversation', (
    sessionBuilder,
    endpoints,
  ) {
    final userAuthId = UuidValue.fromString(
      '99999999-9999-4999-8999-999999999999',
    );
    final tutorAuthId = UuidValue.fromString(
      'aaaaaaaa-aaaa-4aaa-8aaa-aaaaaaaaaaaa',
    );
    final outsiderAuthId = UuidValue.fromString(
      'bbbbbbbb-bbbb-4bbb-8bbb-bbbbbbbbbbbb',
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
          (@tutorAuthId, @createdAt, '[]'::json, false),
          (@outsiderAuthId, @createdAt, '[]'::json, false)
        ''',
        parameters: QueryParameters.named({
          'userAuthId': userAuthId.toString(),
          'tutorAuthId': tutorAuthId.toString(),
          'outsiderAuthId': outsiderAuthId.toString(),
          'createdAt': DateTime.now().toUtc(),
        }),
      );
      final userRows = await session.db.unsafeQuery(
        '''
        INSERT INTO "user" ("authUserId", "displayName", "role", "createdAt")
        VALUES (@authId, 'User', 'user', @createdAt) RETURNING "id"
        ''',
        parameters: QueryParameters.named({
          'authId': userAuthId.toString(),
          'createdAt': DateTime.now().toUtc(),
        }),
      );
      userId = userRows.first.toColumnMap()['id'] as int;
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
      await session.db.unsafeQuery(
        '''
        INSERT INTO "user" ("authUserId", "displayName", "role", "createdAt")
        VALUES (@authId, 'Outsider', 'user', @createdAt)
        ''',
        parameters: QueryParameters.named({
          'authId': outsiderAuthId.toString(),
          'createdAt': DateTime.now().toUtc(),
        }),
      );
      await session.db.unsafeQuery(
        '''
        INSERT INTO "tutor_relation"
          ("tutorId", "userId", "status", "canViewLocation",
           "canViewImages", "canMessage", "canReceiveAlerts", "createdAt")
        VALUES (@tutorId, @userId, 'active', false, false, true, false,
                @createdAt)
        ''',
        parameters: QueryParameters.named({
          'tutorId': tutorId,
          'userId': userId,
          'createdAt': DateTime.now().toUtc(),
        }),
      );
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

    test('active relation allows creating and using a conversation', () async {
      final conversation = await endpoints.messaging.getOrCreateConversation(
        userSession,
        tutorId: tutorId,
      );
      final sent = await endpoints.messaging.sendMessage(
        userSession,
        conversationId: conversation.id!,
        recipientType: 'user',
        content: 'Bonjour',
      );
      expect(sent.content, 'Bonjour');

      final messages = await endpoints.messaging.getMessages(
        tutorSession,
        conversationId: conversation.id!,
        limit: 100,
      );
      expect(messages, hasLength(1));
    });

    test('AI message is excluded from user-visible messages', () async {
      final conversation = await endpoints.messaging.getOrCreateConversation(
        userSession,
        tutorId: tutorId,
      );
      await endpoints.messaging.sendMessage(
        userSession,
        conversationId: conversation.id!,
        recipientType: 'ai',
        content: 'Demande interne à l’IA',
      );
      await endpoints.messaging.sendMessage(
        userSession,
        conversationId: conversation.id!,
        recipientType: 'user',
        content: 'Bonjour au tuteur',
      );

      final messages = await endpoints.messaging.getMessages(
        userSession,
        conversationId: conversation.id!,
        limit: 100,
      );
      expect(messages, hasLength(1));
      expect(messages.first.content, 'Bonjour au tuteur');
    });

    test('tutor cannot address a user-directed message to the AI', () async {
      final conversation = await endpoints.messaging.getOrCreateConversation(
        userSession,
        tutorId: tutorId,
      );
      await expectLater(
        endpoints.messaging.sendMessage(
          tutorSession,
          conversationId: conversation.id!,
          recipientType: 'ai',
          content: 'Message interdit',
        ),
        throwsA(
          isA<Exception>().having(
            (error) => error.toString(),
            'message',
            contains('Seule la personne suivie'),
          ),
        ),
      );
    });
  });
}
