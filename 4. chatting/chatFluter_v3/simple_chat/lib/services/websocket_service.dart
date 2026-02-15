import 'dart:convert';
import 'dart:html'; // Flutter Web

typedef OnMessageCallback = void Function(Map<String, dynamic> msg);

class WebSocketService {
  late WebSocket ws;
  OnMessageCallback? onMessage;

  void connect(String url) {
    ws = WebSocket(url);

    ws.onOpen.listen((event) {
      print("✅ Connected to $url");
    });

    ws.onMessage.listen((event) {
      final msg = json.decode(event.data);
      if (onMessage != null) onMessage!(msg);
    });

    ws.onClose.listen((event) {
      print("❌ Disconnected");
    });

    ws.onError.listen((event) {
      print("❌ WebSocket error");
    });
  }

  void send(Map<String, dynamic> msg) {
    ws.send(json.encode(msg));
  }

  void close() {
    ws.close();
  }
}
