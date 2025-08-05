import 'package:flutter/material.dart';
import '../../models/chat/chat_contact.dart';

class ContactCircle extends StatelessWidget {
  final ChatContact contact;
  final VoidCallback onTap;

  const ContactCircle({
    super.key,
    required this.contact,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: GestureDetector(
        onTap: onTap,
        child: Column(
          children: [
            Stack(
              alignment: Alignment.bottomRight,
              children: [
                CircleAvatar(
                  radius: 30,
                  backgroundImage: contact.photoUrl != null
                      ? NetworkImage(contact.photoUrl!)
                      : null,
                  child: contact.photoUrl == null
                      ? const Icon(Icons.person)
                      : null,
                ),
                Container(
                  padding: const EdgeInsets.all(2),
                  decoration: BoxDecoration(
                    color: Colors.green,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(Icons.circle, size: 10, color: Colors.white),
                ),
              ],
            ),
            const SizedBox(height: 5),
            Text(contact.name),
          ],
        ),
      ),
    );
  }
}