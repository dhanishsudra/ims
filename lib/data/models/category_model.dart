class CategoryModel {
  final String id;
  final String name;
  final String? parentId;
  final String icon;
  final int colorIndex;
  final DateTime createdAt;

  CategoryModel({
    required this.id,
    required this.name,
    this.parentId,
    this.icon = '',
    this.colorIndex = 0,
    DateTime? createdAt
  }) : createdAt = createdAt ?? DateTime.now();

  CategoryModel copyWith({
    String? id,
    String? name,
    String? parentId,
    String? icon,
    int? colorIndex,
    DateTime? createdAt,
  }) {
    return CategoryModel(
      id: id ?? this.id,
      name: name ?? this.name,
      parentId: parentId ?? this.parentId,
      icon: icon ?? this.icon,
      colorIndex: colorIndex ?? this.colorIndex,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'parent_id': parentId,
      'icon': icon,
      'color_index': colorIndex,
      'created_at': createdAt.toIso8601String(),
    };
  }
  factory CategoryModel.fromMap(Map<String, dynamic> map) {
    return CategoryModel(
      id: map['id'] as String,
      name: map['name'] as String,
      parentId: map['parent_id'] as String?,
      icon: map['icon'] as String? ?? '📦',
      colorIndex: map['color_index'] as int? ?? 0,
      createdAt: DateTime.parse(map['created_at'] as String),
    );
  }

  @override // to print the actual info instead of instance of model
  String toString() => 'Category(id: $id, name: $name, icon: $icon)';
}