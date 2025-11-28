import 'package:flutter/material.dart';
import 'package:whatsapp/views/home_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
          brightness: Brightness.dark,
          scaffoldBackgroundColor: Color(0xff181818)),
      debugShowCheckedModeBanner: false,
      home: HomeScreen(),
    );
  }
}
