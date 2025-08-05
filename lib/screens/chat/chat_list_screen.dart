// import 'package:flutter/material.dart';
// import 'package:myworks/services/chat_services.dart';

// import '../../models/chat/chat_contact.dart';
// import 'chat_screen.dart';
// import '../../app/routes.dart';

// class ChatListScreen extends StatefulWidget {
//   const ChatListScreen({super.key});

//   @override
//   _ChatListScreenState createState() => _ChatListScreenState();
// }

// class _ChatListScreenState extends State<ChatListScreen> {
//   late Future<List<ChatContact>> _contactsFuture;

//   @override
//   void initState() {
//     super.initState();
//     _contactsFuture = ChatService.getChatContacts();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text('Chats')),
//       body: FutureBuilder<List<ChatContact>>(
//         future: _contactsFuture,
//         builder: (context, snapshot) {
//           if (snapshot.connectionState == ConnectionState.waiting) {
//             return const Center(child: CircularProgressIndicator());
//           } 
          
//           if (snapshot.hasError) {
//             return Center(child: Text('Error: ${snapshot.error}'));
//           }
          
//           if (!snapshot.hasData || snapshot.data!.isEmpty) {
//             return const Center(child: Text('No chats available'));
//           }
          
//           final contacts = snapshot.data!;
//           return ListView.builder(
//             itemCount: contacts.length,
//             itemBuilder: (context, index) => ListTile(
//               leading: CircleAvatar(
//                 backgroundImage: contacts[index].photoUrl != null
//                     ? NetworkImage(contacts[index].photoUrl!)
//                     : null,
//                 child: contacts[index].photoUrl == null
//                     ? const Icon(Icons.person)
//                     : null,
//               ),
//               title: Text(contacts[index].name),
//               subtitle: Text(contacts[index].lastActive),
//               onTap: () => Navigator.pushNamed(
//                 context,
//                 Routes.chatScreen,
//                 arguments: contacts[index].id,
//               ),
//             ),
//           );
//         },
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:myworks/services/chat_services.dart';
import 'package:myworks/widgets/chat/contact_cirecle.dart';
import '../../models/chat/chat_contact.dart';
import '../chat/chat_screen.dart';
import '../../app/routes.dart';

class ChatListScreen extends StatefulWidget {
  const ChatListScreen({super.key});

  @override
  _ChatListScreenState createState() => _ChatListScreenState();
}

class _ChatListScreenState extends State<ChatListScreen> {
  late Future<List<ChatContact>> _contactsFuture;
  final List<ChatContact> _activeNow = [];

  @override
  void initState() {
    super.initState();
    _contactsFuture = ChatService.getChatContacts();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Messages'),
        actions: [
          IconButton(
            icon: const Icon(Icons.more_vert),
            onPressed: () {},
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Active Now',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            const SizedBox(height: 10),
            SizedBox(
              height: 100,
              child: FutureBuilder<List<ChatContact>>(
                future: _contactsFuture,
                builder: (context, snapshot) {
                  if (snapshot.hasData) {
                    final contacts = snapshot.data!;
                    return ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: contacts.length,
                      itemBuilder: (context, index) => ContactCircle(
                        contact: contacts[index],
                        onTap: () => _navigateToChat(context, contacts[index]),
                      ),
                    );
                  }
                  return const Center(child: CircularProgressIndicator());
                },
              ),
            ),
            const SizedBox(height: 20),
            TextField(
              decoration: InputDecoration(
                hintText: 'Search',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: const Icon(Icons.mic),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: BorderSide.none,
                ),
                filled: true,
                fillColor: Colors.grey[200],
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Chat',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            const SizedBox(height: 10),
            Expanded(
              child: FutureBuilder<List<ChatContact>>(
                future: _contactsFuture,
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  } 
                  
                  if (snapshot.hasError) {
                    return Center(child: Text('Error: ${snapshot.error}'));
                  }
                  
                  final contacts = snapshot.data!;
                  return ListView.builder(
                    itemCount: contacts.length,
                    itemBuilder: (context, index) => ListTile(
                      leading: CircleAvatar(
                        radius: 30,
                        backgroundImage: contacts[index].photoUrl != null
                            ? NetworkImage(contacts[index].photoUrl!)
                            : null,
                        child: contacts[index].photoUrl == null
                            ? const Icon(Icons.person)
                            : null,
                      ),
                      title: Text(contacts[index].name),
                      subtitle: Text(contacts[index].lastActive),
                      trailing: const Text('10:00 AM'),
                      onTap: () => _navigateToChat(context, contacts[index]),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _navigateToChat(BuildContext context, ChatContact contact) {
    Navigator.pushNamed(
      context,
      Routes.chatScreen,
      arguments: {
        'contactId': contact.id,
        'contactName': contact.name,
        'contactImage': contact.photoUrl,
      },
    );
  }
}