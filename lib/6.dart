
import 'package:flutter/material.dart';

class ResultsScreen extends StatelessWidget {
  const ResultsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final results = [
      'برمجة الحاسوب : 85',
      'قواعد البيانات : 90',
      'هندسة البرمجيات : 80',
      'تنقيب البيانات : 88',
      'تقنيات الإنترنت : 92',
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('النتائج'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(15),
        itemCount: results.length,
        itemBuilder: (context, index) {
          return Card(
            child: ListTile(
              leading: const Icon(
                Icons.grade,
                color: Colors.orange,
              ),
              title: Text(results[index]),
            ),
          );
        },
      ),
    );
  }
}
