import 'package:flutter/material.dart';

class ChatDetailPage extends StatelessWidget {
  const ChatDetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: Row(
          children: [
            const CircleAvatar(
              radius: 20,
              backgroundColor: Colors.pinkAccent,
              backgroundImage: AssetImage("assets/images/marina.png"),
            ),
            const SizedBox(width: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text(
                  "Sabila Sayma",
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  "8 members, 5 online",
                  style: TextStyle(color: Colors.black54, fontSize: 13),
                )
              ],
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.call_outlined, color: Colors.black),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.videocam_outlined, color: Colors.black),
            onPressed: () {},
          ),
        ],
      ),

      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                // Left bubble
                const ChatBubble(
                  text: "Have a great working week!!",
                  isMe: false,
                  time: "09:25 AM",
                  avatar: "assets/images/marina.png",
                ),

                const ChatBubble(
                  text: "This is my new 3d design",
                  isMe: false,
                  time: "09:25 AM",
                  avatar: "assets/images/marina.png",
                ),

                // Image bubble
                Align(
                  alignment: Alignment.centerLeft,
                  child: Container(
                    margin: const EdgeInsets.only(left: 50, top: 8, bottom: 4),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.asset(
                        "assets/images/sample_design.png",
                        width: 250,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
                const Padding(
                  padding: EdgeInsets.only(left: 60, bottom: 12),
                  child: Text("09:25 AM",
                      style: TextStyle(color: Colors.black45, fontSize: 12)),
                ),

                // Right bubble
                const ChatBubble(
                  text: "You did your job well!",
                  isMe: true,
                  time: "09:25 AM",
                  avatar: "assets/images/dean.png",
                ),

                // Voice message
                Align(
                  alignment: Alignment.centerLeft,
                  child: Container(
                    margin: const EdgeInsets.only(left: 50, top: 8, bottom: 4),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade100,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.play_circle_fill,
                            color: Colors.deepPurple, size: 28),
                        const SizedBox(width: 8),
                        Container(
                          width: 120,
                          height: 28,
                          color: Colors.transparent,
                          child: CustomPaint(
                            painter: VoiceWavePainter(),
                          ),
                        ),
                        const SizedBox(width: 8),
                        const Text(
                          "00:16",
                          style: TextStyle(fontSize: 12, color: Colors.black54),
                        )
                      ],
                    ),
                  ),
                ),
                const Padding(
                  padding: EdgeInsets.only(left: 60, bottom: 12),
                  child: Text("09:25 AM",
                      style: TextStyle(color: Colors.black45, fontSize: 12)),
                ),

                const ChatBubble(
                  text: "You did your job well!",
                  isMe: true,
                  time: "09:25 AM",
                  avatar: "assets/images/dean.png",
                ),
              ],
            ),
          ),

          // Input bar
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border(top: BorderSide(color: Colors.grey.shade300)),
            ),
            child: Row(
              children: [
                IconButton(
                  icon: const Icon(Icons.attach_file_outlined),
                  onPressed: () {},
                ),
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade100,
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: const TextField(
                      decoration: InputDecoration(
                        hintText: "Write your message",
                        border: InputBorder.none,
                      ),
                    ),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.camera_alt_outlined),
                  onPressed: () {},
                ),
                IconButton(
                  icon: const Icon(Icons.mic_none_outlined),
                  onPressed: () {},
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}

// ====== Chat Bubble ======
class ChatBubble extends StatelessWidget {
  final String text;
  final bool isMe;
  final String time;
  final String avatar;

  const ChatBubble({
    super.key,
    required this.text,
    required this.isMe,
    required this.time,
    required this.avatar,
  });

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
      child: Column(
        crossAxisAlignment:
            isMe ? CrossAxisAlignment.end : CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              if (!isMe)
                CircleAvatar(
                  radius: 16,
                  backgroundColor: Colors.pinkAccent,
                  backgroundImage: AssetImage(avatar),
                ),
              if (!isMe) const SizedBox(width: 6),
              Flexible(
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                  margin: EdgeInsets.only(
                      left: isMe ? 60 : 0, right: isMe ? 0 : 60, top: 6),
                  decoration: BoxDecoration(
                    color: isMe ? const Color(0xFF5C7CFA) : Colors.grey.shade100,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Text(
                    text,
                    style: TextStyle(
                      color: isMe ? Colors.white : Colors.black87,
                      fontSize: 15,
                    ),
                  ),
                ),
              ),
              if (isMe) const SizedBox(width: 6),
              if (isMe)
                CircleAvatar(
                  radius: 16,
                  backgroundColor: Colors.purpleAccent.shade100,
                  backgroundImage: AssetImage(avatar),
                ),
            ],
          ),
          Padding(
            padding: EdgeInsets.only(
                left: isMe ? 0 : 46, right: isMe ? 46 : 0, top: 4),
            child: Text(
              time,
              style: const TextStyle(color: Colors.black45, fontSize: 12),
            ),
          )
        ],
      ),
    );
  }
}

// ====== Fake voice wave painter ======
class VoiceWavePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.deepPurple
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.round;

    final waveHeights = [6, 12, 18, 10, 16, 8, 14, 20, 12, 8, 16, 10];

    final double spacing = size.width / waveHeights.length;

    for (int i = 0; i < waveHeights.length; i++) {
      final x = i * spacing + spacing / 2;
      final y = size.height / 2;
      canvas.drawLine(
        Offset(x, y - waveHeights[i] / 2),
        Offset(x, y + waveHeights[i] / 2),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
