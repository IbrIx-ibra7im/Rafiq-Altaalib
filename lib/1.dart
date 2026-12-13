
import 'package:flutter/material.dart';
import 'package:my_app/2.dart';
import 'package:my_app/3.dart';
import 'package:my_app/4.dart';
import 'package:my_app/5.dart';
import 'package:my_app/6.dart';
import 'package:my_app/7.dart';
import 'package:my_app/8.dart';
import 'package:my_app/9.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  void openPage(BuildContext context, Widget page) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => page),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3EFFA),
      appBar: AppBar(
        title: const Text('رفيق الطالب'),
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Icon(Icons.school,
                size: 80, color: Colors.deepPurple),
            const Text(
              'مرحباً بك في رفيق الطالب',
              style: TextStyle(
                  fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),

            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                children: [
                  menuButton(context, ' المكتبة',
                      Icons.local_library,
                      LibraryScreen()),
                  menuButton(context, 'المواد الدراسية',
                      Icons.menu_book,
                      SubjectsScreen()),
                  menuButton(context, 'الجدول الدراسي',
                      Icons.calendar_month,
                      ScheduleScreen()),
                  menuButton(context, 'الواجبات',
                      Icons.assignment,
                      AssignmentsScreen()),
                  menuButton(context, 'النتائج',
                      Icons.grade,
                      ResultsScreen()),
                  menuButton(context, 'الملف الشخصي',
                      Icons.person,
                      ProfileScreen()),
                      menuButton(context, 'الاقسام ',
                      Icons.account_balance,
                      CollegeDepartmentsScreen()),
                      
                      menuButton(context, 'الاعدادات ',
                      Icons.settings,
                      SettingsScreen()),
                
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget menuButton(BuildContext context, String title,
      IconData icon, Widget page) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.white,
        foregroundColor: Colors.deepPurple,
        elevation: 3,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15),
        ),
      ),
      onPressed: () => openPage(context, page),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 40),
          const SizedBox(height: 10),
          Text(title,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 16)),
        ],
      ),
    );
  }
}
