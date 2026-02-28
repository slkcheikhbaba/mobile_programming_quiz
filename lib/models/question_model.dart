class QuestionModel {
  final String id;
  final String moduleId;
  final String type;
  final String question;
  final List<String> options;
  final dynamic correctAnswer;
  final int points;
  final Map<String, String>? matchingPairs;

  QuestionModel({
    required this.id,
    required this.moduleId,
    required this.type,
    required this.question,
    required this.options,
    required this.correctAnswer,
    required this.points,
    this.matchingPairs,
  });

  factory QuestionModel.fromMap(Map<String, dynamic> map, String id) {
    return QuestionModel(
      id: id,
      moduleId: map['moduleId'] ?? '',
      type: map['type'] ?? 'mcq',
      question: map['question'] ?? '',
      options: List<String>.from(map['options'] ?? []),
      correctAnswer: map['correctAnswer'],
      points: map['points'] ?? 10,
      matchingPairs: map['matchingPairs'] != null
          ? Map<String, String>.from(map['matchingPairs'])
          : null,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'moduleId': moduleId,
      'type': type,
      'question': question,
      'options': options,
      'correctAnswer': correctAnswer,
      'points': points,
      'matchingPairs': matchingPairs,
    };
  }
}
