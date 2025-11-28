import 'package:flutter/material.dart';
import 'package:whatsapp/widgets/message_bubble.dart';


class ChatBubbles extends StatelessWidget {
  const ChatBubbles({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: SingleChildScrollView(
          physics: BouncingScrollPhysics(),
          reverse: true,
          child: Column(
            children: [
              MessageBubble(
                text: "Hello",
                isSender: true,
              ),
              MessageBubble(text: "Hello !", isSender: false),
              MessageBubble(
                  text:
                      "Hey! Have you ever thought about how random moments can sometimes turn into the best memories? It’s like the universe loves to surprise us when we least expect it!",
                  isSender: true),
              MessageBubble(
                text: "assets/imgs/images/route.jpg",
                isSender: true,
              ),
              MessageBubble(
                  text: "This is great content to learn Flutter",
                  isSender: false),
              MessageBubble(
                text: "Hello",
                isSender: true,
              ),
            ],
          )),
    );
  }
}

