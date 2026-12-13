
import 'package:flutter/material.dart';

class ScheduleScreen extends StatelessWidget {
  const ScheduleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final schedule = [
      'الأحد - برمجة الحاسوب - 8:00 صباحاً',
      'الاثنين - قواعد البيانات - 10:00 صباحاً',
      'الثلاثاء - هندسة البرمجيات - 9:00 صباحاً',
      'الأربعاء - تنقيب البيانات - 11:00 صباحاً',
      'الخميس - تقنيات الإنترنت - 8:00 صباحاً',
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('الجدول الدراسي'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(15),
        itemCount: schedule.length,
        itemBuilder: (context, index) {
          return Card(
            child: ListTile(
              leading: const Icon(
                Icons.calendar_month,
                color: Colors.deepPurple,
              ),
              title: Text(schedule[index]),
            ),
          );
        },
      ),
    );
  }
}
