import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:rto_driving_license/Widgets/Custom%20Appbar/custom_appbar.dart';

class Exam extends StatefulWidget {
  const Exam({super.key});

  @override
  State<Exam> createState() => _ExamState();
}

class _ExamState extends State<Exam> {
  List<dynamic> questions = [];
  bool isLoading = true;
  Map<int, String> selectedAnswers = {};

  Future<void> getExamQuestionAPI() async {
    try {
      final url = Uri.parse(
        'http://192.168.29.206/rto_test_app/get_questions.php',
      );
      final response = await http.get(url);

      if (!mounted) return;

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        if (data['code'] == 200 && data['questions'] != null) {
          setState(() {
            questions = data['questions'];
            isLoading = false;
          });
        } else {
          print('Unexpected response format');
          setState(() => isLoading = false);
        }
      } else {
        print('Failed to load questions: ${response.statusCode}');
        setState(() => isLoading = false);
      }
    } catch (e) {
      if (!mounted) return;
      print('Error fetching questions: $e');
      setState(() => isLoading = false);
    }
  }

  @override
  void initState() {
    super.initState();
    getExamQuestionAPI();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppbar(title: 'Exam', centerTitle: true),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: questions.length,
              itemBuilder: (context, index) {
                final q = questions[index];

                return Card(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Q${index + 1}: ${q['question_text'] ?? ''}',
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                        const SizedBox(height: 8),
                        RadioListTile<String>(
                          title: Text('A. ${q['option_a']}'),
                          value: 'A',
                          groupValue: selectedAnswers[index],
                          onChanged: (value) {
                            setState(() {
                              selectedAnswers[index] = value!;
                            });
                          },
                        ),
                        RadioListTile<String>(
                          title: Text('B. ${q['option_b']}'),
                          value: 'B',
                          groupValue: selectedAnswers[index],
                          onChanged: (value) {
                            setState(() {
                              selectedAnswers[index] = value!;
                            });
                          },
                        ),
                        RadioListTile<String>(
                          title: Text('C. ${q['option_c']}'),
                          value: 'C',
                          groupValue: selectedAnswers[index],
                          onChanged: (value) {
                            setState(() {
                              selectedAnswers[index] = value!;
                            });
                          },
                        ),
                        RadioListTile<String>(
                          title: Text('D. ${q['option_d']}'),
                          value: 'D',
                          groupValue: selectedAnswers[index],
                          onChanged: (value) {
                            setState(() {
                              selectedAnswers[index] = value!;
                            });
                          },
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}
