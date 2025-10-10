import 'package:flutter/material.dart';

class QuestionBankScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final questions = [
      {
        'question': '1. Near a pedestrian crossing, when the pedestrians are waiting to cross the road, you should...',
        'answer': 'A. Stop the vehicle and wait till the pedestrians cross the road and then proceed.',
      },
      {
        'question': '2. When a vehicle is involved in an accident causing injury to any person...',
        'answer': 'A. Take all reasonable steps to secure medical attention to the injured and report to the nearest police station within 24 hours.',
      },
      {
        'question': '3. On a road designated as one way...',
        'answer': 'A. Should not drive in reverse gear.',
      },
      {
        'question': '4. You can overtake a vehicle in front...',
        'answer': 'A. Should not drive in reverse gear.',
      },
    ];

    final trafficSigns = [
      {
        'sign': 'Stop Sign',
        'description': 'A red octagonal sign indicating that vehicles must stop and give way to other traffic.',
        'image': 'assets/stop_sign.png',
      },
      {
        'sign': 'Yield Sign',
        'description': 'A triangular sign indicating that vehicles should slow down or stop to give way to other vehicles.',
        'image': 'assets/yield_sign.png',
      },
      {
        'sign': 'Speed Limit',
        'description': 'A round sign indicating the maximum speed at which vehicles can travel on a particular road.',
        'image': 'assets/speed_limit_sign.png',
      },
    ];

    return DefaultTabController(
      length: 2, // Number of tabs
      child: Scaffold(
        appBar: AppBar(
          title: Text("Question Bank"),
          centerTitle: true,
          bottom: TabBar(
            labelColor: Colors.white,
            unselectedLabelColor: Colors.white,
            tabs: [
              Tab(text: "Questions"),
              Tab(text: "Traffic Signs"),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            // Tab 1: Questions list
            ListView.builder(
              itemCount: questions.length,
              itemBuilder: (context, index) {
                return Card(
                  elevation: 2,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  margin: EdgeInsets.symmetric(vertical: 8, horizontal: 10),
                  child: Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          questions[index]['question']!,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                            color: Colors.black87,
                          ),
                        ),
                        SizedBox(height: 8),
                        IconButton(
                          icon: Icon(Icons.bookmark_border),
                          onPressed: () {

                          },
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
            // Tab 2: Traffic Signs list
            ListView.builder(
              itemCount: trafficSigns.length,
              itemBuilder: (context, index) {
                return Card(
                  elevation: 2,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  margin: EdgeInsets.symmetric(vertical: 8, horizontal: 10),
                  child: Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Image.asset(
                          trafficSigns[index]['image']!,
                          height: 100,
                          width: 100,
                          fit: BoxFit.cover,
                        ),
                        SizedBox(height: 8),
                        Text(
                          trafficSigns[index]['sign']!,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                            color: Colors.black87,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          trafficSigns[index]['description']!,
                          style: TextStyle(fontSize: 14, color: Colors.black54),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
