import 'dart:convert';
import 'dart:html' as html; // for WebSocket in Flutter Web
import 'package:flutter/material.dart';

class ChatPage extends StatefulWidget {
  const ChatPage({super.key});

  @override
  State<ChatPage> createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {
  late html.WebSocket ws;
  int? myId;
  int? activeUser;
  List<int> onlineUsers = [];
  Map<int, List<String>> messages = {};

  final TextEditingController _msgController = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _connectWebSocket();
  }

  void _connectWebSocket() {
    ws = html.WebSocket('ws://localhost:3000');

    ws.onOpen.listen((event) {
      print('✅ Connected to server');
    });

    ws.onMessage.listen((event) {
      final msg = json.decode(event.data);
      switch (msg['type']) {
        case 'welcome':
          setState(() {
            myId = msg['id'];
            onlineUsers = List<int>.from(msg['users']);
            messages[myId!] = ['[system] Welcome, User $myId!'];
          });
          break;

        case 'users':
          setState(() {
            onlineUsers = List<int>.from(msg['users']);
          });
          break;

        case 'chat':
          setState(() {
            messages[msg['from']] ??= [];
            messages[msg['from']]!.add('User ${msg['from']}: ${msg['text']}');
            if (activeUser == null) activeUser = msg['from'];
          });
          _scrollToBottom();
          break;

        case 'sent':
          setState(() {
            messages[msg['to']] ??= [];
            messages[msg['to']]!.add('You → User ${msg['to']}: ${msg['text']}');
          });
          _scrollToBottom();
          break;

        case 'error':
          setState(() {
            messages[activeUser ?? myId!] ??= [];
            messages[activeUser ?? myId!]!.add('[error] ${msg['message']}');
          });
          _scrollToBottom();
          break;
      }
    });

    ws.onClose.listen((event) {
      print('❌ Disconnected from server');
    });

    ws.onError.listen((event) {
      print('❌ WebSocket error');
    });
  }

  void _sendMessage() {
    if (activeUser == null) return;
    final text = _msgController.text.trim();
    if (text.isEmpty) return;

    ws.send(json.encode({'type': 'chat', 'to': activeUser, 'text': text}));
    _msgController.clear();
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _scrollController.jumpTo(_scrollController.position.maxScrollExtent);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('WebSocket Chat - ID: $myId')),
      body: Row(
        children: [
          // Left panel: user list
          Container(
            width: 120,
            color: Colors.grey[200],
            child: ListView(
              children: onlineUsers
                  .where((id) => id != myId)
                  .map(
                    (id) => ListTile(
                      title: Text('User $id'),
                      selected: id == activeUser,
                      onTap: () => setState(() {
                        activeUser = id;
                      }),
                    ),
                  )
                  .toList(),
            ),
          ),
          // Right panel: chat messages
          Expanded(
            child: Column(
              children: [
                Expanded(
                  child: ListView(
                    controller: _scrollController,
                    padding: const EdgeInsets.all(8),
                    children: (messages[activeUser] ?? [])
                        .map((msg) => Text(msg))
                        .toList(),
                  ),
                ),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _msgController,
                        onSubmitted: (_) => _sendMessage(),
                        decoration: const InputDecoration(
                          hintText: 'Type a message',
                        ),
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.send),
                      onPressed: _sendMessage,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
