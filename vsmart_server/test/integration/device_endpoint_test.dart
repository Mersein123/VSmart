import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:serverpod/serverpod.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given a registered device', (sessionBuilder, endpoints) {
    late UuidValue authUserId;
    late int deviceId;
    late String pairingSecret;

    setUp(() async {
      final session = sessionBuilder.build();
      authUserId = UuidValue.fromString(
        '11111111-1111-4111-8111-111111111111',
      );
      await session.db.unsafeQuery(
        '''
        INSERT INTO "serverpod_auth_core_user"
          ("id", "createdAt", "scopeNames", "blocked")
        VALUES
          (@id, @createdAt, '[]'::json, false)
        ''',
        parameters: QueryParameters.named({
          'id': authUserId.toString(),
          'createdAt': DateTime.now().toUtc(),
        }),
      );

      final userRows = await session.db.unsafeQuery(
        '''
        INSERT INTO "user"
          ("authUserId", "displayName", "role", "createdAt")
        VALUES
          (@authUserId, 'Test User', 'user', @createdAt)
        RETURNING "id"
        ''',
        parameters: QueryParameters.named({
          'authUserId': authUserId.toString(),
          'createdAt': DateTime.now().toUtc(),
        }),
      );
      final userId = userRows.first.toColumnMap()['id'] as int;

      pairingSecret = 'test-pairing-secret';
      final pairingSecretHash = sha256
          .convert(utf8.encode(pairingSecret))
          .toString();
      final deviceRows = await session.db.unsafeQuery(
        '''
        INSERT INTO "device"
          ("hardwareId", "displayName", "ownerId", "pairingSecretHash",
           "status", "createdAt")
        VALUES
          (@hardwareId, 'Test Device', @ownerId, @pairingSecretHash,
           'pairing', @createdAt)
        RETURNING "id"
        ''',
        parameters: QueryParameters.named({
          'hardwareId': 'test-hardware-id',
          'ownerId': userId,
          'pairingSecretHash': pairingSecretHash,
          'createdAt': DateTime.now().toUtc(),
        }),
      );
      deviceId = deviceRows.first.toColumnMap()['id'] as int;
    });

    test(
      'anonymous heartbeat succeeds with the correct pairing secret',
      () async {
        await endpoints.device.heartbeat(
          sessionBuilder,
          deviceId: deviceId,
          pairingSecret: pairingSecret,
          batteryLevel: 75,
          firmwareVersion: '1.2.3',
        );

        final updatedRows = await sessionBuilder.build().db.unsafeQuery(
          '''
          SELECT "status", "batteryLevel", "firmwareVersion"
          FROM "device"
          WHERE "id" = @deviceId
          ''',
          parameters: QueryParameters.named({'deviceId': deviceId}),
        );
        final updated = updatedRows.first.toColumnMap();
        expect(updated['status'], 'online');
        expect(updated['batteryLevel'], 75);
        expect(updated['firmwareVersion'], '1.2.3');
      },
    );

    test('anonymous heartbeat rejects an incorrect pairing secret', () async {
      await expectLater(
        endpoints.device.heartbeat(
          sessionBuilder,
          deviceId: deviceId,
          pairingSecret: 'incorrect-secret',
        ),
        throwsA(
          isA<Exception>().having(
            (error) => error.toString(),
            'message',
            contains('Secret d’appairage invalide'),
          ),
        ),
      );
    });

    test('authenticated owner can send a heartbeat', () async {
      final ownerSession = sessionBuilder.copyWith(
        authentication: AuthenticationOverride.authenticationInfo(
          authUserId.toString(),
          {},
        ),
      );

      await endpoints.device.heartbeat(
        ownerSession,
        deviceId: deviceId,
        pairingSecret: '',
        batteryLevel: 80,
      );

      final updatedRows = await sessionBuilder.build().db.unsafeQuery(
        '''
        SELECT "status", "batteryLevel"
        FROM "device"
        WHERE "id" = @deviceId
        ''',
        parameters: QueryParameters.named({'deviceId': deviceId}),
      );
      final updated = updatedRows.first.toColumnMap();
      expect(updated['status'], 'online');
      expect(updated['batteryLevel'], 80);
    });

    test('heartbeat rejects an invalid battery level', () async {
      await expectLater(
        endpoints.device.heartbeat(
          sessionBuilder,
          deviceId: deviceId,
          pairingSecret: pairingSecret,
          batteryLevel: 101,
        ),
        throwsA(
          isA<Exception>().having(
            (error) => error.toString(),
            'message',
            contains('Niveau de batterie invalide'),
          ),
        ),
      );
    });
  });
}
