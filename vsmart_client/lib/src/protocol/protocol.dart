/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: dead_code, unnecessary_type_check

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _iacc;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _iaic;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'package:vsmart_client/src/protocol/admin/activity_log.dart'
    as _im2loy5l;
import 'package:vsmart_client/src/protocol/alerts/alert.dart' as _ihudv8wr;
import 'package:vsmart_client/src/protocol/devices/device.dart' as _i3po2aq3;
import 'package:vsmart_client/src/protocol/geolocation/location_point.dart'
    as _icjzgz01;
import 'package:vsmart_client/src/protocol/media/media_asset.dart' as _imlovd35;
import 'package:vsmart_client/src/protocol/messaging/message.dart' as _inibw6re;
import 'package:vsmart_client/src/protocol/tutors/tutor_invitation.dart'
    as _iuuu6v0u;
import 'package:vsmart_client/src/protocol/tutors/tutor_relation.dart'
    as _in64l36r;
import 'admin/activity_log.dart' as _ihymk5x2;
import 'alerts/alert.dart' as _idr76sms;
import 'auth/user.dart' as _ihzw26wp;
import 'devices/device.dart' as _i6nwc3y0;
import 'geolocation/location_point.dart' as _idk6x9yc;
import 'greetings/greeting.dart' as _izw8z7ou;
import 'media/media_asset.dart' as _ijjfwapm;
import 'messaging/conversation.dart' as _iv449end;
import 'messaging/message.dart' as _iehwo93n;
import 'tutors/tutor_invitation.dart' as _ivfohas9;
import 'tutors/tutor_relation.dart' as _iaih6z3x;
export 'admin/activity_log.dart';
export 'alerts/alert.dart';
export 'auth/user.dart';
export 'devices/device.dart';
export 'geolocation/location_point.dart';
export 'greetings/greeting.dart';
export 'media/media_asset.dart';
export 'messaging/conversation.dart';
export 'messaging/message.dart';
export 'tutors/tutor_invitation.dart';
export 'tutors/tutor_relation.dart';
export 'client.dart';

class Protocol extends _isc.SerializationManager
    implements _isc.ProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._().._registerHostProtocols();

  @override
  _isc.ProtocolDeserialization get deserializationMetadata =>
      _isc.ProtocolDeserialization.cached(
        this,
        types: const [
          _isc.getType<_ihymk5x2.ActivityLog>,
          _isc.getType<_idr76sms.Alert>,
          _isc.getType<_ihzw26wp.User>,
          _isc.getType<_i6nwc3y0.Device>,
          _isc.getType<_idk6x9yc.LocationPoint>,
          _isc.getType<_izw8z7ou.Greeting>,
          _isc.getType<_ijjfwapm.MediaAsset>,
          _isc.getType<_iv449end.Conversation>,
          _isc.getType<_iehwo93n.Message>,
          _isc.getType<_ivfohas9.TutorInvitation>,
          _isc.getType<_iaih6z3x.TutorRelation>,
          _isc.getType<_ihymk5x2.ActivityLog?>,
          _isc.getType<_idr76sms.Alert?>,
          _isc.getType<_ihzw26wp.User?>,
          _isc.getType<_i6nwc3y0.Device?>,
          _isc.getType<_idk6x9yc.LocationPoint?>,
          _isc.getType<_izw8z7ou.Greeting?>,
          _isc.getType<_ijjfwapm.MediaAsset?>,
          _isc.getType<_iv449end.Conversation?>,
          _isc.getType<_iehwo93n.Message?>,
          _isc.getType<_ivfohas9.TutorInvitation?>,
          _isc.getType<_iaih6z3x.TutorRelation?>,
          _isc.getType<Map<String, int>>,
          _isc.getType<List<_im2loy5l.ActivityLog>>,
          _isc.getType<List<_ihudv8wr.Alert>>,
          _isc.getType<({_i3po2aq3.Device device, String pairingSecret})>,
          _isc.getType<List<_i3po2aq3.Device>>,
          _isc.getType<List<_icjzgz01.LocationPoint>>,
          _isc.getType<List<_imlovd35.MediaAsset>>,
          _isc.getType<List<_inibw6re.Message>>,
          _isc.getType<
            ({_iuuu6v0u.TutorInvitation invitation, String invitationToken})
          >,
          _isc.getType<List<_in64l36r.TutorRelation>>,
        ],
        modules: const [
          _iaic.Protocol.new,
          _iacc.Protocol.new,
        ],
        classNames: const [
          'ActivityLog',
          'Alert',
          'User',
          'Device',
          'LocationPoint',
          'Greeting',
          'MediaAsset',
          'Conversation',
          'Message',
          'TutorInvitation',
          'TutorRelation',
        ],
      );

  static String? getClassNameFromObjectJson(dynamic data) =>
      _isc.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _isc.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _isc.DeserializationClassNameNotFoundException catch (_) {
        // If the className is not recognized (e.g., older client receiving
        // data with a new subtype), fall back to deserializing without the
        // className, using the expected type T.
      }
    }

    if (t == _ihymk5x2.ActivityLog) {
      return _ihymk5x2.ActivityLog.fromJson(data) as T;
    }
    if (t == _idr76sms.Alert) {
      return _idr76sms.Alert.fromJson(data) as T;
    }
    if (t == _ihzw26wp.User) {
      return _ihzw26wp.User.fromJson(data) as T;
    }
    if (t == _i6nwc3y0.Device) {
      return _i6nwc3y0.Device.fromJson(data) as T;
    }
    if (t == _idk6x9yc.LocationPoint) {
      return _idk6x9yc.LocationPoint.fromJson(data) as T;
    }
    if (t == _izw8z7ou.Greeting) {
      return _izw8z7ou.Greeting.fromJson(data) as T;
    }
    if (t == _ijjfwapm.MediaAsset) {
      return _ijjfwapm.MediaAsset.fromJson(data) as T;
    }
    if (t == _iv449end.Conversation) {
      return _iv449end.Conversation.fromJson(data) as T;
    }
    if (t == _iehwo93n.Message) {
      return _iehwo93n.Message.fromJson(data) as T;
    }
    if (t == _ivfohas9.TutorInvitation) {
      return _ivfohas9.TutorInvitation.fromJson(data) as T;
    }
    if (t == _iaih6z3x.TutorRelation) {
      return _iaih6z3x.TutorRelation.fromJson(data) as T;
    }
    if (t == _isc.getType<_ihymk5x2.ActivityLog?>()) {
      return (data != null ? _ihymk5x2.ActivityLog.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_idr76sms.Alert?>()) {
      return (data != null ? _idr76sms.Alert.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ihzw26wp.User?>()) {
      return (data != null ? _ihzw26wp.User.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i6nwc3y0.Device?>()) {
      return (data != null ? _i6nwc3y0.Device.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_idk6x9yc.LocationPoint?>()) {
      return (data != null ? _idk6x9yc.LocationPoint.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_izw8z7ou.Greeting?>()) {
      return (data != null ? _izw8z7ou.Greeting.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ijjfwapm.MediaAsset?>()) {
      return (data != null ? _ijjfwapm.MediaAsset.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iv449end.Conversation?>()) {
      return (data != null ? _iv449end.Conversation.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iehwo93n.Message?>()) {
      return (data != null ? _iehwo93n.Message.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ivfohas9.TutorInvitation?>()) {
      return (data != null ? _ivfohas9.TutorInvitation.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iaih6z3x.TutorRelation?>()) {
      return (data != null ? _iaih6z3x.TutorRelation.fromJson(data) : null)
          as T;
    }
    if (t == Map<String, int>) {
      return (data as Map).map(
            (k, v) => MapEntry(deserialize<String>(k), deserialize<int>(v)),
          )
          as T;
    }
    if (t == List<_im2loy5l.ActivityLog>) {
      return (data as List)
              .map((e) => deserialize<_im2loy5l.ActivityLog>(e))
              .toList()
          as T;
    }
    if (t == List<_ihudv8wr.Alert>) {
      return (data as List).map((e) => deserialize<_ihudv8wr.Alert>(e)).toList()
          as T;
    }
    if (t ==
        _isc.getType<({_i3po2aq3.Device device, String pairingSecret})>()) {
      return (
            device: deserialize<_i3po2aq3.Device>(
              ((data as Map)['n'] as Map)['device'],
            ),
            pairingSecret: deserialize<String>(data['n']['pairingSecret']),
          )
          as T;
    }
    if (t == List<_i3po2aq3.Device>) {
      return (data as List)
              .map((e) => deserialize<_i3po2aq3.Device>(e))
              .toList()
          as T;
    }
    if (t == List<_icjzgz01.LocationPoint>) {
      return (data as List)
              .map((e) => deserialize<_icjzgz01.LocationPoint>(e))
              .toList()
          as T;
    }
    if (t == List<_imlovd35.MediaAsset>) {
      return (data as List)
              .map((e) => deserialize<_imlovd35.MediaAsset>(e))
              .toList()
          as T;
    }
    if (t == List<_inibw6re.Message>) {
      return (data as List)
              .map((e) => deserialize<_inibw6re.Message>(e))
              .toList()
          as T;
    }
    if (t ==
        _isc
            .getType<
              ({_iuuu6v0u.TutorInvitation invitation, String invitationToken})
            >()) {
      return (
            invitation: deserialize<_iuuu6v0u.TutorInvitation>(
              ((data as Map)['n'] as Map)['invitation'],
            ),
            invitationToken: deserialize<String>(data['n']['invitationToken']),
          )
          as T;
    }
    if (t == List<_in64l36r.TutorRelation>) {
      return (data as List)
              .map((e) => deserialize<_in64l36r.TutorRelation>(e))
              .toList()
          as T;
    }
    final modules = deserializationMetadata.modulesForDeserialization(
      t,
      className: rawDataClassName,
    );
    for (final module in modules) {
      try {
        return module.deserialize<T>(data, t);
      } on _isc.DeserializationTypeNotFoundException catch (_) {}
    }

    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _ihymk5x2.ActivityLog => 'ActivityLog',
      _idr76sms.Alert => 'Alert',
      _ihzw26wp.User => 'User',
      _i6nwc3y0.Device => 'Device',
      _idk6x9yc.LocationPoint => 'LocationPoint',
      _izw8z7ou.Greeting => 'Greeting',
      _ijjfwapm.MediaAsset => 'MediaAsset',
      _iv449end.Conversation => 'Conversation',
      _iehwo93n.Message => 'Message',
      _ivfohas9.TutorInvitation => 'TutorInvitation',
      _iaih6z3x.TutorRelation => 'TutorRelation',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst('vsmart.', '');
    }

    switch (data) {
      case _ihymk5x2.ActivityLog():
        return 'ActivityLog';
      case _idr76sms.Alert():
        return 'Alert';
      case _ihzw26wp.User():
        return 'User';
      case _i6nwc3y0.Device():
        return 'Device';
      case _idk6x9yc.LocationPoint():
        return 'LocationPoint';
      case _izw8z7ou.Greeting():
        return 'Greeting';
      case _ijjfwapm.MediaAsset():
        return 'MediaAsset';
      case _iv449end.Conversation():
        return 'Conversation';
      case _iehwo93n.Message():
        return 'Message';
      case _ivfohas9.TutorInvitation():
        return 'TutorInvitation';
      case _iaih6z3x.TutorRelation():
        return 'TutorRelation';
    }
    className = _iaic.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_idp.$className';
    }
    className = _iacc.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_core.$className';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'ActivityLog') {
      return deserialize<_ihymk5x2.ActivityLog>(data['data']);
    }
    if (dataClassName == 'Alert') {
      return deserialize<_idr76sms.Alert>(data['data']);
    }
    if (dataClassName == 'User') {
      return deserialize<_ihzw26wp.User>(data['data']);
    }
    if (dataClassName == 'Device') {
      return deserialize<_i6nwc3y0.Device>(data['data']);
    }
    if (dataClassName == 'LocationPoint') {
      return deserialize<_idk6x9yc.LocationPoint>(data['data']);
    }
    if (dataClassName == 'Greeting') {
      return deserialize<_izw8z7ou.Greeting>(data['data']);
    }
    if (dataClassName == 'MediaAsset') {
      return deserialize<_ijjfwapm.MediaAsset>(data['data']);
    }
    if (dataClassName == 'Conversation') {
      return deserialize<_iv449end.Conversation>(data['data']);
    }
    if (dataClassName == 'Message') {
      return deserialize<_iehwo93n.Message>(data['data']);
    }
    if (dataClassName == 'TutorInvitation') {
      return deserialize<_ivfohas9.TutorInvitation>(data['data']);
    }
    if (dataClassName == 'TutorRelation') {
      return deserialize<_iaih6z3x.TutorRelation>(data['data']);
    }
    if (dataClassName.startsWith('serverpod_auth_idp.')) {
      return _iaic.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(19),
      });
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      return _iacc.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(20),
      });
    }
    return super.deserializeByClassName(data);
  }

  void _registerHostProtocols() {
    _iaic.Protocol().registerHostProtocol('vsmart', this);
    _iacc.Protocol().registerHostProtocol('vsmart', this);
  }

  @override
  String getModuleName() => 'vsmart';

  /// Maps any `Record`s known to this [Protocol] to their JSON representation
  ///
  /// Throws in case the record type is not known.
  ///
  /// This method will return `null` (only) for `null` inputs.
  Map<String, dynamic>? mapRecordToJson(Record? record) {
    if (record == null) {
      return null;
    }
    if (record is ({_i3po2aq3.Device device, String pairingSecret})) {
      return {
        "n": {
          "device": record.device.toJson(),
          "pairingSecret": record.pairingSecret,
        },
      };
    }
    if (record
        is ({_iuuu6v0u.TutorInvitation invitation, String invitationToken})) {
      return {
        "n": {
          "invitation": record.invitation.toJson(),
          "invitationToken": record.invitationToken,
        },
      };
    }
    try {
      return _iaic.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _iacc.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }

  /// Maps container types (like [List], [Map], [Set]) containing
  /// [Record]s or non-String-keyed [Map]s to their JSON representation.
  ///
  /// It should not be called for [SerializableModel] types. These
  /// handle the "[Record] in container" mapping internally already.
  ///
  /// It is only supposed to be called from generated protocol code.
  ///
  /// Returns either a `List<dynamic>` (for List, Sets, and Maps with
  /// non-String keys) or a `Map<String, dynamic>` in case the input was
  /// a `Map<String, …>`.
  Object? mapContainerToJson(Object obj) {
    if (obj is! Iterable && obj is! Map) {
      throw ArgumentError.value(
        obj,
        'obj',
        'The object to serialize should be of type List, Map, or Set',
      );
    }

    dynamic mapIfNeeded(Object? obj) {
      return switch (obj) {
        Record record => mapRecordToJson(record),
        Iterable iterable => mapContainerToJson(iterable),
        Map map => mapContainerToJson(map),
        Object? value => value,
      };
    }

    switch (obj) {
      case Map<String, dynamic>():
        return {
          for (var entry in obj.entries) entry.key: mapIfNeeded(entry.value),
        };
      case Map():
        return [
          for (var entry in obj.entries)
            {
              'k': mapIfNeeded(entry.key),
              'v': mapIfNeeded(entry.value),
            },
        ];

      case Iterable():
        return [
          for (var e in obj) mapIfNeeded(e),
        ];
    }

    return obj;
  }
}
