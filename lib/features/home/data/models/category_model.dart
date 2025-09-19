import 'package:e_commerce/features/home/domain/entities/category.dart';

class CategoryModel extends Category {
  CategoryModel({
    required super.id,
    required super.name,
    required super.iconUrl,
  });

  factory CategoryModel.fromJson(Map<String, dynamic> json, String id) {
    return CategoryModel(
      id: id,
      name: Map<String, String>.from(json['name'] ?? {}),
      iconUrl: json['iconUrl'] ?? '',
    );
  }
}
