import 'package:dermafaith_app/screens/homescreen.dart';
import 'package:dermafaith_app/screens/navigationScreen.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
        return MaterialApp(
      title: 'Dermafaith',
      debugShowCheckedModeBanner: false, 
      
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Amarna.ttf'
      ),
      home: const DermafaithNavigationBar(),
    );

  }
}
