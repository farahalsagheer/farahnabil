import 'package:flutter/material.dart';
import '../navigation/azzam_manager.dart';
import '../utils/clsCustomBtn.dart';
import '../utils/clsmodels.dart';
import 'HomePages.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('تسجيل الدخول - نظام الطالب'),
        backgroundColor: Colors.green[700],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const TextField(
              decoration: InputDecoration(
                labelText: 'رقم الطالب', 
                prefixIcon: Icon(Icons.person)
              ),
            ),
            const SizedBox(height: 16),
            const TextField(
              decoration: InputDecoration(
                labelText: 'كلمة المرور', 
                prefixIcon: Icon(Icons.lock)
              ), 
              obscureText: true,
            ),
            const SizedBox(height: 30),
            CustomButton(
              text: 'تسجيل الدخول', 
              onPressed: _login,
              color: Colors.green[700],
            ),
          ],
        ),
      ),
    );
  }

  void _login() {
    final student = StudentModel(
      name: 'عزام محمد', 
      id: '442100001',
      major: 'هندسة البرمجيات',
      level: 'السنة الثالثة',
      gpa: 4.8
    );
    AzzamRouter.navigateAndRemoveUntil(
      const HomePage(), 
      arguments: {'student': student.toMap()}
    );
  }
}