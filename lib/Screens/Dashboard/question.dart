import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class QuestionBankScreen extends StatefulWidget {
  @override
  _QuestionBankScreenState createState() => _QuestionBankScreenState();
}

class _QuestionBankScreenState extends State<QuestionBankScreen> {
  List<dynamic> questions = [];
  bool isLoading = true;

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

  @override
  void initState() {
    super.initState();
    fetchQuestionsFromAPI();
  }

  Future<void> fetchQuestionsFromAPI() async {
    try {
      var url = Uri.parse("http://localhost/rto_test_app/get_questions.php");
      var response = await http.get(url);

      if (response.statusCode == 200) {
        setState(() {
          questions = jsonDecode(response.body);
          isLoading = false;
        });
      } else {
        print('Failed to load questions: ${response.statusCode}');
        setState(() => isLoading = false);
      }
    } catch (e) {
      print('Error fetching questions: $e');
      setState(() => isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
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
            isLoading
                ? Center(child: CircularProgressIndicator())
                : questions.isEmpty
                ? Center(child: Text("No questions found."))
                : ListView.builder(
              itemCount: questions.length,
              itemBuilder: (context, index) {
                return Card(
                  elevation: 2,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  margin: EdgeInsets.symmetric(
                      vertical: 8, horizontal: 10),
                  child: Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          questions[index]['question'] ?? 'No question',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                            color: Colors.black87,
                          ),
                        ),
                        SizedBox(height: 8),
                        Text(
                          questions[index]['answer'] ?? 'No answer',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.black54,
                          ),
                        ),
                        SizedBox(height: 8),
                        IconButton(
                          icon: Icon(Icons.bookmark_border),
                          onPressed: () {
                            // Bookmark logic
                          },
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),

            // Tab 2: Traffic Signs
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
