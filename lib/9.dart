
import 'package:flutter/material.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {

  bool notifications = true;
  bool darkMode = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3EFFA),

      appBar: AppBar(
        title: const Text('الإعدادات'),
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),

      body: ListView(
        padding: const EdgeInsets.all(15),
        children: [

          const Icon(
            Icons.settings,
            size: 80,
            color: Colors.deepPurple,
          ),

          const SizedBox(height: 20),

          const Text(
            'إعدادات التطبيق',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 20),

          Card(
            child: SwitchListTile(
              secondary: const Icon(
                Icons.notifications,
                color: Colors.deepPurple,
              ),
              title: const Text('الإشعارات'),
              subtitle: const Text('تشغيل أو إيقاف الإشعارات'),
              value: notifications,
              onChanged: (value) {
                setState(() {
                  notifications = value;
                });
              },
            ),
          ),

          Card(
            child: SwitchListTile(
              secondary: const Icon(
                Icons.dark_mode,
                color: Colors.deepPurple,
              ),
              title: const Text('الوضع الليلي'),
              subtitle: const Text('تفعيل الوضع الليلي'),
              value: darkMode,
              onChanged: (value) {
                setState(() {
                  darkMode = value;
                });
              },
            ),
          ),

          Card(
            child: ListTile(
              leading: const Icon(
                Icons.language,
                color: Colors.deepPurple,
              ),
              title: const Text('اللغة'),
              subtitle: const Text('اللغة العربية'),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('اللغة العربية محددة حالياً'),
                  ),
                );
              },
            ),
          ),

          Card(
            child: ListTile(
              leading: const Icon(
                Icons.info,
                color: Colors.deepPurple,
              ),
              title: const Text('حول التطبيق'),
              subtitle: const Text('رفيق الطالب - الإصدار 1.0'),
              onTap: () {
                showAboutDialog(
                  context: context,
                  applicationName: 'رفيق الطالب',
                  applicationVersion: '1.0',
                  applicationLegalese: 'تطبيق لخدمة الطلاب',
                );
              },
            ),
          ),

        ],
      ),
    );
  }
}
