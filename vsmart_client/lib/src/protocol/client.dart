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
import 'dart:async' as _ida;
import 'package:http/http.dart' as _i85jenna;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _iacc;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _iaic;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'package:vsmart_client/src/protocol/admin/activity_log.dart'
    as _im2loy5l;
import 'package:vsmart_client/src/protocol/alerts/alert.dart' as _ihudv8wr;
import 'package:vsmart_client/src/protocol/auth/user.dart' as _iqy2wbek;
import 'package:vsmart_client/src/protocol/devices/device.dart' as _i3po2aq3;
import 'package:vsmart_client/src/protocol/geolocation/location_point.dart'
    as _icjzgz01;
import 'package:vsmart_client/src/protocol/greetings/greeting.dart'
    as _i9jv0667;
import 'package:vsmart_client/src/protocol/media/media_asset.dart' as _imlovd35;
import 'package:vsmart_client/src/protocol/messaging/conversation.dart'
    as _i9blozdh;
import 'package:vsmart_client/src/protocol/messaging/message.dart' as _inibw6re;
import 'package:vsmart_client/src/protocol/tutors/tutor_invitation.dart'
    as _iuuu6v0u;
import 'package:vsmart_client/src/protocol/tutors/tutor_relation.dart'
    as _in64l36r;
import 'protocol.dart' as _il2as5qe;

/// {@category Endpoint}
class EndpointAdmin extends _isc.EndpointRef {
  EndpointAdmin(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'admin';

  _ida.Future<Map<String, int>> getStats() =>
      caller.callServerEndpoint<Map<String, int>>(
        'admin',
        'getStats',
        {},
      );

  _ida.Future<List<_im2loy5l.ActivityLog>> getActivityLogs({
    required int limit,
  }) => caller.callServerEndpoint<List<_im2loy5l.ActivityLog>>(
    'admin',
    'getActivityLogs',
    {'limit': limit},
  );

  _ida.Future<_im2loy5l.ActivityLog> recordSensitiveAction({
    required String action,
    required String targetType,
    String? targetId,
  }) => caller.callServerEndpoint<_im2loy5l.ActivityLog>(
    'admin',
    'recordSensitiveAction',
    {
      'action': action,
      'targetType': targetType,
      'targetId': targetId,
    },
  );
}

/// {@category Endpoint}
class EndpointAlert extends _isc.EndpointRef {
  EndpointAlert(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'alert';

  _ida.Future<_ihudv8wr.Alert?> createAlert({
    required int userId,
    int? deviceId,
    required String type,
    required String severity,
    String? message,
  }) => caller.callServerEndpoint<_ihudv8wr.Alert?>(
    'alert',
    'createAlert',
    {
      'userId': userId,
      'deviceId': deviceId,
      'type': type,
      'severity': severity,
      'message': message,
    },
  );

  _ida.Future<List<_ihudv8wr.Alert>> getMyAlerts({required int limit}) =>
      caller.callServerEndpoint<List<_ihudv8wr.Alert>>(
        'alert',
        'getMyAlerts',
        {'limit': limit},
      );

  _ida.Future<List<_ihudv8wr.Alert>> getTutorAlerts({
    required int userId,
    required int limit,
  }) => caller.callServerEndpoint<List<_ihudv8wr.Alert>>(
    'alert',
    'getTutorAlerts',
    {
      'userId': userId,
      'limit': limit,
    },
  );

  _ida.Future<_ihudv8wr.Alert> resolveAlert({required int alertId}) =>
      caller.callServerEndpoint<_ihudv8wr.Alert>(
        'alert',
        'resolveAlert',
        {'alertId': alertId},
      );
}

/// By extending [EmailOtpIdpBaseEndpoint], the email identity provider
/// endpoints, including the passwordless sign-in with one-time passwords, are
/// made available on the server and enable the corresponding sign-in widget on
/// the client.
///
/// Extend [EmailIdpBaseEndpoint] instead for the password based sign-in only.
/// {@category Endpoint}
class EndpointEmailIdp extends _iaic.EndpointEmailOtpIdpBase {
  EndpointEmailIdp(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'emailIdp';

  /// Starts a passwordless login by sending a one-time password to [email].
  ///
  /// The code is sent whether or not an account is registered for the email.
  /// If none is, verifying the code lets the user create a new account.
  ///
  /// Always returns a login request ID, which must be passed to
  /// [verifyOtpLoginCode] together with the one-time password.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the email is
  ///   not valid.
  /// - [EmailAccountRequestExceptionReason.tooManyAttempts] if too many
  ///   one-time passwords have been requested for the email.
  @override
  _ida.Future<_isc.UuidValue> startOtpLogin({required String email}) =>
      caller.callServerEndpoint<_isc.UuidValue>(
        'emailIdp',
        'startOtpLogin',
        {'email': email},
      );

  /// Verifies a one-time password and returns a token to complete the login.
  ///
  /// If [EmailAccountOtpVerificationResult.accountExists] is `true`, pass the
  /// token to [finishOtpLogin] to sign in. Otherwise, have the user accept the
  /// terms (and optionally set a password if
  /// [EmailAccountOtpVerificationResult.allowPassword] is `true`) and pass it
  /// to [finishOtpRegistration] to create the account.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the login request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts to verify the code.
  /// - [EmailAccountRequestExceptionReason.invalid] if no request exists for
  ///   the given [otpLoginRequestId] or [verificationCode] is invalid.
  @override
  _ida.Future<_iaic.EmailAccountOtpVerificationResult> verifyOtpLoginCode({
    required _isc.UuidValue otpLoginRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<_iaic.EmailAccountOtpVerificationResult>(
    'emailIdp',
    'verifyOtpLoginCode',
    {
      'otpLoginRequestId': otpLoginRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a passwordless login for an existing account and returns a new
  /// session.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the login request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.invalid] if the [otpLoginToken] is
  ///   invalid or no account exists for the email.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _ida.Future<_iacc.AuthSuccess> finishOtpLogin({
    required String otpLoginToken,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'finishOtpLogin',
    {'otpLoginToken': otpLoginToken},
  );

  /// Completes a passwordless login for an email without an account, by
  /// creating a new auth user with a profile and attaching the verified email
  /// to it.
  ///
  /// Must only be called after the user accepted the terms. The [password] is
  /// optional, and may only be set if
  /// [EmailAccountOtpVerificationResult.allowPassword] was `true`.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the login request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if a password is
  ///   given but not allowed, or it does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if the [otpLoginToken] is
  ///   invalid or an account already exists for the email.
  ///
  /// Returns a session for the newly created user.
  @override
  _ida.Future<_iacc.AuthSuccess> finishOtpRegistration({
    required String otpLoginToken,
    String? password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'finishOtpRegistration',
    {
      'otpLoginToken': otpLoginToken,
      'password': password,
    },
  );

  /// Logs in the user and returns a new session.
  ///
  /// Throws an [EmailAccountLoginException] in case of errors, with reason:
  /// - [EmailAccountLoginExceptionReason.invalidCredentials] if the email or
  ///   password is incorrect.
  /// - [EmailAccountLoginExceptionReason.tooManyAttempts] if there have been
  ///   too many failed login attempts.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _ida.Future<_iacc.AuthSuccess> login({
    required String email,
    required String password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'login',
    {
      'email': email,
      'password': password,
    },
  );

  /// Starts the registration for a new user account with an email-based login
  /// associated to it.
  ///
  /// Upon successful completion of this method, an email will have been
  /// sent to [email] with a verification link, which the user must open to
  /// complete the registration.
  ///
  /// Always returns a account request ID, which can be used to complete the
  /// registration. If the email is already registered, the returned ID will not
  /// be valid.
  @override
  _ida.Future<_isc.UuidValue> startRegistration({required String email}) =>
      caller.callServerEndpoint<_isc.UuidValue>(
        'emailIdp',
        'startRegistration',
        {'email': email},
      );

  /// Verifies an account request code and returns a token
  /// that can be used to complete the account creation.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the account request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the password
  ///   does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if no request exists
  ///   for the given [accountRequestId] or [verificationCode] is invalid.
  @override
  _ida.Future<String> verifyRegistrationCode({
    required _isc.UuidValue accountRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<String>(
    'emailIdp',
    'verifyRegistrationCode',
    {
      'accountRequestId': accountRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a new account registration, creating a new auth user with a
  /// profile and attaching the given email account to it.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the account request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the password
  ///   does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if the [registrationToken]
  ///   is invalid.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  ///
  /// Returns a session for the newly created user.
  @override
  _ida.Future<_iacc.AuthSuccess> finishRegistration({
    required String registrationToken,
    required String password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'finishRegistration',
    {
      'registrationToken': registrationToken,
      'password': password,
    },
  );

  /// Requests a password reset for [email].
  ///
  /// If the email address is registered, an email with reset instructions will
  /// be send out. If the email is unknown, this method will have no effect.
  ///
  /// Always returns a password reset request ID, which can be used to complete
  /// the reset. If the email is not registered, the returned ID will not be
  /// valid.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts trying to request a password reset.
  ///
  @override
  _ida.Future<_isc.UuidValue> startPasswordReset({required String email}) =>
      caller.callServerEndpoint<_isc.UuidValue>(
        'emailIdp',
        'startPasswordReset',
        {'email': email},
      );

  /// Verifies a password reset code and returns a finishPasswordResetToken
  /// that can be used to finish the password reset.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.expired] if the password reset
  ///   request has already expired.
  /// - [EmailAccountPasswordResetExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts trying to verify the password reset.
  /// - [EmailAccountPasswordResetExceptionReason.invalid] if no request exists
  ///   for the given [passwordResetRequestId] or [verificationCode] is invalid.
  ///
  /// If multiple steps are required to complete the password reset, this endpoint
  /// should be overridden to return credentials for the next step instead
  /// of the credentials for setting the password.
  @override
  _ida.Future<String> verifyPasswordResetCode({
    required _isc.UuidValue passwordResetRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<String>(
    'emailIdp',
    'verifyPasswordResetCode',
    {
      'passwordResetRequestId': passwordResetRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a password reset request by setting a new password.
  ///
  /// The [verificationCode] returned from [verifyPasswordResetCode] is used to
  /// validate the password reset request.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.expired] if the password reset
  ///   request has already expired.
  /// - [EmailAccountPasswordResetExceptionReason.policyViolation] if the new
  ///   password does not comply with the password policy.
  /// - [EmailAccountPasswordResetExceptionReason.invalid] if no request exists
  ///   for the given [passwordResetRequestId] or [verificationCode] is invalid.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _ida.Future<void> finishPasswordReset({
    required String finishPasswordResetToken,
    required String newPassword,
  }) => caller.callServerEndpoint<void>(
    'emailIdp',
    'finishPasswordReset',
    {
      'finishPasswordResetToken': finishPasswordResetToken,
      'newPassword': newPassword,
    },
  );

  @override
  _ida.Future<bool> hasAccount() => caller.callServerEndpoint<bool>(
    'emailIdp',
    'hasAccount',
    {},
  );
}

/// By extending [RefreshJwtTokensEndpoint], the JWT token refresh endpoint
/// is made available on the server and enables automatic token refresh on the client.
/// {@category Endpoint}
class EndpointJwtRefresh extends _iacc.EndpointRefreshJwtTokens {
  EndpointJwtRefresh(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'jwtRefresh';

  /// Creates a new token pair for the given [refreshToken].
  ///
  /// If [refreshToken] is omitted, cookie-mode web clients fall back to the
  /// configured HttpOnly refresh cookie. When neither source is present this
  /// throws [RefreshTokenNotFoundException], the same public "no usable refresh
  /// credential" exception used for unknown refresh tokens.
  ///
  /// Can throw the following exceptions:
  /// -[RefreshTokenMalformedException]: refresh token is malformed and could
  ///   not be parsed. Not expected to happen for tokens issued by the server.
  /// -[RefreshTokenNotFoundException]: refresh token is unknown to the server.
  ///   Either the token was deleted or generated by a different server.
  /// -[RefreshTokenExpiredException]: refresh token has expired. Will happen
  ///   only if it has not been used within configured `refreshTokenLifetime`.
  /// -[RefreshTokenInvalidSecretException]: refresh token is incorrect, meaning
  ///   it does not refer to the current secret refresh token. This indicates
  ///   either a malfunctioning client or a malicious attempt by someone who has
  ///   obtained the refresh token. In this case the underlying refresh token
  ///   will be deleted, and access to it will expire fully when the last access
  ///   token is elapsed.
  ///
  /// This endpoint is unauthenticated, meaning the client won't include any
  /// authentication information with the call.
  @override
  _ida.Future<_iacc.AuthSuccess> refreshAccessToken({String? refreshToken}) =>
      caller.callServerEndpoint<_iacc.AuthSuccess>(
        'jwtRefresh',
        'refreshAccessToken',
        {'refreshToken': refreshToken},
        authenticated: false,
      );
}

/// {@category Endpoint}
class EndpointUser extends _isc.EndpointRef {
  EndpointUser(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'user';

  _ida.Future<_iqy2wbek.User?> getMyProfile() =>
      caller.callServerEndpoint<_iqy2wbek.User?>(
        'user',
        'getMyProfile',
        {},
      );

  _ida.Future<_iqy2wbek.User> createProfile({
    required String displayName,
    required String role,
  }) => caller.callServerEndpoint<_iqy2wbek.User>(
    'user',
    'createProfile',
    {
      'displayName': displayName,
      'role': role,
    },
  );
}

/// {@category Endpoint}
class EndpointDevice extends _isc.EndpointRef {
  EndpointDevice(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'device';

  /// Enregistre un nouveau boîtier pour l'utilisateur connecté.
  /// Retourne le device créé et le secret d'appairage EN CLAIR
  /// (à transmettre une seule fois au boîtier via BLE).
  _ida.Future<({_i3po2aq3.Device device, String pairingSecret})> register({
    required String hardwareId,
    required String displayName,
  }) => caller
      .callServerEndpoint<({_i3po2aq3.Device device, String pairingSecret})>(
        'device',
        'register',
        {
          'hardwareId': hardwareId,
          'displayName': displayName,
        },
      );

  /// Liste les boîtiers de l'utilisateur connecté.
  _ida.Future<List<_i3po2aq3.Device>> listMine() =>
      caller.callServerEndpoint<List<_i3po2aq3.Device>>(
        'device',
        'listMine',
        {},
      );

  /// Met à jour l'état d'un boîtier (heartbeat, batterie, firmware).
  /// Appelé par le serveur IoT ou par le boîtier lui-même.
  _ida.Future<void> heartbeat({
    required int deviceId,
    required String pairingSecret,
    int? batteryLevel,
    String? firmwareVersion,
  }) => caller.callServerEndpoint<void>(
    'device',
    'heartbeat',
    {
      'deviceId': deviceId,
      'pairingSecret': pairingSecret,
      'batteryLevel': batteryLevel,
      'firmwareVersion': firmwareVersion,
    },
  );
}

/// {@category Endpoint}
class EndpointGeolocation extends _isc.EndpointRef {
  EndpointGeolocation(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'geolocation';

  _ida.Future<_icjzgz01.LocationPoint> recordLocation({
    required double latitude,
    required double longitude,
    required DateTime recordedAt,
    double? accuracy,
    int? deviceId,
    required String source,
    String? syncId,
  }) => caller.callServerEndpoint<_icjzgz01.LocationPoint>(
    'geolocation',
    'recordLocation',
    {
      'latitude': latitude,
      'longitude': longitude,
      'recordedAt': recordedAt,
      'accuracy': accuracy,
      'deviceId': deviceId,
      'source': source,
      'syncId': syncId,
    },
  );

  _ida.Future<List<_icjzgz01.LocationPoint>> getMyLocations({
    required int limit,
  }) => caller.callServerEndpoint<List<_icjzgz01.LocationPoint>>(
    'geolocation',
    'getMyLocations',
    {'limit': limit},
  );

  _ida.Future<_icjzgz01.LocationPoint?> getMyLatestLocation() =>
      caller.callServerEndpoint<_icjzgz01.LocationPoint?>(
        'geolocation',
        'getMyLatestLocation',
        {},
      );

  _ida.Future<List<_icjzgz01.LocationPoint>> getTutorLocations({
    required int userId,
    required int limit,
  }) => caller.callServerEndpoint<List<_icjzgz01.LocationPoint>>(
    'geolocation',
    'getTutorLocations',
    {
      'userId': userId,
      'limit': limit,
    },
  );

  _ida.Future<_icjzgz01.LocationPoint?> getTutorLatestLocation({
    required int userId,
  }) => caller.callServerEndpoint<_icjzgz01.LocationPoint?>(
    'geolocation',
    'getTutorLatestLocation',
    {'userId': userId},
  );

  _ida.Future<void> deleteMyHistory() => caller.callServerEndpoint<void>(
    'geolocation',
    'deleteMyHistory',
    {},
  );

  _ida.Future<int> purgeExpiredLocations() => caller.callServerEndpoint<int>(
    'geolocation',
    'purgeExpiredLocations',
    {},
  );
}

/// This is an example endpoint that returns a greeting message through
/// its [hello] method.
/// {@category Endpoint}
class EndpointGreeting extends _isc.EndpointRef {
  EndpointGreeting(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'greeting';

  /// Returns a personalized greeting message: "Hello {name}".
  _ida.Future<_i9jv0667.Greeting> hello(String name) =>
      caller.callServerEndpoint<_i9jv0667.Greeting>(
        'greeting',
        'hello',
        {'name': name},
      );
}

/// {@category Endpoint}
class EndpointMedia extends _isc.EndpointRef {
  EndpointMedia(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'media';

  _ida.Future<_imlovd35.MediaAsset> registerMetadata({
    required String kind,
    required String mimeType,
    required String objectKey,
    required int sizeBytes,
  }) => caller.callServerEndpoint<_imlovd35.MediaAsset>(
    'media',
    'registerMetadata',
    {
      'kind': kind,
      'mimeType': mimeType,
      'objectKey': objectKey,
      'sizeBytes': sizeBytes,
    },
  );

  _ida.Future<List<_imlovd35.MediaAsset>> getMyMedia() =>
      caller.callServerEndpoint<List<_imlovd35.MediaAsset>>(
        'media',
        'getMyMedia',
        {},
      );

  _ida.Future<List<_imlovd35.MediaAsset>> getTutorMedia({
    required int ownerId,
  }) => caller.callServerEndpoint<List<_imlovd35.MediaAsset>>(
    'media',
    'getTutorMedia',
    {'ownerId': ownerId},
  );

  _ida.Future<void> deleteMedia({required int mediaId}) =>
      caller.callServerEndpoint<void>(
        'media',
        'deleteMedia',
        {'mediaId': mediaId},
      );
}

/// {@category Endpoint}
class EndpointMessaging extends _isc.EndpointRef {
  EndpointMessaging(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'messaging';

  _ida.Future<_i9blozdh.Conversation> getOrCreateConversation({
    required int tutorId,
  }) => caller.callServerEndpoint<_i9blozdh.Conversation>(
    'messaging',
    'getOrCreateConversation',
    {'tutorId': tutorId},
  );

  _ida.Future<_inibw6re.Message> sendMessage({
    required int conversationId,
    required String recipientType,
    required String content,
  }) => caller.callServerEndpoint<_inibw6re.Message>(
    'messaging',
    'sendMessage',
    {
      'conversationId': conversationId,
      'recipientType': recipientType,
      'content': content,
    },
  );

  _ida.Future<List<_inibw6re.Message>> getMessages({
    required int conversationId,
    required int limit,
  }) => caller.callServerEndpoint<List<_inibw6re.Message>>(
    'messaging',
    'getMessages',
    {
      'conversationId': conversationId,
      'limit': limit,
    },
  );
}

/// {@category Endpoint}
class EndpointTutor extends _isc.EndpointRef {
  EndpointTutor(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'tutor';

  _ida.Future<({_iuuu6v0u.TutorInvitation invitation, String invitationToken})>
  createInvitation({required int inviteeId}) =>
      caller.callServerEndpoint<
        ({_iuuu6v0u.TutorInvitation invitation, String invitationToken})
      >(
        'tutor',
        'createInvitation',
        {'inviteeId': inviteeId},
      );

  _ida.Future<_in64l36r.TutorRelation> acceptInvitation({
    required int invitationId,
    required String invitationToken,
  }) => caller.callServerEndpoint<_in64l36r.TutorRelation>(
    'tutor',
    'acceptInvitation',
    {
      'invitationId': invitationId,
      'invitationToken': invitationToken,
    },
  );

  _ida.Future<void> revokeRelation({required int relationId}) =>
      caller.callServerEndpoint<void>(
        'tutor',
        'revokeRelation',
        {'relationId': relationId},
      );

  _ida.Future<_in64l36r.TutorRelation> updatePermissions({
    required int relationId,
    required bool canViewLocation,
    required bool canViewImages,
    required bool canMessage,
    required bool canReceiveAlerts,
  }) => caller.callServerEndpoint<_in64l36r.TutorRelation>(
    'tutor',
    'updatePermissions',
    {
      'relationId': relationId,
      'canViewLocation': canViewLocation,
      'canViewImages': canViewImages,
      'canMessage': canMessage,
      'canReceiveAlerts': canReceiveAlerts,
    },
  );

  _ida.Future<List<_in64l36r.TutorRelation>> listMyRelations() =>
      caller.callServerEndpoint<List<_in64l36r.TutorRelation>>(
        'tutor',
        'listMyRelations',
        {},
      );
}

class Modules {
  Modules(Client client) {
    auth = _iaic.Caller(client);
    serverpod_auth_core = _iacc.Caller(client);
  }

  late final _iaic.Caller auth;

  late final _iacc.Caller serverpod_auth_core;
}

class Client extends _isc.ServerpodClientShared {
  Client(
    String host, {
    dynamic securityContext,
    Duration? streamingConnectionTimeout,
    Duration? connectionTimeout,
    Function(
      _isc.MethodCallContext,
      Object,
      StackTrace,
    )?
    onFailedCall,
    Function(_isc.MethodCallContext)? onSucceededCall,
    bool? disconnectStreamsOnLostInternetConnection,
    _i85jenna.Client? httpClientOverride,
  }) : super(
         host,
         _il2as5qe.Protocol(),
         securityContext: securityContext,
         streamingConnectionTimeout: streamingConnectionTimeout,
         connectionTimeout: connectionTimeout,
         onFailedCall: onFailedCall,
         onSucceededCall: onSucceededCall,
         disconnectStreamsOnLostInternetConnection:
             disconnectStreamsOnLostInternetConnection,
         httpClientOverride: httpClientOverride,
       ) {
    admin = EndpointAdmin(this);
    alert = EndpointAlert(this);
    emailIdp = EndpointEmailIdp(this);
    jwtRefresh = EndpointJwtRefresh(this);
    user = EndpointUser(this);
    device = EndpointDevice(this);
    geolocation = EndpointGeolocation(this);
    greeting = EndpointGreeting(this);
    media = EndpointMedia(this);
    messaging = EndpointMessaging(this);
    tutor = EndpointTutor(this);
    modules = Modules(this);
  }

  late final EndpointAdmin admin;

  late final EndpointAlert alert;

  late final EndpointEmailIdp emailIdp;

  late final EndpointJwtRefresh jwtRefresh;

  late final EndpointUser user;

  late final EndpointDevice device;

  late final EndpointGeolocation geolocation;

  late final EndpointGreeting greeting;

  late final EndpointMedia media;

  late final EndpointMessaging messaging;

  late final EndpointTutor tutor;

  late final Modules modules;

  @override
  Map<String, _isc.EndpointRef> get endpointRefLookup => {
    'admin': admin,
    'alert': alert,
    'emailIdp': emailIdp,
    'jwtRefresh': jwtRefresh,
    'user': user,
    'device': device,
    'geolocation': geolocation,
    'greeting': greeting,
    'media': media,
    'messaging': messaging,
    'tutor': tutor,
  };

  @override
  Map<String, _isc.ModuleEndpointCaller> get moduleLookup => {
    'auth': modules.auth,
    'serverpod_auth_core': modules.serverpod_auth_core,
  };
}
