import 'package:flutter/material.dart';
import 'navigation/azzam_manager.dart';
import 'paiges/loginpaiges.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'نظام المهندس - عزام',
      navigatorKey: AzzamRouter.navigatorKey,
      home: const LoginPage(),
      theme: ThemeData(primarySwatch: Colors.green),
      debugShowCheckedModeBanner: false,
    );
  }
}
