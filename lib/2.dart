
import 'package:flutter/material.dart';

class LibraryScreen extends StatelessWidget {
  const LibraryScreen({super.key});

  @override
  Widget build(BuildContext context) {

    final books = [
      'كتاب البرمجة',
      'كتاب قواعد البيانات',
      'كتاب هندسة البرمجيات',
      'كتاب تنقيب البيانات',
      'كتاب تقنيات الإنترنت',
      'كتاب نظم التشغيل',
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF3EFFA),

      appBar: AppBar(
        title: const Text('المكتبة الإلكترونية'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),

      body: Padding(
        padding: const EdgeInsets.all(15),

        child: Column(
          children: [

            const Icon(
              Icons.local_library,
              size: 80,
              color: Colors.deepPurple,
            ),

            const SizedBox(height: 10),

            const Text(
              'مرحباً بك في المكتبة',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            Expanded(
              child: ListView.builder(
                itemCount: books.length,

                itemBuilder: (context, index) {
                  return Card(
                    margin: const EdgeInsets.only(bottom: 12),

                    child: ListTile(
                      leading: const Icon(
                        Icons.menu_book,
                        size: 35,
                        color: Colors.deepPurple,
                      ),

                      title: Text(
                        books[index],
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      subtitle: const Text(
                        'مرجع دراسي للطالب',
                      ),

                      trailing: const Icon(
                        Icons.arrow_forward_ios,
                      ),

                      onTap: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              'تم اختيار ${books[index]}',
                            ),
                          ),
                        );
                      },
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
