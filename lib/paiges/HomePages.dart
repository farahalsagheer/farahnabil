import 'package:flutter/material.dart';
import '../navigation/azzam_manager.dart';
import '../utils/clsCustomBtn.dart';
import 'profailes.dart';
import 'sqegoelPages.dart';
import 'tasking.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final student = ModalRoute.of(context)?.settings.arguments as Map?;

    return Scaffold(
      appBar: AppBar(
        title: Text('مرحباً ${student?['name'] ?? ''}'),
        backgroundColor: Colors.green[700],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.school, size: 80, color: Colors.green),
            const SizedBox(height: 20),
            const Text(
              'نظام إدارة الطالب',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.green),
            ),
            const SizedBox(height: 30),
            CustomButton(
              text: 'الملف الأكاديمي', 
              onPressed: () => AzzamRouter.navigateTo(
                const ProfilePage(), 
                arguments: student
              ),
              color: Colors.green[700],
            ),
            const SizedBox(height: 16),
            CustomButton(
              text: 'المهام الدراسية', 
              onPressed: () => AzzamRouter.navigateTo(const TasksPage()),
              color: Colors.orange[700],
            ),
            const SizedBox(height: 16),
            CustomButton(
              text: 'الجدول الدراسي', 
              onPressed: () => AzzamRouter.navigateTo(const SchedulePage()),
              color: Colors.blue[700],
            ),
          ],
        ),
      ),
    );
  }
}