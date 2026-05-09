import 'dart:async';
import 'package:flutter/material.dart';
import '../models/quiz_model.dart';
import '../widgets/tech_background.dart';
import 'quiz_result_screen.dart';

class WeeklyTestScreen extends StatefulWidget {
  final Quiz quiz;

  const WeeklyTestScreen({super.key, required this.quiz});

  @override
  State<WeeklyTestScreen> createState() => _WeeklyTestScreenState();
}

class _WeeklyTestScreenState extends State<WeeklyTestScreen> {
  int _currentQuestionIndex = 0;
  final List<int?> _userAnswers = [];
  Timer? _timer;
  int _secondsRemaining = 0;
  bool _isQuizFinished = false;

  @override
  void initState() {
    super.initState();
    _secondsRemaining = widget.quiz.durationMinutes * 60;
    _userAnswers.addAll(List.filled(widget.quiz.questions.length, null));
    _startTimer();
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_secondsRemaining > 0) {
        setState(() => _secondsRemaining--);
      } else {
        _finishQuiz();
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _onOptionSelected(int optionIndex) {
    if (_isQuizFinished) return;
    setState(() {
      _userAnswers[_currentQuestionIndex] = optionIndex;
    });
  }

  void _nextQuestion() {
    if (_currentQuestionIndex < widget.quiz.questions.length - 1) {
      setState(() {
        _currentQuestionIndex++;
      });
    } else {
      _showFinishConfirmation();
    }
  }

  void _previousQuestion() {
    if (_currentQuestionIndex > 0) {
      setState(() {
        _currentQuestionIndex--;
      });
    }
  }

  void _showFinishConfirmation() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF0D2748),
        title: const Text('Finish Test?', style: TextStyle(color: Colors.white)),
        content: const Text('Do you want to submit your answers?', style: TextStyle(color: Colors.white70)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('CANCEL', style: TextStyle(color: Color(0xFF7AEAFF))),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              _finishQuiz();
            },
            style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF7AEAFF)),
            child: const Text('SUBMIT', style: TextStyle(color: Color(0xFF0D2748))),
          ),
        ],
      ),
    );
  }

  void _finishQuiz() {
    if (_isQuizFinished) return;
    _isQuizFinished = true;
    _timer?.cancel();

    int correct = 0;
    for (int i = 0; i < widget.quiz.questions.length; i++) {
      if (_userAnswers[i] == widget.quiz.questions[i].correctOptionIndex) {
        correct++;
      }
    }

    final result = QuizResult(
      quizId: widget.quiz.id,
      totalQuestions: widget.quiz.questions.length,
      score: correct,
      correctAnswers: correct,
      wrongAnswers: widget.quiz.questions.length - correct,
      date: DateTime.now(),
      userAnswers: _userAnswers.map((a) => a ?? -1).toList(),
    );

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => QuizResultScreen(result: result, quiz: widget.quiz),
      ),
    );
  }

  String _formatTime(int totalSeconds) {
    final minutes = totalSeconds ~/ 60;
    final seconds = totalSeconds % 60;
    return '$minutes:${seconds.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    final currentQuestion = widget.quiz.questions[_currentQuestionIndex];
    final progress = (_currentQuestionIndex + 1) / widget.quiz.questions.length;

    return Scaffold(
      backgroundColor: const Color(0xFF0D1B2A),
      body: TechBackground(
        child: SafeArea(
          child: Column(
            children: [
              // Header
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.close_rounded, color: Colors.white),
                      onPressed: () => Navigator.pop(context),
                    ),
                    Expanded(
                      child: Text(
                        widget.quiz.title,
                        style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                      decoration: BoxDecoration(
                        color: _secondsRemaining < 60 ? Colors.red.withValues(alpha: 0.2) : Colors.black26,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: _secondsRemaining < 60 ? Colors.red : Colors.white24),
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.timer_outlined, color: _secondsRemaining < 60 ? Colors.red : Colors.white, size: 18),
                          const SizedBox(width: 5),
                          Text(
                            _formatTime(_secondsRemaining),
                            style: TextStyle(
                              color: _secondsRemaining < 60 ? Colors.red : Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              // Progress Bar
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: LinearProgressIndicator(
                  value: progress,
                  backgroundColor: Colors.white12,
                  color: const Color(0xFF7AEAFF),
                  borderRadius: BorderRadius.circular(10),
                ),
              ),

              const SizedBox(height: 10),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Question ${_currentQuestionIndex + 1} of ${widget.quiz.questions.length}', 
                      style: const TextStyle(color: Colors.white60, fontSize: 14)),
                  ],
                ),
              ),

              // Question Area
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: const Color(0xFF0B213C).withValues(alpha: 0.8),
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: const Color(0xFF2F6B9A)),
                        ),
                        child: Text(
                          currentQuestion.text,
                          style: const TextStyle(color: Colors.white, fontSize: 18, height: 1.5, fontWeight: FontWeight.bold),
                        ),
                      ),
                      const SizedBox(height: 25),
                      ...List.generate(currentQuestion.options.length, (index) {
                        final isSelected = _userAnswers[_currentQuestionIndex] == index;
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: InkWell(
                            onTap: () => _onOptionSelected(index),
                            borderRadius: BorderRadius.circular(12),
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 200),
                              padding: const EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                color: isSelected ? const Color(0xFF7AEAFF).withValues(alpha: 0.1) : Colors.white.withValues(alpha: 0.05),
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: isSelected ? const Color(0xFF7AEAFF) : Colors.white.withValues(alpha: 0.1),
                                  width: isSelected ? 2 : 1,
                                ),
                              ),
                              child: Row(
                                children: [
                                  Container(
                                    width: 28,
                                    height: 28,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      border: Border.all(
                                        color: isSelected ? const Color(0xFF7AEAFF) : Colors.white38,
                                      ),
                                      color: isSelected ? const Color(0xFF7AEAFF) : Colors.transparent,
                                    ),
                                    child: Center(
                                      child: Text(
                                        String.fromCharCode(65 + index),
                                        style: TextStyle(
                                          color: isSelected ? const Color(0xFF0D1B2A) : Colors.white60,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 15),
                                  Expanded(
                                    child: Text(
                                      currentQuestion.options[index],
                                      style: TextStyle(
                                        color: isSelected ? Colors.white : Colors.white70,
                                        fontSize: 16,
                                      ),
                                    ),
                                  ),
                                  if (isSelected)
                                    const Icon(Icons.check_circle_rounded, color: Color(0xFF7AEAFF)),
                                ],
                              ),
                            ),
                          ),
                        );
                      }),
                    ],
                  ),
                ),
              ),

              // Navigation Buttons
              Padding(
                padding: const EdgeInsets.all(20),
                child: Row(
                  children: [
                    if (_currentQuestionIndex > 0)
                      Expanded(
                        child: OutlinedButton(
                          onPressed: _previousQuestion,
                          style: OutlinedButton.styleFrom(
                            side: const BorderSide(color: Color(0xFF7AEAFF)),
                            padding: const EdgeInsets.symmetric(vertical: 15),
                          ),
                          child: const Text('BACK', style: TextStyle(color: Color(0xFF7AEAFF))),
                        ),
                      ),
                    if (_currentQuestionIndex > 0) const SizedBox(width: 15),
                    Expanded(
                      flex: 2,
                      child: ElevatedButton(
                        onPressed: _nextQuestion,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF7AEAFF),
                          foregroundColor: const Color(0xFF0D1B2A),
                          padding: const EdgeInsets.symmetric(vertical: 15),
                        ),
                        child: Text(
                          _currentQuestionIndex == widget.quiz.questions.length - 1 ? 'FINISH' : 'NEXT',
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
