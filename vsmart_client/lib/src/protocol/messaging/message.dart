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
import 'package:serverpod_client/serverpod_client.dart' as _isc;

abstract class Message
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Message._({
    this.id,
    required this.conversationId,
    required this.senderId,
    required this.recipientType,
    required this.content,
    required this.createdAt,
  });

  factory Message({
    int? id,
    required int conversationId,
    required int senderId,
    required String recipientType,
    required String content,
    required DateTime createdAt,
  }) = _MessageImpl;

  factory Message.fromJson(Map<String, dynamic> jsonSerialization) {
    return Message(
      id: jsonSerialization['id'] as int?,
      conversationId: jsonSerialization['conversationId'] as int,
      senderId: jsonSerialization['senderId'] as int,
      recipientType: jsonSerialization['recipientType'] as String,
      content: jsonSerialization['content'] as String,
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int conversationId;

  int senderId;

  String recipientType;

  String content;

  DateTime createdAt;

  /// Returns a shallow copy of this [Message]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Message copyWith({
    int? id,
    int? conversationId,
    int? senderId,
    String? recipientType,
    String? content,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Message',
      if (id != null) 'id': id,
      'conversationId': conversationId,
      'senderId': senderId,
      'recipientType': recipientType,
      'content': content,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Message',
      if (id != null) 'id': id,
      'conversationId': conversationId,
      'senderId': senderId,
      'recipientType': recipientType,
      'content': content,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _MessageImpl extends Message {
  _MessageImpl({
    int? id,
    required int conversationId,
    required int senderId,
    required String recipientType,
    required String content,
    required DateTime createdAt,
  }) : super._(
         id: id,
         conversationId: conversationId,
         senderId: senderId,
         recipientType: recipientType,
         content: content,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [Message]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Message copyWith({
    Object? id = _Undefined,
    int? conversationId,
    int? senderId,
    String? recipientType,
    String? content,
    DateTime? createdAt,
  }) {
    return Message(
      id: id is int? ? id : this.id,
      conversationId: conversationId ?? this.conversationId,
      senderId: senderId ?? this.senderId,
      recipientType: recipientType ?? this.recipientType,
      content: content ?? this.content,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
