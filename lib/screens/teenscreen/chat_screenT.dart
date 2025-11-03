import 'package:flutter/material.dart';

class ChatScreenT extends StatefulWidget {
  final String companyName;

  const ChatScreenT({super.key, required this.companyName});

  @override
  _ChatScreenState createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreenT> {
  final TextEditingController _controller = TextEditingController();          
  final ScrollController _scrollController = ScrollController();
  List<String> messages = [];

  Widget _getChatLeadingIcon(String companyName) {
    if (companyName == 'Bot-Bobrzhan') {
      return const CircleAvatar(
        backgroundImage: AssetImage('assets/bobrzhan_avatar.png'),
      );
    } else if (companyName == 'Yandex') {
      return const CircleAvatar(
        backgroundColor: Colors.red,
        child: Text('Я', style: TextStyle(color: Colors.white, fontSize: 20)),
      );
    } else if (companyName == 'Wolt') {
      return const CircleAvatar(
        backgroundColor: Colors.blue,
        child: Text('Wolt', style: TextStyle(color: Colors.white)),
      );
    } else if (companyName == 'Qulpynai') {
      return const CircleAvatar(
        backgroundColor: Colors.teal,
        child: Text('Q', style: TextStyle(color: Colors.white)),
      );
    }
    return CircleAvatar(child: Text(companyName[0]));
  }

  void _sendMessage() {
    if (_controller.text.trim().isNotEmpty) {
      setState(() {
        messages.add(_controller.text.trim());
        _controller.clear();
      });
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      });
    }
  }

  Widget _buildMessage(String message, bool isMe) {
    return Align(
      alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10.0),
        margin: const EdgeInsets.symmetric(vertical: 4.0, horizontal: 8.0),
        decoration: BoxDecoration(
          color: isMe ? Colors.blue.shade100 : Colors.grey.shade300,
          borderRadius: BorderRadius.circular(8.0),
        ),
        child: Text(
          message,
          style: const TextStyle(color: Colors.black),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            _getChatLeadingIcon(widget.companyName),
            const SizedBox(width: 8.0),
            Text('Chat with ${widget.companyName}'),
          ],
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              controller: _scrollController,
              itemCount: messages.length,
              itemBuilder: (context, index) {
                bool isMe = index % 2 != 0;
                return _buildMessage(messages[index], isMe);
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
                      hintText: 'Type a message...',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(25.0),
                        borderSide: BorderSide(color: Colors.grey.shade400),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(25.0),
                        borderSide: BorderSide(color: Colors.blue),
                      ),
                      contentPadding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
                    ),
                    onSubmitted: (_) => _sendMessage(),
                  ),
                ),
                const SizedBox(width: 8.0),
                CircleAvatar(
                  backgroundColor: Colors.blue,
                  radius: 25,
                  child: IconButton(
                    icon: const Icon(Icons.send, color: Colors.white),
                    onPressed: _sendMessage,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}