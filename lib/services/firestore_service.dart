import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/quiz_model.dart';

class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  /// Fetch all quizzes from Firebase 'quizzes' collection
  Future<List<Quiz>> getQuizzes() async {
    try {
      final snapshot = await _db.collection('quizzes').get();
      return snapshot.docs.map((doc) {
        final data = doc.data();
        data['id'] = doc.id; // Injecting document ID into data
        return Quiz.fromJson(data);
      }).toList();
    } catch (e) {
      print('Error fetching quizzes from Firestore: $e');
      return [];
    }
  }

  /// Listen to real-time updates for quizzes
  Stream<List<Quiz>> streamQuizzes() {
    return _db.collection('quizzes').snapshots().map((snapshot) {
      return snapshot.docs.map((doc) {
        final data = doc.data();
        data['id'] = doc.id;
        return Quiz.fromJson(data);
      }).toList();
    });
  }

  /// Save a quiz result to Firebase
  Future<void> saveQuizResult(QuizResult result) async {
    try {
      await _db.collection('quiz_results').add({
        'quizId': result.quizId,
        'totalQuestions': result.totalQuestions,
        'score': result.score,
        'correctAnswers': result.correctAnswers,
        'wrongAnswers': result.wrongAnswers,
        'date': result.date,
        'userAnswers': result.userAnswers,
      });
    } catch (e) {
      print('Error saving quiz result to Firestore: $e');
    }
  }

  /// Save a video to the user's library
  Future<void> saveVideoToLibrary(String videoId, String title) async {
    try {
      await _db.collection('saved_videos').add({
        'videoId': videoId,
        'title': title,
        'savedAt': FieldValue.serverTimestamp(),
      });
    } catch (e) {
      print('Error saving video to library: $e');
      rethrow;
    }
  }
}
