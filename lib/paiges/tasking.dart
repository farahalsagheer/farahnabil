import 'package:flutter/material.dart';
import '../navigation/azzam_manager.dart';
import 'taskingDetails.dart';

class TasksPage extends StatelessWidget {
  const TasksPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('المهام الدراسية'),
        backgroundColor: Colors.orange[700],
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: AzzamRouter.goBack,
        ),
      ),
      body: ListView(
        children: [
          _buildTaskItem(
            'مشروع قواعد البيانات',
            'نظام إدارة المستشفى',
            '2025-11-29',
            Icons.assignment,
            Colors.orange,
          ),
          _buildTaskItem(
            'تمرين هياكل البيانات',
            'شجرة البحث الثنائية',
            '2025-11-28',
            Icons.quiz,
            Colors.green,
          ),
          _buildTaskItem(
            'بحث الذكاء الاصطناعي',
            'الشبكات العصبية',
            '2025-12-2',
            Icons.article,
            Colors.blue,
          ),
          _buildTaskItem(
            'مشروع التخرج',
            'نظام ذكي للتشخيص الطبي',
            '2025-12-10',
            Icons.school,
            Colors.purple,
          ),
        ],
      ),
    );
  }

  Widget _buildTaskItem(
    String title,
    String description,
    String date,
    IconData icon,
    Color color,
  ) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: ListTile(
        leading: Icon(icon, color: color),
        title: Text(title),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(description),
            const SizedBox(height: 4),
            Text(
              'موعد التسليم: $date',
              style: const TextStyle(color: Colors.grey),
            ),
          ],
        ),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: () => AzzamRouter.navigateTo(const TaskDetailsPage()),
      ),
    );
  }
}
