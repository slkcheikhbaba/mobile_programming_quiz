class ModuleModel {
  final String id;
  final String title;
  final String description;
  final String content;
  final String icon;
  final int color;
  final int order;

  ModuleModel({
    required this.id,
    required this.title,
    required this.description,
    required this.content,
    required this.icon,
    required this.color,
    required this.order,
  });

  factory ModuleModel.fromMap(Map<String, dynamic> map, String id) {
    return ModuleModel(
      id: id,
      title: map['title'] ?? '',
      description: map['description'] ?? '',
      content: map['content'] ?? '',
      icon: map['icon'] ?? '📚',
      color: map['color'] ?? 0xFF6C63FF,
      order: map['order'] ?? 0,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'description': description,
      'content': content,
      'icon': icon,
      'color': color,
      'order': order,
    };
  }
}
