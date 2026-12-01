/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod/serverpod.dart' as _is;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _iacs;
import 'package:serverpod_auth_idp_server/serverpod_auth_idp_server.dart'
    as _iais;
import 'package:vsmart_server/src/generated/protocol.dart' as _i07inxcp;
import '../admin/admin_endpoint.dart' as _ido5l6pj;
import '../alerts/alert_endpoint.dart' as _itgxyvy1;
import '../auth/email_idp_endpoint.dart' as _iuc1hd5t;
import '../auth/jwt_refresh_endpoint.dart' as _inwq3ztq;
import '../auth/user_endpoint.dart' as _ilyd3rgd;
import '../devices/device_endpoint.dart' as _ikyh8f41;
import '../geolocation/geolocation_endpoint.dart' as _i8nvqik9;
import '../greetings/greeting_endpoint.dart' as _il624ik7;
import '../media/media_endpoint.dart' as _i9ppd1x8;
import '../messaging/messaging_endpoint.dart' as _i3ktmf8s;
import '../tutors/tutor_endpoint.dart' as _ijidgmfb;

class Endpoints extends _is.EndpointDispatch {
  @override
  void initializeEndpoints(_is.Server server) {
    initializeOwnEndpoints(server);
    modules['serverpod_auth_idp'] = _iais.Endpoints()
      ..initializeOwnEndpoints(server);
    modules['serverpod_auth_core'] = _iacs.Endpoints()
      ..initializeOwnEndpoints(server);
  }

  @override
  void initializeOwnEndpoints(_is.Server server) {
    var endpoints = <String, _is.Endpoint>{
      'admin': _ido5l6pj.AdminEndpoint()
        ..initialize(
          server,
          'admin',
          null,
        ),
      'alert': _itgxyvy1.AlertEndpoint()
        ..initialize(
          server,
          'alert',
          null,
        ),
      'emailIdp': _iuc1hd5t.EmailIdpEndpoint()
        ..initialize(
          server,
          'emailIdp',
          null,
        ),
      'jwtRefresh': _inwq3ztq.JwtRefreshEndpoint()
        ..initialize(
          server,
          'jwtRefresh',
          null,
        ),
      'user': _ilyd3rgd.UserEndpoint()
        ..initialize(
          server,
          'user',
          null,
        ),
      'device': _ikyh8f41.DeviceEndpoint()
        ..initialize(
          server,
          'device',
          null,
        ),
      'geolocation': _i8nvqik9.GeolocationEndpoint()
        ..initialize(
          server,
          'geolocation',
          null,
        ),
      'greeting': _il624ik7.GreetingEndpoint()
        ..initialize(
          server,
          'greeting',
          null,
        ),
      'media': _i9ppd1x8.MediaEndpoint()
        ..initialize(
          server,
          'media',
          null,
        ),
      'messaging': _i3ktmf8s.MessagingEndpoint()
        ..initialize(
          server,
          'messaging',
          null,
        ),
      'tutor': _ijidgmfb.TutorEndpoint()
        ..initialize(
          server,
          'tutor',
          null,
        ),
    };
    connectors['admin'] = _is.EndpointConnector(
      name: 'admin',
      endpoint: endpoints['admin']!,
      methodConnectors: {
        'getStats': _is.MethodConnector(
          name: 'getStats',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['admin'] as _ido5l6pj.AdminEndpoint)
                  .getStats(session),
        ),
        'getActivityLogs': _is.MethodConnector(
          name: 'getActivityLogs',
          params: {
            'limit': _is.ParameterDescription(
              name: 'limit',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['admin'] as _ido5l6pj.AdminEndpoint)
                  .getActivityLogs(
                    session,
                    limit: params['limit'],
                  ),
        ),
        'recordSensitiveAction': _is.MethodConnector(
          name: 'recordSensitiveAction',
          params: {
            'action': _is.ParameterDescription(
              name: 'action',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'targetType': _is.ParameterDescription(
              name: 'targetType',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'targetId': _is.ParameterDescription(
              name: 'targetId',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['admin'] as _ido5l6pj.AdminEndpoint)
                  .recordSensitiveAction(
                    session,
                    action: params['action'],
                    targetType: params['targetType'],
                    targetId: params['targetId'],
                  ),
        ),
      },
    );
    connectors['alert'] = _is.EndpointConnector(
      name: 'alert',
      endpoint: endpoints['alert']!,
      methodConnectors: {
        'createAlert': _is.MethodConnector(
          name: 'createAlert',
          params: {
            'userId': _is.ParameterDescription(
              name: 'userId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'deviceId': _is.ParameterDescription(
              name: 'deviceId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'type': _is.ParameterDescription(
              name: 'type',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'severity': _is.ParameterDescription(
              name: 'severity',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'message': _is.ParameterDescription(
              name: 'message',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['alert'] as _itgxyvy1.AlertEndpoint).createAlert(
                    session,
                    userId: params['userId'],
                    deviceId: params['deviceId'],
                    type: params['type'],
                    severity: params['severity'],
                    message: params['message'],
                  ),
        ),
        'getMyAlerts': _is.MethodConnector(
          name: 'getMyAlerts',
          params: {
            'limit': _is.ParameterDescription(
              name: 'limit',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['alert'] as _itgxyvy1.AlertEndpoint).getMyAlerts(
                    session,
                    limit: params['limit'],
                  ),
        ),
        'getTutorAlerts': _is.MethodConnector(
          name: 'getTutorAlerts',
          params: {
            'userId': _is.ParameterDescription(
              name: 'userId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'limit': _is.ParameterDescription(
              name: 'limit',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['alert'] as _itgxyvy1.AlertEndpoint)
                  .getTutorAlerts(
                    session,
                    userId: params['userId'],
                    limit: params['limit'],
                  ),
        ),
        'resolveAlert': _is.MethodConnector(
          name: 'resolveAlert',
          params: {
            'alertId': _is.ParameterDescription(
              name: 'alertId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['alert'] as _itgxyvy1.AlertEndpoint).resolveAlert(
                    session,
                    alertId: params['alertId'],
                  ),
        ),
      },
    );
    connectors['emailIdp'] = _is.EndpointConnector(
      name: 'emailIdp',
      endpoint: endpoints['emailIdp']!,
      methodConnectors: {
        'startOtpLogin': _is.MethodConnector(
          name: 'startOtpLogin',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .startOtpLogin(
                    session,
                    email: params['email'],
                  ),
        ),
        'verifyOtpLoginCode': _is.MethodConnector(
          name: 'verifyOtpLoginCode',
          params: {
            'otpLoginRequestId': _is.ParameterDescription(
              name: 'otpLoginRequestId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'verificationCode': _is.ParameterDescription(
              name: 'verificationCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .verifyOtpLoginCode(
                    session,
                    otpLoginRequestId: params['otpLoginRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishOtpLogin': _is.MethodConnector(
          name: 'finishOtpLogin',
          params: {
            'otpLoginToken': _is.ParameterDescription(
              name: 'otpLoginToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishOtpLogin(
                    session,
                    otpLoginToken: params['otpLoginToken'],
                  ),
        ),
        'finishOtpRegistration': _is.MethodConnector(
          name: 'finishOtpRegistration',
          params: {
            'otpLoginToken': _is.ParameterDescription(
              name: 'otpLoginToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishOtpRegistration(
                    session,
                    otpLoginToken: params['otpLoginToken'],
                    password: params['password'],
                  ),
        ),
        'login': _is.MethodConnector(
          name: 'login',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint).login(
                    session,
                    email: params['email'],
                    password: params['password'],
                  ),
        ),
        'startRegistration': _is.MethodConnector(
          name: 'startRegistration',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .startRegistration(
                    session,
                    email: params['email'],
                  ),
        ),
        'verifyRegistrationCode': _is.MethodConnector(
          name: 'verifyRegistrationCode',
          params: {
            'accountRequestId': _is.ParameterDescription(
              name: 'accountRequestId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'verificationCode': _is.ParameterDescription(
              name: 'verificationCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .verifyRegistrationCode(
                    session,
                    accountRequestId: params['accountRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishRegistration': _is.MethodConnector(
          name: 'finishRegistration',
          params: {
            'registrationToken': _is.ParameterDescription(
              name: 'registrationToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishRegistration(
                    session,
                    registrationToken: params['registrationToken'],
                    password: params['password'],
                  ),
        ),
        'startPasswordReset': _is.MethodConnector(
          name: 'startPasswordReset',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .startPasswordReset(
                    session,
                    email: params['email'],
                  ),
        ),
        'verifyPasswordResetCode': _is.MethodConnector(
          name: 'verifyPasswordResetCode',
          params: {
            'passwordResetRequestId': _is.ParameterDescription(
              name: 'passwordResetRequestId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'verificationCode': _is.ParameterDescription(
              name: 'verificationCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .verifyPasswordResetCode(
                    session,
                    passwordResetRequestId: params['passwordResetRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishPasswordReset': _is.MethodConnector(
          name: 'finishPasswordReset',
          params: {
            'finishPasswordResetToken': _is.ParameterDescription(
              name: 'finishPasswordResetToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'newPassword': _is.ParameterDescription(
              name: 'newPassword',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishPasswordReset(
                    session,
                    finishPasswordResetToken:
                        params['finishPasswordResetToken'],
                    newPassword: params['newPassword'],
                  ),
        ),
        'hasAccount': _is.MethodConnector(
          name: 'hasAccount',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .hasAccount(session),
        ),
      },
    );
    connectors['jwtRefresh'] = _is.EndpointConnector(
      name: 'jwtRefresh',
      endpoint: endpoints['jwtRefresh']!,
      methodConnectors: {
        'refreshAccessToken': _is.MethodConnector(
          name: 'refreshAccessToken',
          params: {
            'refreshToken': _is.ParameterDescription(
              name: 'refreshToken',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['jwtRefresh'] as _inwq3ztq.JwtRefreshEndpoint)
                      .refreshAccessToken(
                        session,
                        refreshToken: params['refreshToken'],
                      ),
        ),
      },
    );
    connectors['user'] = _is.EndpointConnector(
      name: 'user',
      endpoint: endpoints['user']!,
      methodConnectors: {
        'getMyProfile': _is.MethodConnector(
          name: 'getMyProfile',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['user'] as _ilyd3rgd.UserEndpoint)
                  .getMyProfile(session),
        ),
        'createProfile': _is.MethodConnector(
          name: 'createProfile',
          params: {
            'displayName': _is.ParameterDescription(
              name: 'displayName',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'role': _is.ParameterDescription(
              name: 'role',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['user'] as _ilyd3rgd.UserEndpoint).createProfile(
                    session,
                    displayName: params['displayName'],
                    role: params['role'],
                  ),
        ),
      },
    );
    connectors['device'] = _is.EndpointConnector(
      name: 'device',
      endpoint: endpoints['device']!,
      methodConnectors: {
        'register': _is.MethodConnector(
          name: 'register',
          params: {
            'hardwareId': _is.ParameterDescription(
              name: 'hardwareId',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'displayName': _is.ParameterDescription(
              name: 'displayName',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['device'] as _ikyh8f41.DeviceEndpoint)
                  .register(
                    session,
                    hardwareId: params['hardwareId'],
                    displayName: params['displayName'],
                  )
                  .then(
                    (record) => _i07inxcp.Protocol().mapRecordToJson(record),
                  ),
        ),
        'listMine': _is.MethodConnector(
          name: 'listMine',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['device'] as _ikyh8f41.DeviceEndpoint)
                  .listMine(session),
        ),
        'heartbeat': _is.MethodConnector(
          name: 'heartbeat',
          params: {
            'deviceId': _is.ParameterDescription(
              name: 'deviceId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'pairingSecret': _is.ParameterDescription(
              name: 'pairingSecret',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'batteryLevel': _is.ParameterDescription(
              name: 'batteryLevel',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'firmwareVersion': _is.ParameterDescription(
              name: 'firmwareVersion',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['device'] as _ikyh8f41.DeviceEndpoint).heartbeat(
                    session,
                    deviceId: params['deviceId'],
                    pairingSecret: params['pairingSecret'],
                    batteryLevel: params['batteryLevel'],
                    firmwareVersion: params['firmwareVersion'],
                  ),
        ),
      },
    );
    connectors['geolocation'] = _is.EndpointConnector(
      name: 'geolocation',
      endpoint: endpoints['geolocation']!,
      methodConnectors: {
        'recordLocation': _is.MethodConnector(
          name: 'recordLocation',
          params: {
            'latitude': _is.ParameterDescription(
              name: 'latitude',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'longitude': _is.ParameterDescription(
              name: 'longitude',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'recordedAt': _is.ParameterDescription(
              name: 'recordedAt',
              type: _is.getType<DateTime>(),
              nullable: false,
            ),
            'accuracy': _is.ParameterDescription(
              name: 'accuracy',
              type: _is.getType<double?>(),
              nullable: true,
            ),
            'deviceId': _is.ParameterDescription(
              name: 'deviceId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'source': _is.ParameterDescription(
              name: 'source',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'syncId': _is.ParameterDescription(
              name: 'syncId',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['geolocation'] as _i8nvqik9.GeolocationEndpoint)
                      .recordLocation(
                        session,
                        latitude: params['latitude'],
                        longitude: params['longitude'],
                        recordedAt: params['recordedAt'],
                        accuracy: params['accuracy'],
                        deviceId: params['deviceId'],
                        source: params['source'],
                        syncId: params['syncId'],
                      ),
        ),
        'getMyLocations': _is.MethodConnector(
          name: 'getMyLocations',
          params: {
            'limit': _is.ParameterDescription(
              name: 'limit',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['geolocation'] as _i8nvqik9.GeolocationEndpoint)
                      .getMyLocations(
                        session,
                        limit: params['limit'],
                      ),
        ),
        'getMyLatestLocation': _is.MethodConnector(
          name: 'getMyLatestLocation',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['geolocation'] as _i8nvqik9.GeolocationEndpoint)
                      .getMyLatestLocation(session),
        ),
        'getTutorLocations': _is.MethodConnector(
          name: 'getTutorLocations',
          params: {
            'userId': _is.ParameterDescription(
              name: 'userId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'limit': _is.ParameterDescription(
              name: 'limit',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['geolocation'] as _i8nvqik9.GeolocationEndpoint)
                      .getTutorLocations(
                        session,
                        userId: params['userId'],
                        limit: params['limit'],
                      ),
        ),
        'getTutorLatestLocation': _is.MethodConnector(
          name: 'getTutorLatestLocation',
          params: {
            'userId': _is.ParameterDescription(
              name: 'userId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['geolocation'] as _i8nvqik9.GeolocationEndpoint)
                      .getTutorLatestLocation(
                        session,
                        userId: params['userId'],
                      ),
        ),
        'deleteMyHistory': _is.MethodConnector(
          name: 'deleteMyHistory',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['geolocation'] as _i8nvqik9.GeolocationEndpoint)
                      .deleteMyHistory(session),
        ),
        'purgeExpiredLocations': _is.MethodConnector(
          name: 'purgeExpiredLocations',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['geolocation'] as _i8nvqik9.GeolocationEndpoint)
                      .purgeExpiredLocations(session),
        ),
      },
    );
    connectors['greeting'] = _is.EndpointConnector(
      name: 'greeting',
      endpoint: endpoints['greeting']!,
      methodConnectors: {
        'hello': _is.MethodConnector(
          name: 'hello',
          params: {
            'name': _is.ParameterDescription(
              name: 'name',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['greeting'] as _il624ik7.GreetingEndpoint).hello(
                    session,
                    params['name'],
                  ),
        ),
      },
    );
    connectors['media'] = _is.EndpointConnector(
      name: 'media',
      endpoint: endpoints['media']!,
      methodConnectors: {
        'registerMetadata': _is.MethodConnector(
          name: 'registerMetadata',
          params: {
            'kind': _is.ParameterDescription(
              name: 'kind',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'mimeType': _is.ParameterDescription(
              name: 'mimeType',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'objectKey': _is.ParameterDescription(
              name: 'objectKey',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'sizeBytes': _is.ParameterDescription(
              name: 'sizeBytes',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['media'] as _i9ppd1x8.MediaEndpoint)
                  .registerMetadata(
                    session,
                    kind: params['kind'],
                    mimeType: params['mimeType'],
                    objectKey: params['objectKey'],
                    sizeBytes: params['sizeBytes'],
                  ),
        ),
        'getMyMedia': _is.MethodConnector(
          name: 'getMyMedia',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['media'] as _i9ppd1x8.MediaEndpoint)
                  .getMyMedia(session),
        ),
        'getTutorMedia': _is.MethodConnector(
          name: 'getTutorMedia',
          params: {
            'ownerId': _is.ParameterDescription(
              name: 'ownerId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['media'] as _i9ppd1x8.MediaEndpoint).getTutorMedia(
                    session,
                    ownerId: params['ownerId'],
                  ),
        ),
        'deleteMedia': _is.MethodConnector(
          name: 'deleteMedia',
          params: {
            'mediaId': _is.ParameterDescription(
              name: 'mediaId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['media'] as _i9ppd1x8.MediaEndpoint).deleteMedia(
                    session,
                    mediaId: params['mediaId'],
                  ),
        ),
      },
    );
    connectors['messaging'] = _is.EndpointConnector(
      name: 'messaging',
      endpoint: endpoints['messaging']!,
      methodConnectors: {
        'getOrCreateConversation': _is.MethodConnector(
          name: 'getOrCreateConversation',
          params: {
            'tutorId': _is.ParameterDescription(
              name: 'tutorId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['messaging'] as _i3ktmf8s.MessagingEndpoint)
                  .getOrCreateConversation(
                    session,
                    tutorId: params['tutorId'],
                  ),
        ),
        'sendMessage': _is.MethodConnector(
          name: 'sendMessage',
          params: {
            'conversationId': _is.ParameterDescription(
              name: 'conversationId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'recipientType': _is.ParameterDescription(
              name: 'recipientType',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'content': _is.ParameterDescription(
              name: 'content',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['messaging'] as _i3ktmf8s.MessagingEndpoint)
                  .sendMessage(
                    session,
                    conversationId: params['conversationId'],
                    recipientType: params['recipientType'],
                    content: params['content'],
                  ),
        ),
        'getMessages': _is.MethodConnector(
          name: 'getMessages',
          params: {
            'conversationId': _is.ParameterDescription(
              name: 'conversationId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'limit': _is.ParameterDescription(
              name: 'limit',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['messaging'] as _i3ktmf8s.MessagingEndpoint)
                  .getMessages(
                    session,
                    conversationId: params['conversationId'],
                    limit: params['limit'],
                  ),
        ),
      },
    );
    connectors['tutor'] = _is.EndpointConnector(
      name: 'tutor',
      endpoint: endpoints['tutor']!,
      methodConnectors: {
        'createInvitation': _is.MethodConnector(
          name: 'createInvitation',
          params: {
            'inviteeId': _is.ParameterDescription(
              name: 'inviteeId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['tutor'] as _ijidgmfb.TutorEndpoint)
                  .createInvitation(
                    session,
                    inviteeId: params['inviteeId'],
                  )
                  .then(
                    (record) => _i07inxcp.Protocol().mapRecordToJson(record),
                  ),
        ),
        'acceptInvitation': _is.MethodConnector(
          name: 'acceptInvitation',
          params: {
            'invitationId': _is.ParameterDescription(
              name: 'invitationId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'invitationToken': _is.ParameterDescription(
              name: 'invitationToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['tutor'] as _ijidgmfb.TutorEndpoint)
                  .acceptInvitation(
                    session,
                    invitationId: params['invitationId'],
                    invitationToken: params['invitationToken'],
                  ),
        ),
        'revokeRelation': _is.MethodConnector(
          name: 'revokeRelation',
          params: {
            'relationId': _is.ParameterDescription(
              name: 'relationId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['tutor'] as _ijidgmfb.TutorEndpoint)
                  .revokeRelation(
                    session,
                    relationId: params['relationId'],
                  ),
        ),
        'updatePermissions': _is.MethodConnector(
          name: 'updatePermissions',
          params: {
            'relationId': _is.ParameterDescription(
              name: 'relationId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'canViewLocation': _is.ParameterDescription(
              name: 'canViewLocation',
              type: _is.getType<bool>(),
              nullable: false,
            ),
            'canViewImages': _is.ParameterDescription(
              name: 'canViewImages',
              type: _is.getType<bool>(),
              nullable: false,
            ),
            'canMessage': _is.ParameterDescription(
              name: 'canMessage',
              type: _is.getType<bool>(),
              nullable: false,
            ),
            'canReceiveAlerts': _is.ParameterDescription(
              name: 'canReceiveAlerts',
              type: _is.getType<bool>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['tutor'] as _ijidgmfb.TutorEndpoint)
                  .updatePermissions(
                    session,
                    relationId: params['relationId'],
                    canViewLocation: params['canViewLocation'],
                    canViewImages: params['canViewImages'],
                    canMessage: params['canMessage'],
                    canReceiveAlerts: params['canReceiveAlerts'],
                  ),
        ),
        'listMyRelations': _is.MethodConnector(
          name: 'listMyRelations',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['tutor'] as _ijidgmfb.TutorEndpoint)
                  .listMyRelations(session),
        ),
      },
    );
  }
}
