import 'package:flutter/material.dart';
import 'package:kenz_cake/core/color.dart';

class ChatPage extends StatefulWidget {
  const ChatPage({super.key});

  @override
  State<ChatPage> createState() => _ChatPageState();
}

class _Message {
  final String text;
  final bool isUser;

  _Message(this.text, this.isUser);
}

class _ChatPageState extends State<ChatPage> {
  final TextEditingController _controller = TextEditingController();
  final List<_Message> _messages = [];

  final Map<List<String>, String> _responses = {
    ['halo', 'hai', 'pagi', 'siang', 'sore', 'malam']:
        'Hai! Ada yang bisa saya bantu?',
    ['bantuan', 'tolong', 'help']:
        'Tentu, saya di sini untuk membantu. Apa yang bisa saya bantu?',
    ['pesanan', 'order']:
        'Anda dapat melacak status pesanan Anda di bagian "Pesanan Saya".',
    ['pembayaran', 'payment']:
        'Kami menerima berbagai metode pembayaran, termasuk kartu kredit/debit dan e-wallet.',
    ['pengiriman', 'delivery']:
        'Pengiriman kami biasanya memakan waktu 20-30 menit. Anda akan menerima pemberitahuan setelah pesanan Anda dikirim.',
    ['terima kasih', 'makasih']:
        'Sama-sama! Beri tahu saya jika Anda memiliki pertanyaan lain.',
  };

  @override
  void initState() {
    super.initState();
    _messages.add(_Message('Halo! Ada yang bisa saya bantu?', false));
  }

  void _sendMessage() {
    if (_controller.text.isNotEmpty) {
      final userMessage = _controller.text;
      setState(() {
        _messages.add(_Message(userMessage, true));
      });
      _controller.clear();

      Future.delayed(const Duration(seconds: 1), () {
        final botResponse = _getBotResponse(userMessage.toLowerCase());
        setState(() {
          _messages.add(_Message(botResponse, false));
        });
      });
    }
  }

  String _getBotResponse(String message) {
    for (var entry in _responses.entries) {
      for (var keyword in entry.key) {
        if (message.contains(keyword)) {
          return entry.value;
        }
      }
    }
    return 'Maaf, saya tidak mengerti. Bisakah Anda mengulang pertanyaan Anda?';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Layanan Pelanggan'),
        backgroundColor: mainColor,
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(8.0),
              itemCount: _messages.length,
              itemBuilder: (context, index) {
                final message = _messages[index];
                return Align(
                  alignment:
                      message.isUser ? Alignment.centerRight : Alignment.centerLeft,
                  child: Container(
                    margin: const EdgeInsets.symmetric(vertical: 4.0),
                    padding: const EdgeInsets.all(12.0),
                    decoration: BoxDecoration(
                      color: message.isUser ? mainColor : Colors.grey[300],
                      borderRadius: BorderRadius.circular(16.0),
                    ),
                    child: Text(
                      message.text,
                      style: TextStyle(
                          color: message.isUser ? Colors.white : Colors.black),
                    ),
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: InputDecoration(
                      hintText: 'Ketik pesan...',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16.0),
                      ),
                    ),
                    onSubmitted: (_) => _sendMessage(),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.send),
                  onPressed: _sendMessage,
                  color: mainColor,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
