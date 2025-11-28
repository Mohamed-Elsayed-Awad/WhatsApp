import 'package:flutter/material.dart';

class CustomIcon extends StatelessWidget {
  const CustomIcon({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 52,
      height: 52,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
            padding: EdgeInsets.all(12),
            backgroundColor: Color(0xff168C4B),
            shape: CircleBorder()),
        onPressed: () {},
        child: Image.asset(
          "assets/imgs/icons/Mic.png",
          scale: 6,
        ),
      ),
    );
  }
}
