
import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('الملف الشخصي'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const CircleAvatar(
              radius: 55,
              backgroundColor: Colors.deepPurple,
              child: Icon(
                Icons.person,
                size: 65,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 25),

            const ListTile(
              leading: Icon(Icons.person),
              title: Text('اسم الطالب'),
              subtitle: Text('ميادة حسين'),
            ),

            const ListTile(
              leading: Icon(Icons.email),
              title: Text('البريد الإلكتروني'),
              subtitle: Text('student@gmail.com'),
            ),

            const ListTile(
              leading: Icon(Icons.school),
              title: Text('التخصص'),
              subtitle: Text('علوم الحاسوب'),
            ),

            const ListTile(
              leading: Icon(Icons.numbers),
              title: Text('الرقم الجامعي'),
              subtitle: Text('2026001'),
            ),

            const SizedBox(height: 20),

            ElevatedButton.icon(
              onPressed: () {
                Navigator.pop(context);
              },
              icon: const Icon(Icons.logout),
              label: const Text('رجوع'),
            ),
          ],
        ),
      ),
    );
  }
}
