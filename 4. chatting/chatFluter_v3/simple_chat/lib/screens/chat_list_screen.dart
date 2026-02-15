import 'package:flutter/material.dart';

class ChatListScreen extends StatelessWidget {
  final List<int> onlineUsers;
  final int myId;
  final int? activeUser;
  final Function(int) onSelectUser;

  const ChatListScreen({
    super.key,
    required this.onlineUsers,
    required this.myId,
    required this.activeUser,
    required this.onSelectUser,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 200,
      color: Colors.grey[200],
      child: ListView(
        children: onlineUsers.where((id) => id != myId).map((id) {
          return ListTile(
            title: Text('User $id'),
            selected: id == activeUser,
            onTap: () => onSelectUser(id),
          );
        }).toList(),
      ),
    );
  }
}
