import 'package:flutter/material.dart';
import 'package:learning_quizzez/Data/QuizData.dart';

class Quizzpage extends StatefulWidget {
  const Quizzpage({super.key});

  @override
  State<Quizzpage> createState() => _QuizzpageState();
}

class _QuizzpageState extends State<Quizzpage> {
  int _currentIndex = 0;
  int _totalPoints = 500;
  String? _selectedAnswer;

  void _nextQuestion() {
    if (_currentIndex < quizQuestions.length - 1) {
      setState(() {
        _currentIndex++;
        _selectedAnswer = null;
      });
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Quizz Completed! ✨')));
    }
  }

  @override
  Widget build(BuildContext context) {
    final currentQuestion = quizQuestions[_currentIndex];

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FE),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
              Row(
                children: [
                  CircleAvatar(
                    radius: 24,
                    backgroundColor: Colors.white,
                    child: IconButton(
                      icon: const Icon(Icons.arrow_back_outlined),
                      onPressed: () {},
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Text(
                    'Back',
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Spacer(),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 10,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFF00A8E8),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.emoji_events_outlined,
                          color: Colors.white,
                          size: 20,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          '$_totalPoints pts',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),

              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          'Soal ${_currentIndex + 1}/${quizQuestions.length}',
                          style: TextStyle(
                            color: Colors.grey.shade600,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),

                      _buildDynamicQuestion(currentQuestion),
                    ],
                  ),
                ),
              ),
              Padding(padding: const EdgeInsets.all(20),
              child: SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF00A8E8),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  onPressed: _selectedAnswer != null ? _nextQuestion : null,
                  child: Text(
                    _currentIndex < quizQuestions.length - 1 ? 'Next' : 'Submit',
                    style: const TextStyle(
                      fontSize: 16,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                )
              ),
              )

            ],
          ),
        ),
      ),
    );
  }
  Widget _buildDynamicQuestion(Map<String, dynamic> question) {
    final String type = question['type'] ?? 'text_choice';

    switch (type){
      case 'image_choice':
        return _buildImageChoiceQuestion(question);
      case 'true_false':
        return _buildTrueFalseLayout(question);
      case 'text_choice':
      default:
        return _buildTextChoiceQuestion(question);
    }
  }
  Widget _buildImageChoiceQuestion(Map<String, dynamic> question) {
    return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            question['question'] ?? '',
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Image.network(
              question['imageUrl'] ?? '',
              height: 200,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 24),
          ..._buildOptionsList(question['options'] as List<String>),
        ]);
  }

  Widget _buildTextChoiceQuestion(Map<String, dynamic> question) {
    return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            question['question'] ?? '',
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 24),
          ..._buildOptionsList(question['options'] as List<String>),

        ]);
  }

  Widget _buildTrueFalseLayout(Map<String, dynamic> question) {
    final List<String> options = List<String>.from(question['options']);
    return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            question['question'] ?? '',
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 40),
          Row(
            children: options.map((options) {
              final isSelected = _selectedAnswer == options;
              return Expanded(child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 8),
                height: 100,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: isSelected ? const Color(0xFF00A8E8) : Colors.white,
                    foregroundColor: isSelected ? Colors.white : Colors.black87,
                    elevation: 2,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                      side: BorderSide(
                        color: isSelected ? Colors.transparent : Colors.grey.shade300,
                      ),
                    ),
                  ),
                  onPressed: () => setState(() => _selectedAnswer = options),
                  child: Text(options,style: const TextStyle(fontSize: 18 ,fontWeight: FontWeight.bold),
                  ),
                ),
              ),
              );
            }).toList(),
          ),
        ]);
  }
  List<Widget> _buildOptionsList(List<String> options) {
    return options.map((option) {
      final isSelected = _selectedAnswer == option;
      return Container(
        margin: const EdgeInsets.only(bottom: 12),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF00A8E8).withOpacity(0.1) : Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected ? const Color(0xFF00A8E8) : Colors.grey.shade200,
            width: 2,
          ),
        ),
        child: ListTile(
          title: Text(
            option,
            style: TextStyle(
              color: isSelected ? const Color(0xFF00A8E8) : Colors.black87,
              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
            ),
          ),
          trailing: isSelected ? const Icon(Icons.check_circle,color: Color(0xFF00A8E8),) : null,
          onTap: () => setState(() => _selectedAnswer = option),
        ),
      );


    }).toList();
  }
}


