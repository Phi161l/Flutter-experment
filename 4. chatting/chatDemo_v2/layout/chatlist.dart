import 'package:flutter/material.dart';

void main() {
  runApp(const ChatApp());
}

class ChatApp extends StatelessWidget {
  const ChatApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const ChatListPage(),
    );
  }
}

class ChatListPage extends StatelessWidget {
  const ChatListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF5CA5FF), // blue header bg
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: const [
                  Icon(Icons.search, color: Colors.white, size: 28),
                ],
              ),
            ),

            // Stories
            SizedBox(
              height: 110,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                children: const [
                  StoryWidget(
                    name: "My status",
                    avatar: "assets/images/me.png",
                    borderColor: Colors.white,
                  ),
                  StoryWidget(
                    name: "Adil",
                    avatar: "assets/images/adil.png",
                    borderColor: Colors.orange,
                  ),
                  StoryWidget(
                    name: "Marina",
                    avatar: "assets/images/marina.png",
                    borderColor: Colors.pinkAccent,
                  ),
                  StoryWidget(
                    name: "Dean",
                    avatar: "assets/images/dean.png",
                    borderColor: Colors.lightBlueAccent,
                  ),
                  StoryWidget(
                    name: "Max",
                    avatar: "assets/images/max.png",
                    borderColor: Colors.teal,
                  ),
                ],
              ),
            ),

            // White rounded container with chat list
            Expanded(
              child: Container(
                width: double.infinity,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(28),
                    topRight: Radius.circular(28),
                  ),
                ),
                child: ListView(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  children: const [
                    ChatItem(
                      name: "Alex Linderson",
                      message: "How are you today?",
                      time: "2 min ago",
                      avatar: "assets/images/adil.png",
                      bgColor: Color(0xFFB2F2BB),
                      online: true,
                    ),
                    ChatItem(
                      name: "Team Align",
                      message: "Don’t miss to attend the meeting.",
                      time: "2 min ago",
                      avatar: "assets/images/group.png",
                      bgColor: Color(0xFFD0EBFF),
                      unreadCount: 4,
                    ),
                    ChatItem(
                      name: "John Ahraham",
                      message: "Hey! Can you join the meeting?",
                      time: "2 min ago",
                      avatar: "assets/images/adil.png",
                      bgColor: Color(0xFFFFE066),
                    ),
                    ChatItem(
                      name: "Sabila Sayma",
                      message: "How are you today?",
                      time: "2 min ago",
                      avatar: "assets/images/marina.png",
                      bgColor: Color(0xFFFFC9C9),
                    ),
                    ChatItem(
                      name: "John Borino",
                      message: "Have a good day 🌸",
                      time: "2 min ago",
                      avatar: "assets/images/dean.png",
                      bgColor: Color(0xFFD0EBFF),
                      online: true,
                    ),
                    ChatItem(
                      name: "Angel Dayna",
                      message: "How are you today?",
                      time: "2 min ago",
                      avatar: "assets/images/max.png",
                      bgColor: Color(0xFFB2F2BB),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ===== WIDGETS =====

class StoryWidget extends StatelessWidget {
  final String name;
  final String avatar;
  final Color borderColor;

  const StoryWidget({
    super.key,
    required this.name,
    required this.avatar,
    required this.borderColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(right: 16),
      child: Column(
        children: [
          CircleAvatar(
            radius: 30,
            backgroundColor: borderColor,
            child: CircleAvatar(
              radius: 28,
              backgroundImage: AssetImage(avatar),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            name,
            style: const TextStyle(color: Colors.white, fontSize: 13),
          )
        ],
      ),
    );
  }
}

class ChatItem extends StatelessWidget {
  final String name;
  final String message;
  final String time;
  final String avatar;
  final Color bgColor;
  final bool online;
  final int? unreadCount;

  const ChatItem({
    super.key,
    required this.name,
    required this.message,
    required this.time,
    required this.avatar,
    required this.bgColor,
    this.online = false,
    this.unreadCount,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Stack(
        children: [
          CircleAvatar(
            radius: 28,
            backgroundColor: bgColor,
            backgroundImage: AssetImage(avatar),
          ),
          if (online)
            Positioned(
              bottom: 4,
              right: 2,
              child: Container(
                width: 10,
                height: 10,
                decoration: const BoxDecoration(
                  color: Colors.green,
                  shape: BoxShape.circle,
                ),
              ),
            ),
        ],
      ),
      title: Text(
        name,
        style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
      ),
      subtitle: Text(
        message,
        style: const TextStyle(color: Colors.black54, fontSize: 14),
      ),
      trailing: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            time,
            style: const TextStyle(color: Colors.black45, fontSize: 12),
          ),
          if (unreadCount != null)
            Container(
              margin: const EdgeInsets.only(top: 4),
              padding: const EdgeInsets.all(6),
              decoration: const BoxDecoration(
                color: Color(0xFF5C7CFA),
                shape: BoxShape.circle,
              ),
              child: Text(
                unreadCount.toString(),
                style: const TextStyle(color: Colors.white, fontSize: 12),
              ),
            )
        ],
      ),
    );
  }
}
