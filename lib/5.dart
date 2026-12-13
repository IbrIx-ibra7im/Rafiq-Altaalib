
import 'package:flutter/material.dart';

class AssignmentsScreen extends StatelessWidget {
  const AssignmentsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final assignments = [
      'واجب البرمجة',
      'مشروع قواعد البيانات',
      'بحث هندسة البرمجيات',
      'تمارين تنقيب البيانات',
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('الواجبات'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(15),
        itemCount: assignments.length,
        itemBuilder: (context, index) {
          return Card(
            child: ListTile(
              leading: const Icon(
                Icons.assignment,
                color: Colors.deepPurple,
              ),
              title: Text(assignments[index]),
              subtitle: const Text('حالة الواجب: مطلوب'),
              trailing: const Icon(Icons.arrow_forward),
            ),
          );
        },
      ),
    );
  }
}
