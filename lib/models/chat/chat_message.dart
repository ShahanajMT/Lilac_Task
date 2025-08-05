class ChatMessage {
  final String id;
  final String senderId;
  final String message;
  final DateTime sentAt;

  ChatMessage({
    required this.id,
    required this.senderId,
    required this.message,
    required this.sentAt,
  });
}