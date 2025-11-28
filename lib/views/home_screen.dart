import 'package:flutter/material.dart';
import 'package:whatsapp/widgets/chat_bubbles.dart';
import 'package:whatsapp/widgets/custom_text_field.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      appBar: AppBar(
        backgroundColor: Color(0xff168C4B),
        leading: Image.asset(
          "assets/imgs/icons/Vector.png",
          scale: 6,
        ),
        title: Row(
          children: [
            CircleAvatar(
              radius: 20,
              backgroundImage:
                  AssetImage("assets/imgs/images/profile_image.png"),
            ),
            SizedBox(
              width: 10,
            ),
            Text(
              "John Safwat",
              style: TextStyle(
                  color: Colors.white,
                  fontFamily: "Inter",
                  fontSize: 16,
                  fontWeight: FontWeight.bold),
            ),
          ],
        ),
        actions: [
          Image.asset(
            "assets/imgs/icons/Phone.png",
            scale: 7,
          ),
          SizedBox(
            width: 8,
          ),
          Image.asset(
            "assets/imgs/icons/video.png",
            scale: 7,
          ),
          SizedBox(
            width: 8,
          ),
          Image.asset(
            "assets/imgs/icons/More-vertical.png",
            scale: 7,
          ),
          SizedBox(
            width: 8,
          ),
        ],
      ),
      body: Container(
          width: double.infinity,
          height: double.infinity,
          decoration: BoxDecoration(
            image: DecorationImage(
              fit: BoxFit.cover,
              image: AssetImage(
                "assets/imgs/images/background_pattern.png",
              ),
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: SafeArea(
              child: Column(
                children: [
                  ChatBubbles(),
                  SizedBox(
                    height: 16,
                  ),
                  CustomTextField()
                ],
              ),
            ),
          )),
    );
  }
}
