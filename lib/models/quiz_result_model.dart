class QuizResultModel {
  final String userId;
  final String moduleId;
  final int score;
  final int totalQuestions;
  final DateTime completedAt;

  QuizResultModel({
    required this.userId,
    required this.moduleId,
    required this.score,
    required this.totalQuestions,
    required this.completedAt,
  });

  factory QuizResultModel.fromMap(Map<String, dynamic> map) {
    return QuizResultModel(
      userId: map['userId'] ?? '',
      moduleId: map['moduleId'] ?? '',
      score: map['score'] ?? 0,
      totalQuestions: map['totalQuestions'] ?? 0,
      completedAt: DateTime.parse(map['completedAt']),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'userId': userId,
      'moduleId': moduleId,
      'score': score,
      'totalQuestions': totalQuestions,
      'completedAt': completedAt.toIso8601String(),
    };
  }

  double get percentage => (score / (totalQuestions * 10)) * 100;
}
