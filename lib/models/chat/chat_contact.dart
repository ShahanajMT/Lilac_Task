class ChatContact {
  final String id;
  final String name;
  final String? photoUrl;
  final String lastActive;

  ChatContact({
    required this.id,
    required this.name,
    this.photoUrl,
    required this.lastActive,
  });
}