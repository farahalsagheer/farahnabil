import 'package:flutter/material.dart';

import '../navigation/azzam_manager.dart';

class SchedulePage extends StatelessWidget {
  const SchedulePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('الجدول الدراسي'), 
        backgroundColor: Colors.blue[700],
        leading: IconButton(
          icon: const Icon(Icons.arrow_back), 
          onPressed: AzzamRouter.goBack
        ),
      ),
      body: ListView(
        children: const [
          ListTile(
            leading: Icon(Icons.schedule, color: Colors.green),
            title: Text('قواعد البيانات'),
            subtitle: Text('الإثنين - 8:00 صباحاً - القاعة 101'),
          ),
          ListTile(
            leading: Icon(Icons.schedule, color: Colors.orange),
            title: Text('الذكاء الاصطناعي'),
            subtitle: Text('الإثنين - 10:00 صباحاً - القاعة 203'),
          ),
          ListTile(
            leading: Icon(Icons.schedule, color: Colors.blue),
            title: Text('هندسة البرمجيات'),
            subtitle: Text('الثلاثاء - 9:00 صباحاً - القاعة 105'),
          ),
          ListTile(
            leading: Icon(Icons.schedule, color: Colors.purple),
            title: Text('شبكات الحاسب'),
            subtitle: Text('الأربعاء - 11:00 صباحاً - القاعة 301'),
          ),
        ],
      ),
    );
  }
}