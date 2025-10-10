import 'package:flutter/material.dart';
import 'package:rto_driving_license/Screens/Dashboard/question.dart';
import 'package:rto_driving_license/Widgets/App%20Colors/AppColors.dart';
import 'package:rto_driving_license/Widgets/Custom%20Appbar/custom_appbar.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: CustomAppbar(title: 'Dashboard', centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(8.0) ,
        child: GridView.builder(
          itemCount: 5,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 8,
            mainAxisSpacing: 8,
            childAspectRatio: 0.75,
          ),
          itemBuilder: (context, index) {
            final cards = [
              {
                'title': 'Question Bank',
                'description': 'List of questions & answers and meaning of road signs'
              },
              {
                'title': 'Practice',
                'description': 'Practice your knowledge without worrying about time'
              },
              {
                'title': 'Exam',
                'description': 'Exam with time and questions like actual RTO test'
              },
              {
                'title': 'Driving Schools',
                'description': 'Search and connect with driving schools near you'
              },
              {
                'title': 'Settings & Help',
                'description': 'Language, help, RTO forms and more'
              },
            ];

            return GestureDetector(
              onTap: () {
                // Navigate to the Question Bank screen when the "Question Bank" card is tapped
                if (index == 0) {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => QuestionBankScreen(),
                    ),
                  );
                }
              },
              child: Card(
                elevation: 2,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Column(
                    children: [
                      Expanded(
                        flex: 4,
                        child: Image.asset('assets/logo.png', fit: BoxFit.contain),
                      ),
                      SizedBox(height: 10),
                      Text(
                        cards[index]['title']!,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(height: 8),
                      Expanded(
                        flex: 3,
                        child: Text(
                          cards[index]['description']!,
                          textAlign: TextAlign.center,
                          style: TextStyle(fontSize: 13),
                          overflow: TextOverflow.ellipsis,
                          maxLines: 3,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
