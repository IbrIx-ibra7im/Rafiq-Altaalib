
import 'package:flutter/material.dart';

class CollegeDepartmentsScreen extends StatelessWidget {
  const CollegeDepartmentsScreen({super.key});

  @override
  Widget build(BuildContext context) {

    final departments = [
      'علوم الحاسوب',
      'تقنية المعلومات',
      'نظم المعلومات',
      'هندسة البرمجيات',
      'الشبكات',
      'التنمية البشرية',
    ];

    final icons = [
      Icons.computer,
      Icons.devices,
      Icons.storage,
      Icons.code,
      Icons.wifi,
      Icons.people,
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF3EFFA),

      appBar: AppBar(
        title: const Text('أقسام الكلية'),
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),

      body: Padding(
        padding: const EdgeInsets.all(15),

        child: Column(
          children: [

            const Icon(
              Icons.account_balance,
              size: 75,
              color: Colors.deepPurple,
            ),

            const SizedBox(height: 10),

            const Text(
              'أقسام الكلية',
              style: TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.bold,
                color: Colors.deepPurple,
              ),
            ),

            const SizedBox(height: 20),

            Expanded(
              child: GridView.builder(
                itemCount: departments.length,
                gridDelegate:
                    const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 1.1,
                ),

                itemBuilder: (context, index) {
                  return Card(
                    elevation: 3,
                    color: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),

                    child: InkWell(
                      borderRadius: BorderRadius.circular(15),

                      onTap: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              'تم اختيار قسم ${departments[index]}',
                            ),
                          ),
                        );
                      },

                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [

                          Icon(
                            icons[index],
                            size: 45,
                            color: Colors.deepPurple,
                          ),

                          const SizedBox(height: 12),

                          Text(
                            departments[index],
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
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
