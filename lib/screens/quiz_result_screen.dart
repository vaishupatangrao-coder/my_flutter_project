import 'package:flutter/material.dart';
import '../models/quiz_model.dart';
import '../widgets/tech_background.dart';

class QuizResultScreen extends StatelessWidget {
  final QuizResult result;
  final Quiz quiz;

  const QuizResultScreen({super.key, required this.result, required this.quiz});

  @override
  Widget build(BuildContext context) {
    final isPassed = result.percentage >= 60;

    return Scaffold(
      backgroundColor: const Color(0xFF0D1B2A),
      body: TechBackground(
        child: SafeArea(
          child: Column(
            children: [
              const SizedBox(height: 40),
              // Header
              Text(
                'Test Evaluation',
                style: TextStyle(
                  color: const Color(0xFF7AEAFF).withValues(alpha: 0.8),
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 2,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                isPassed ? 'LEVEL CLEARED! 🎯' : 'LEVEL INCOMPLETE 🛠️',
                style: TextStyle(
                  color: isPassed
                      ? const Color(0xFF4EEB9E)
                      : Colors.orangeAccent,
                  fontSize: 28,
                  fontWeight: FontWeight.w900,
                  fontFamily: 'monospace',
                ),
              ),
              const SizedBox(height: 30),

              // Score Circle
              Stack(
                alignment: Alignment.center,
                children: [
                  SizedBox(
                    width: 180,
                    height: 180,
                    child: CircularProgressIndicator(
                      value: result.percentage / 100,
                      strokeWidth: 12,
                      backgroundColor: Colors.white12,
                      color: isPassed
                          ? const Color(0xFF4EEB9E)
                          : Colors.orangeAccent,
                    ),
                  ),
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        '${result.percentage.toInt()}%',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 48,
                          fontWeight: FontWeight.w900,
                          fontFamily: 'monospace',
                        ),
                      ),
                      const Text(
                        'SCORE',
                        style: TextStyle(
                          color: Colors.white38,
                          letterSpacing: 3,
                        ),
                      ),
                    ],
                  ),
                ],
              ),

              const SizedBox(height: 40),

              // Statistics
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 30),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _buildStatCard(
                      'CORRECT',
                      result.correctAnswers.toString(),
                      Colors.greenAccent,
                    ),
                    _buildStatCard(
                      'WRONG',
                      result.wrongAnswers.toString(),
                      Colors.redAccent,
                    ),
                    _buildStatCard(
                      'TOTAL',
                      result.totalQuestions.toString(),
                      const Color(0xFF7AEAFF),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 40),

              // Detailed Analysis
              Expanded(
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.black38,
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(30),
                    ),
                    border: Border.all(color: Colors.white12),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Review Answers',
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 15),
                      Expanded(
                        child: ListView.builder(
                          itemCount: quiz.questions.length,
                          itemBuilder: (context, index) {
                            final question = quiz.questions[index];
                            final userAnswer = result.userAnswers[index];
                            final isCorrect =
                                userAnswer == question.correctOptionIndex;

                            return Container(
                              margin: const EdgeInsets.only(bottom: 12),
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: Colors.white.withValues(alpha: 0.03),
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: isCorrect
                                      ? Colors.green.withValues(alpha: 0.2)
                                      : Colors.red.withValues(alpha: 0.2),
                                ),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        '${index + 1}. ',
                                        style: const TextStyle(
                                          color: Colors.white54,
                                        ),
                                      ),
                                      Expanded(
                                        child: Text(
                                          question.text,
                                          style: const TextStyle(
                                            color: Colors.white,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                      ),
                                      Icon(
                                        isCorrect
                                            ? Icons.check_circle
                                            : Icons.cancel,
                                        color: isCorrect
                                            ? Colors.greenAccent
                                            : Colors.redAccent,
                                        size: 20,
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    'Correct Answer: ${question.options[question.correctOptionIndex]}',
                                    style: const TextStyle(
                                      color: Colors.greenAccent,
                                      fontSize: 13,
                                    ),
                                  ),
                                  if (!isCorrect)
                                    Text(
                                      'Your Answer: ${userAnswer == -1 ? "Not Answered" : question.options[userAnswer]}',
                                      style: const TextStyle(
                                        color: Colors.redAccent,
                                        fontSize: 13,
                                      ),
                                    ),
                                ],
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // Action Button
              Padding(
                padding: const EdgeInsets.all(20),
                child: SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () => Navigator.pop(context),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF7AEAFF),
                      foregroundColor: const Color(0xFF0D1B2A),
                      padding: const EdgeInsets.symmetric(vertical: 18),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                    child: const Text(
                      'BACK TO HUB',
                      style: TextStyle(fontWeight: FontWeight.w900),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatCard(String label, String value, Color color) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(
            color: color,
            fontSize: 24,
            fontWeight: FontWeight.w900,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: const TextStyle(
            color: Colors.white38,
            fontSize: 10,
            letterSpacing: 1,
          ),
        ),
      ],
    );
  }
}
