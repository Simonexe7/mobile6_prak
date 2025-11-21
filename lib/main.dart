import 'package:flutter/material.dart';
import 'package:prak_mobile/screen/Homepage.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Katalog Wisata",
      home: Homepage(),
      debugShowCheckedModeBanner: false,
    );
  }
}