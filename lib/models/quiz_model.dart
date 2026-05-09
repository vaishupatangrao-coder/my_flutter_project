class Question {
  final String id;
  final String text;
  final List<String> options;
  final int correctOptionIndex;
  final String explanation;

  Question({
    required this.id,
    required this.text,
    required this.options,
    required this.correctOptionIndex,
    required this.explanation,
  });

  factory Question.fromJson(Map<String, dynamic> json) {
    return Question(
      id: json['id'] ?? '',
      text: json['text'] ?? '',
      options: List<String>.from(json['options'] ?? []),
      correctOptionIndex: json['correctOptionIndex'] ?? 0,
      explanation: json['explanation'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'text': text,
      'options': options,
      'correctOptionIndex': correctOptionIndex,
      'explanation': explanation,
    };
  }
}

class Quiz {
  final String id;
  final String title;
  final String topic;
  final List<Question> questions;
  final int durationMinutes;

  Quiz({
    required this.id,
    required this.title,
    required this.topic,
    required this.questions,
    this.durationMinutes = 10,
  });

  factory Quiz.fromJson(Map<String, dynamic> json) {
    return Quiz(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      topic: json['topic'] ?? '',
      questions: (json['questions'] as List<dynamic>?)
              ?.map((q) => Question.fromJson(q as Map<String, dynamic>))
              .toList() ??
          [],
      durationMinutes: json['durationMinutes'] ?? 10,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'topic': topic,
      'questions': questions.map((q) => q.toJson()).toList(),
      'durationMinutes': durationMinutes,
    };
  }
}

class QuizResult {
  final String quizId;
  final int totalQuestions;
  final int score;
  final int correctAnswers;
  final int wrongAnswers;
  final DateTime date;
  final List<int> userAnswers;

  QuizResult({
    required this.quizId,
    required this.totalQuestions,
    required this.score,
    required this.correctAnswers,
    required this.wrongAnswers,
    required this.date,
    required this.userAnswers,
  });

  factory QuizResult.fromJson(Map<String, dynamic> json) {
    return QuizResult(
      quizId: json['quizId'] ?? '',
      totalQuestions: json['totalQuestions'] ?? 0,
      score: json['score'] ?? 0,
      correctAnswers: json['correctAnswers'] ?? 0,
      wrongAnswers: json['wrongAnswers'] ?? 0,
      date: (json['date'] as dynamic)?.toDate() ?? DateTime.now(),
      userAnswers: List<int>.from(json['userAnswers'] ?? []),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'quizId': quizId,
      'totalQuestions': totalQuestions,
      'score': score,
      'correctAnswers': correctAnswers,
      'wrongAnswers': wrongAnswers,
      'date': date,
      'userAnswers': userAnswers,
    };
  }

  double get percentage => (totalQuestions > 0) ? (score / totalQuestions) * 100 : 0;
}
