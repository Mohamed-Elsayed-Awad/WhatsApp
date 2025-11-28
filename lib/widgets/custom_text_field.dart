import 'package:flutter/material.dart';
import 'package:whatsapp/widgets/custom_icon.dart';

class CustomTextField extends StatelessWidget {
  const CustomTextField({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(right: 12.0),
            child: TextFormField(
              cursorColor: Colors.white,
              decoration: InputDecoration(
                errorBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(50),
                    borderSide:
                        BorderSide(color: Color(0xff168C4B), width: 1.5)),
                focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(50),
                    borderSide:
                        BorderSide(color: Color(0xff168C4B), width: 1.5)),
                enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(50),
                    borderSide:
                        BorderSide(color: Color(0xff168C4B), width: 1.5)),
                contentPadding: EdgeInsets.only(top: 12),
                hintText: "Type a message",
                hintStyle: TextStyle(
                  color: Colors.white,
                ),
                prefixIcon: Padding(
                  padding: const EdgeInsets.only(left: 4.0),
                  child: Image.asset(
                    "assets/imgs/icons/Camera.png",
                    scale: 6,
                  ),
                ),
                suffixIcon: Padding(
                  padding: const EdgeInsets.only(right: 4.0),
                  child: Image.asset(
                    "assets/imgs/icons/Send.png",
                    scale: 6,
                  ),
                ),
              ),
            ),
          ),
        ),
        CustomIcon()
      ],
    );
  }
}
