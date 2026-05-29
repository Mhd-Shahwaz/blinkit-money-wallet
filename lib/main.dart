import 'package:flutter/material.dart';
import 'package:shahwaz/features/screen_1/view/screen_1.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Shahwaz',
      home: const Screen1(),
    );
  }
}
