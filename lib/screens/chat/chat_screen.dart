// import 'package:flutter/material.dart';
// import 'package:myworks/services/chat_services.dart';
// import '../../models/chat/chat_message.dart';
// import '../../widgets/chat/message_bubble.dart';

// class ChatScreen extends StatefulWidget {
//   const ChatScreen({super.key});

//   @override
//   _ChatScreenState createState() => _ChatScreenState();
// }

// class _ChatScreenState extends State<ChatScreen> {
//   late Future<List<ChatMessage>> _messagesFuture;
//   late String _contactId;

//   @override
//   void didChangeDependencies() {
//     super.didChangeDependencies();
//     _contactId = ModalRoute.of(context)!.settings.arguments as String;
//     _messagesFuture = ChatService.getChatMessages(55, int.parse(_contactId));
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text('Chat')),
//       body: FutureBuilder<List<ChatMessage>>(
//         future: _messagesFuture,
//         builder: (context, snapshot) {
//           if (snapshot.connectionState == ConnectionState.waiting) {
//             return const Center(child: CircularProgressIndicator());
//           } 
          
//           if (snapshot.hasError) {
//             return Center(child: Text('Error: ${snapshot.error}'));
//           }
          
//           if (!snapshot.hasData || snapshot.data!.isEmpty) {
//             return const Center(child: Text('No messages yet'));
//           }
          
//           final messages = snapshot.data!;
//           return ListView.builder(
//             reverse: true,
//             itemCount: messages.length,
//             itemBuilder: (context, index) => MessageBubble(
//               message: messages[index],
//               isMe: messages[index].senderId == '55',
//             ),
//           );
//         },
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:myworks/services/chat_services.dart';
import 'package:myworks/widgets/chat/message_bubble.dart';

import '../../models/chat/chat_message.dart';

import '../../widgets/chat/message_input.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  _ChatScreenState createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  late Future<List<ChatMessage>> _messagesFuture;
  late String _contactId;
  late String _contactName;
  late String? _contactImage;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final args = ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;
    _contactId = args['contactId'];
    _contactName = args['contactName'];
    _contactImage = args['contactImage'];
    _messagesFuture = ChatService.getChatMessages(55, int.parse(_contactId));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        title: Row(
          children: [
            CircleAvatar(
              backgroundImage: _contactImage != null
                  ? NetworkImage(_contactImage!)
                  : null,
              child: _contactImage == null
                  ? const Icon(Icons.person)
                  : null,
            ),
            const SizedBox(width: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(_contactName),
                const Text(
                  'Online',
                  style: TextStyle(fontSize: 12, color: Colors.green),
                ),
              ],
            ),
          ],
        ),
        actions: [
          IconButton(icon: const Icon(Icons.call), onPressed: () {}),
          IconButton(icon: const Icon(Icons.videocam), onPressed: () {}),
          IconButton(icon: const Icon(Icons.more_vert), onPressed: () {}),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: FutureBuilder<List<ChatMessage>>(
              future: _messagesFuture,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                } 
                
                if (snapshot.hasError) {
                  return Center(child: Text('Error: ${snapshot.error}'));
                }
                
                if (!snapshot.hasData || snapshot.data!.isEmpty) {
                  return const Center(child: Text('No messages yet'));
                }
                
                final messages = snapshot.data!;
                return ListView.builder(
                  reverse: true,
                  itemCount: messages.length,
                  itemBuilder: (context, index) {
                    return MessageBubble(message: messages[index], isMe: messages[index].senderId == '55');
                  },
                  // itemBuilder: (context, index) => ChatBubble(
                  //   message: messages[index],
                  //   isMe: messages[index].senderId == '55',
                  // ),
                );
              },
            ),
          ),
          const MessageInput(),
        ],
      ),
    );
  }
}