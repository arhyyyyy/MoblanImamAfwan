import 'package:flutter/material.dart';
import 'package:moblan_imam/auth/login.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Arhy",
      home: Scaffold(appBar: AppBar(), body: LoginPage()),
    );
  }
}
