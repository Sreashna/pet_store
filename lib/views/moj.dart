import 'package:flutter/material.dart';

class ChatScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("XChat"),
        backgroundColor: Colors.blue,
        elevation: 0,
        actions: [
          IconButton(
            icon: Icon(Icons.search),
            onPressed: () {},
          ),
        ],
      ),
      body: Column(
        children: [
          // Moji Avatars
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                AvatarWidget('Lion'),
                AvatarWidget('Fox'),
                AvatarWidget('Rhino'),
                AvatarWidget('Rabbit'),
              ],
            ),
          ),
          // Chat messages
          Expanded(
            child: ListView(
              children: [
                MessageBubble(
                  message: "Can you help me with my landing page?",
                  time: "08:21",
                  isSender: true,
                ),
                MessageBubble(
                  message: "Wait, I'll send the video link.",
                  time: "09:22",
                  isSender: false,
                ),
                MessageBubble(
                  message: "I think this will help you.",
                  time: "09:24",
                  isSender: true,
                ),
              ],
            ),
          ),
          // Input area
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                IconButton(
                  icon: Icon(Icons.attach_file),
                  onPressed: () {},
                ),
                Expanded(
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: "Type your message...",
                      border: InputBorder.none,
                    ),
                  ),
                ),
                IconButton(
                  icon: Icon(Icons.send),
                  onPressed: () {},
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class AvatarWidget extends StatelessWidget {
  final String avatarName;

  AvatarWidget(this.avatarName);

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: 30,
      backgroundColor: Colors.blue,
      child: Text(
        avatarName[0], // Using the first letter of the avatar name
        style: TextStyle(fontSize: 24, color: Colors.white),
      ),
    );
  }
}

class MessageBubble extends StatelessWidget {
  final String message;
  final String time;
  final bool isSender;

  MessageBubble({
    required this.message,
    required this.time,
    required this.isSender,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Align(
        alignment: isSender ? Alignment.centerRight : Alignment.centerLeft,
        child: Container(
          padding: EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: isSender ? Colors.blue : Colors.grey.shade200,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                message,
                style: TextStyle(color: isSender ? Colors.white : Colors.black),
              ),
              Text(
                time,
                style: TextStyle(color: isSender ? Colors.white70 : Colors.black54),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
