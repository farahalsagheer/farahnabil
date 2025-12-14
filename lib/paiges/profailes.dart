import 'package:flutter/material.dart';
import '../navigation/azzam_manager.dart';
import '../utils/clsmodels.dart';
import 'tasking.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final studentData = ModalRoute.of(context)?.settings.arguments as Map?;
    final student = studentData != null ? StudentModel.fromMap(studentData) : null;

    return Scaffold(
      appBar: AppBar(
        title: const Text('الملف الأكاديمي'), 
        backgroundColor: Colors.green[700],
        leading: IconButton(
          icon: const Icon(Icons.arrow_back), 
          onPressed: AzzamRouter.goBack
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const CircleAvatar(
              radius: 50, 
              backgroundColor: Colors.green,
              child: Icon(Icons.person, size: 40, color: Colors.white),
            ),
            const SizedBox(height: 20),
            Text(
              student?.name ?? 'عزام محمد', 
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)
            ),
            const SizedBox(height: 10),
            _buildInfoItem('رقم الطالب:', student?.id ?? '442100001'),
            _buildInfoItem('التخصص:', student?.major ?? 'مهندس برمجيات'),
            _buildInfoItem('المستوى:', student?.level ?? 'المستوئ الرابع'),
            _buildInfoItem('المعدل التراكمي:', '${student?.gpa ?? 96.8}'),
            const SizedBox(height: 30),
            ElevatedButton.icon(
              onPressed: () => AzzamRouter.navigateTo(const TasksPage()), 
              icon: const Icon(Icons.assignment), 
              label: const Text('عرض المهام'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green[700],
                foregroundColor: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoItem(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(width: 10),
          Text(value),
        ],
      ),
    );
  }
}