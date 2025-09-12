import 'package:flutter/material.dart';
import 'package:moblan_imam/auth/login.dart'; // pastikan import LoginPage

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _HomePageState();
}

class _HomePageState extends State<DashboardPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Dashboard"),
        backgroundColor: Colors.blue[700],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              "Selamat datang di Dashboard",
              style: TextStyle(fontSize: 20),
            ),
          ],
        ),
      ),
    );
  }
}
