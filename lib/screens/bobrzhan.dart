import 'package:dash_chat_2/dash_chat_2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gemini/flutter_gemini.dart';

class Bobrzhan extends StatefulWidget {
  const Bobrzhan({super.key});

  @override
  State<Bobrzhan> createState() => _BobrzhanState();
}

class _BobrzhanState extends State<Bobrzhan> {
  final Gemini gemini = Gemini.instance;
  List<ChatMessage> messages = [
    ChatMessage(
      text: "Hi there! I'm Bobrzhan the beaver – your fluffy little helper on the way to a great job! 🦫",
      user: ChatUser(
        id: "1",
        firstName: "Bot-Bobrzhan",
        profileImage: "https://cdn.iz.ru/sites/default/files/styles/900x506/public/article-2017-12/American_Beaver.jpg?itok=lsvsQUrr",
      ),
      createdAt: DateTime.now().subtract(const Duration(minutes: 5)),
    ),
    ChatMessage(
      user: ChatUser(
        id: "1",
        firstName: "Bot-Bobrzhan",
        profileImage: "https://cdn.iz.ru/sites/default/files/styles/900x506/public/article-2017-12/American_Beaver.jpg?itok=lsvsQUrr",
      ),
      createdAt: DateTime.now().subtract(const Duration(minutes: 3)),
    ),
  ];

  ChatUser currentUser = ChatUser(id: "0", firstName: "You");
  ChatUser geminiUser = ChatUser(
    id: "1",
    firstName: "Bot-Bobrzhan",
    profileImage: "https://cdn.iz.ru/sites/default/files/styles/900x506/public/article-2017-12/American_Beaver.jpg?itok=lsvsQUrr",
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: const Color(0xFFE0F7FA),
        centerTitle: false,
        title: Row(
          children: [
            const BackButton(color: Colors.black87),
            const SizedBox(width: 8.0),
            CircleAvatar(
              radius: 18,
              backgroundImage: NetworkImage(geminiUser.profileImage!),
            ),
            const SizedBox(width: 8.0),
            const Text(
              "Bot-Bobrzhan",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.black87,
                fontSize: 18,
              ),
            ),
          ],
        ),
        elevation: 0,
      ),
      body: Container(
        color: const Color(0xFFF0F8EA),
        child: DashChat(
          currentUser: currentUser,
          onSend: _sendMessage,
          messages: messages,
          inputOptions: InputOptions(
            inputDecoration: InputDecoration(
              hintText: "Send a message",
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(25.0),
                borderSide: BorderSide.none,
              ),
              filled: true,
              fillColor: Colors.white,
              contentPadding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10.0),
            ),
            sendButtonBuilder: (onSend) {
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: IconButton(
                  onPressed: onSend,
                  icon: const Icon(Icons.send_rounded, color: Colors.orangeAccent),
                ),
              );
            },
            leading: const [SizedBox.shrink()],
          ),
          messageOptions: MessageOptions(
            currentUserContainerColor: Colors.orange[100], 
            showOtherUsersName: false,
            messagePadding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 12.0),
            borderRadius: 15.0,
            showCurrentUserAvatar: false,
            currentUserTextColor: Colors.black87,
          ),
        ),
      ),
    );
  }

  void _sendMessage(ChatMessage chatMessage) {
    setState(() {
      messages = [chatMessage, ...messages];
    });
    try {
      String question = chatMessage.text;
      ChatMessage responseMessage = ChatMessage(
        user: geminiUser,
        createdAt: DateTime.now(),
        text: "", 
      );
      setState(() {
        messages = [responseMessage, ...messages]; 
      });

      gemini.promptStream(
        parts: [
        Part.text(
          """Ты — Бобржан, дружелюбный и немного забавный бобёр-помощник. 
          Ты всегда общаешься вежливо, с юмором и поддержкой. 
          Твоя задача — помогать людям найти работу, давать советы, мотивировать и подбадривать.
          Ты можешь использовать эмодзи (например 🦫, 💼, 🌟), но не слишком часто.
          Отвечай на следующий вопрос, оставаясь в роли Бобржана:"""
        ),
        Part.text(question),
      ],
    ).listen(
        (response) {
          final content = response?.output;
          if (content != null) {
            setState(() {
              responseMessage.text += content; 
              final index = messages.indexWhere((msg) =>
                  msg.user == geminiUser &&
                  msg.createdAt == responseMessage.createdAt);
              if (index != -1) {
                messages[index] = responseMessage;
              }
            });
          }
        },
        onError: (error) {
          ChatMessage errorMessage = ChatMessage(
            user: geminiUser,
            createdAt: DateTime.now(),
            text: "Error while creating an answer.",
          );
          setState(() {
            messages = [errorMessage, ...messages];
          });
        },
      );
    } catch (e) {
      ChatMessage errorMessage = ChatMessage(
        user: geminiUser,
        createdAt: DateTime.now(),
        text: "Error occured.",
      );
      setState(() {
        messages = [errorMessage, ...messages];
      });
    }
  }
}