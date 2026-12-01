import 'package:serverpod/serverpod.dart' hide Message;
import 'package:serverpod_auth_idp_server/core.dart';

import '../generated/protocol.dart';

class MessagingEndpoint extends Endpoint {
  Future<Conversation> getOrCreateConversation(
    Session session, {
    required int tutorId,
  }) async {
    final user = await _authenticatedUser(session);
    final relation = await TutorRelation.db.findFirstRow(
      session,
      where: (t) =>
          t.tutorId.equals(tutorId) &
          t.userId.equals(user.id!) &
          t.status.equals('active'),
    );
    if (relation == null || !relation.canMessage) {
      throw Exception('Messagerie interdite');
    }

    final existing = await Conversation.db.findFirstRow(
      session,
      where: (t) => t.userId.equals(user.id!) & t.tutorId.equals(tutorId),
    );
    if (existing != null) return existing;

    return Conversation.db.insertRow(
      session,
      Conversation(
        userId: user.id!,
        tutorId: tutorId,
        status: 'active',
        createdAt: DateTime.now().toUtc(),
      ),
    );
  }

  Future<Message> sendMessage(
    Session session, {
    required int conversationId,
    required String recipientType,
    required String content,
  }) async {
    if (recipientType != 'user' && recipientType != 'ai') {
      throw Exception('Type de destinataire invalide');
    }
    if (content.isEmpty || content.length > 4000) {
      throw Exception('Contenu du message invalide');
    }

    final sender = await _authenticatedUser(session);
    final conversation = await Conversation.db.findById(
      session,
      conversationId,
    );
    if (conversation == null || conversation.status != 'active') {
      throw Exception('Conversation introuvable');
    }
    if (conversation.userId != sender.id && conversation.tutorId != sender.id) {
      throw Exception('Accès à la conversation interdit');
    }

    if (conversation.tutorId == sender.id) {
      final relation = await TutorRelation.db.findFirstRow(
        session,
        where: (t) =>
            t.tutorId.equals(conversation.tutorId) &
            t.userId.equals(conversation.userId) &
            t.status.equals('active'),
      );
      if (relation == null || !relation.canMessage) {
        throw Exception('Permission de messagerie révoquée');
      }
    }

    if (recipientType == 'ai' && conversation.userId != sender.id) {
      throw Exception(
        'Seule la personne suivie peut adresser un message à l’IA',
      );
    }

    return Message.db.insertRow(
      session,
      Message(
        conversationId: conversationId,
        senderId: sender.id!,
        recipientType: recipientType,
        content: content,
        createdAt: DateTime.now().toUtc(),
      ),
    );
  }

  Future<List<Message>> getMessages(
    Session session, {
    required int conversationId,
    int limit = 100,
  }) async {
    final user = await _authenticatedUser(session);
    final conversation = await Conversation.db.findById(
      session,
      conversationId,
    );
    if (conversation == null) {
      throw Exception('Conversation introuvable');
    }
    if (conversation.userId != user.id && conversation.tutorId != user.id) {
      throw Exception('Accès à la conversation interdit');
    }

    final messages = await Message.db.find(
      session,
      where: (t) => t.conversationId.equals(conversationId),
      orderBy: (t) => t.createdAt.desc(),
      limit: limit,
    );
    return messages.where((message) => message.recipientType != 'ai').toList();
  }

  Future<User> _authenticatedUser(Session session) async {
    final authUserId = session.authenticated?.authUserId;
    if (authUserId == null) {
      throw Exception('Utilisateur non authentifié');
    }
    final user = await User.db.findFirstRow(
      session,
      where: (t) => t.authUserId.equals(authUserId),
    );
    if (user == null) {
      throw Exception('Profil métier introuvable');
    }
    return user;
  }
}
