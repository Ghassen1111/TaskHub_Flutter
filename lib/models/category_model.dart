class CategoryModel {
  final String id;
  final String name;
  final String color;
  final String icon;

  CategoryModel({
    required this.id,
    required this.name,
    required this.color,
    required this.icon,
  });

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      color: json['color'] ?? '#2196F3',
      icon: json['icon'] ?? '📋',
    );
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'name': name, 'color': color, 'icon': icon};
  }
}
