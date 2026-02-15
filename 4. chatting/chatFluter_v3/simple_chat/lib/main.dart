import 'package:flutter/material.dart';
import 'screens/chat_list_screen.dart';
import 'screens/chat_detail_screen.dart';
import 'services/websocket_service.dart';

void main() {
  runApp(const MyApp());
}

/// Root widget of the app
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'Single Chat',
      debugShowCheckedModeBanner: false,
      home: ChatPage(), // Main chat page
    );
  }
}







/// Main chat page holding both user list and chat panel
class ChatPage extends StatefulWidget {
  const ChatPage({super.key});

  @override
  State<ChatPage> createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {
  final WebSocketService wsService = WebSocketService(); // WebSocket handler
  int? myId; // Current user's ID
  int? activeUser; // ID of the user currently chatting with
  List<int> onlineUsers = []; // List of online users
  Map<int, List<String>> messages = {}; // Chat history per user
  final TextEditingController _msgController = TextEditingController(); // Input field controller

  @override
  void initState() {
    super.initState();
    // Set callback to handle incoming messages
    wsService.onMessage = _handleMessage;
    // Connect to WebSocket server
    wsService.connect('ws://localhost:3000');
  }

  /// Handles incoming messages from WebSocket
  void _handleMessage(Map<String, dynamic> msg) {
    setState(() {
      switch (msg['type']) {
        case 'welcome':
          myId = msg['id'];
          onlineUsers = List<int>.from(msg['users']);
          messages[myId!] = ['[system] Welcome, User $myId!'];
          break;
        case 'users':
          onlineUsers = List<int>.from(msg['users']);
          break;
        case 'chat':
          // Add incoming message
          messages[msg['from']] ??= [];
          messages[msg['from']]!.add('User ${msg['from']}: ${msg['text']}');
          // Auto-select user if no active chat
          if (activeUser == null) activeUser = msg['from'];
          break;
        case 'sent':
          // Add sent message to local chat history
          messages[msg['to']] ??= [];
          messages[msg['to']]!.add('You → User ${msg['to']}: ${msg['text']}');
          break;
        case 'error':
          messages[activeUser ?? myId!] ??= [];
          messages[activeUser ?? myId!]!
              .add('[error] ${msg['message']}');
          break;
      }
    });
  }

  /// Sends a message to the active user
  void _sendMessage() {
    if (activeUser == null) return;
    final text = _msgController.text.trim();
    if (text.isEmpty) return;
    wsService.send({'type': 'chat', 'to': activeUser, 'text': text});
    _msgController.clear(); // Clear input after sending
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Single Chat - Your ID: ${myId ?? "..."}'),
      ),
      body: Row(
        children: [
          /// User list (sidebar)
          ChatListScreen(
            onlineUsers: onlineUsers,
            myId: myId ?? 0,
            activeUser: activeUser,
            onSelectUser: (id) => setState(() {
              activeUser = id;
            }),
          ),

          /// Chat panel (messages + input)
          ChatDetailScreen(
            messages: messages[activeUser] ?? ['[system] Select a user to chat'],
            controller: _msgController,
            onSend: _sendMessage,
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    wsService.close(); // Close WebSocket when page is disposed
    super.dispose();
  }
}
