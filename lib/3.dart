
import 'package:flutter/material.dart';

class SubjectsScreen extends StatelessWidget {
  const SubjectsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final subjects = [
      'برمجة الحاسوب',
      'قواعد البيانات',
      'هندسة البرمجيات',
      'تنقيب البيانات',
      'تقنيات الإنترنت',
      'نظم التشغيل',
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('المواد الدراسية'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(15),
        itemCount: subjects.length,
        itemBuilder: (context, index) {
          return Card(
            child: ListTile(
              leading: const Icon(
                Icons.menu_book,
                color: Colors.deepPurple,
              ),
              title: Text(subjects[index]),
              trailing: const Icon(Icons.arrow_forward_ios),
            ),
          );
        },
      ),
    );
  }
}
