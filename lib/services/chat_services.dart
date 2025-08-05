import 'package:japx/japx.dart';
import 'package:myworks/services/api_services.dart';

import '../models/chat/chat_contact.dart';
import '../models/chat/chat_message.dart';

class ChatService {
  static Future<List<ChatContact>> getChatContacts() async {
    final response = await ApiService.get(
      '/chat/chat-messages/queries/contact-users',
      requiresAuth: true,
    );

    if (response.error != null) throw Exception(response.error);
    
    final parsed = Japx.decode(response.data!);
    final List<dynamic> data = parsed['data'];

    return data.map((contact) {
      final attributes = contact['attributes'] as Map<String, dynamic>;
      return ChatContact(
        id: contact['id'].toString(),
        name: attributes['name'],
        photoUrl: attributes['profile_photo_url'],
        lastActive: attributes['last_active_at'] ?? 'Offline',
      );
    }).toList();
  }

  static Future<List<ChatMessage>> getChatMessages(int userId, int contactId) async {
    final response = await ApiService.get(
      '/chat/chat-messages/queries/chat-between-users/$userId/$contactId',
      requiresAuth: true,
    );

    if (response.error != null) throw Exception(response.error);
    
    final parsed = Japx.decode(response.data!);
    final List<dynamic> messages = parsed['data'];

    return messages.map((msg) {
      final attributes = msg['attributes'] as Map<String, dynamic>;
      return ChatMessage(
        id: msg['id'].toString(),
        senderId: attributes['sender_id'].toString(),
        message: attributes['message'],
        sentAt: DateTime.parse(attributes['sent_at']),
      );
    }).toList();
  }
}