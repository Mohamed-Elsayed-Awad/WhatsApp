import 'package:flutter/material.dart';

class MessageBubble extends StatelessWidget {
  final String text;
  final bool isSender;

  const MessageBubble({
    super.key,
    required this.isSender,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      child: Align(
        alignment: isSender ? Alignment.centerLeft : Alignment.centerRight,
        child: Container(
          constraints: BoxConstraints(maxWidth: 268),
          padding: EdgeInsets.all(4),
          decoration: BoxDecoration(
            borderRadius: isSender
                ? BorderRadius.only(
                    topRight: Radius.circular(16),
                    bottomLeft: Radius.circular(16),
                    bottomRight: Radius.circular(16))
                : BorderRadius.only(
                    topLeft: Radius.circular(16),
                    bottomLeft: Radius.circular(16),
                    bottomRight: Radius.circular(16)),
            color: isSender ? Color(0xff168C4B) : Color(0xff232D36),
          ),
          child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: isImage(text)
                  ? Container(
                      constraints: BoxConstraints(
                        maxWidth: 250,
                        maxHeight: 180,
                      ),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        image: DecorationImage(
                          fit: BoxFit.cover,
                          image: AssetImage(text),
                        ),
                      ),
                    )
                  : Text(
                      text,
                      style:
                          TextStyle(fontWeight: FontWeight.w500, fontSize: 16),
                    )),
        ),
      ),
    );
  }
}

bool isImage(String text) {
  if (text.contains("assets/imgs/images/")) {
    return true;
  }
  return false;
}
