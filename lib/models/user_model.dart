class UserModel {
  final String id;
  final String email;
  final String name;
  final Map<String, int> scores;

  UserModel({
    required this.id,
    required this.email,
    required this.name,
    required this.scores,
  });

  factory UserModel.fromMap(Map<String, dynamic> map, String id) {
    return UserModel(
      id: id,
      email: map['email'] ?? '',
      name: map['name'] ?? '',
      scores: Map<String, int>.from(map['scores'] ?? {}),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'email': email,
      'name': name,
      'scores': scores,
    };
  }
}
