class ItemModel {
  final String id;
  final String name;
  final String? description;
  final String? categoryId;
  final String? imagePath;
  final int quantity;
  final int? minQuantity;
  final double? price;
  final String? location;
  final String? barcode;
  final String? notes;
  final Map<String, String> customFields;
  final List<String> tags;
  final DateTime createdAt;
  final DateTime updatedAt;


  ItemModel({
    required this.id,
    required this.name,
    this.description,
    this.categoryId,
    this.imagePath,
    required this.quantity,
    this.minQuantity,
    this.price,
    this.location,
    this.barcode,
    this.notes,
    Map<String, String>? customFields,
    List<String>? tags,
    DateTime? createdAt,
    DateTime? updatedAt,
  }): customFields = customFields ?? {},
        tags = tags ?? [],
        createdAt = DateTime.now(),
        updatedAt = DateTime.now();


  Map<String,dynamic> toJson(){
    return {
      'id': id,
      'name': name,
      'description': description,
      'category_id': categoryId,
      'image_path': imagePath,
      'quantity': quantity,
      'min_quantity': minQuantity,
      'price': price,
      'location': location,
      'barcode': barcode,
      'notes': notes,
      'custom_fields': customFields.isNotEmpty
          ? customFields.entries.map((e) => '${e.key}:${e.value}').join(',')
          : '',
      'tags': tags.join(','),
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }

  ItemModel copyWith({
    String? id,
    String? name,
    String? description,
    String? categoryId,
    String? imagePath,
    int? quantity,
    int? minQuantity,
    double? price,
    String? location,
    String? barcode,
    String? notes,
    Map<String, String>? customFields,
    List<String>? tags,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return ItemModel(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      categoryId: categoryId ?? this.categoryId,
      imagePath: imagePath ?? this.imagePath,
      quantity: quantity ?? this.quantity,
      minQuantity: minQuantity ?? this.minQuantity,
      price: price ?? this.price,
      location: location ?? this.location,
      barcode: barcode ?? this.barcode,
      notes: notes ?? this.notes,
      customFields: customFields ?? this.customFields,
      tags: tags ?? this.tags,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? DateTime.now(),
    );
  }

  factory ItemModel.fromJson(Map<String, dynamic> json) {
    final customFieldsStr = json['custom_fields'] ?? '';
    final customFields = <String, String>{};
    if (customFieldsStr.isNotEmpty) {
      for (final pair in customFieldsStr.split(',')) {
        final parts = pair.split(':');
        if (parts.length == 2) {
          customFields[parts[0].trim()] = parts[1].trim();
        }
      }
    }
    final tagsStr = json['tags'] as String ?? '';
    final tags = tagsStr.isNotEmpty ?
    tagsStr.split(',')
        .map((t) => t.trim())
        .where((t) => t.isNotEmpty)
        .toList() : <String>[];


    return ItemModel(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      quantity: json['quantity'] ?? 0,
      description: json['description'] ?? '',
      categoryId: json['category_id'] ?? '',
      imagePath: json['image_path'],
      minQuantity: json['min_quantity'] as int?,
      price: (json['price'] as num?)?.toDouble(),
      location: json['location'] as String? ?? '',
      barcode: json['barcode'] as String? ?? '',
      notes: json['notes'] as String? ?? '',
      customFields: customFields,
      tags: tags,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
    );
  }

  @override
  String toString() => 'Item(id: $id, name: $name, quantity: $quantity)';
}