import 'package:hive/hive.dart';
import 'package:warung_madura_gmedia/common/utils/functions.dart';

part 'product_model.g.dart';

@HiveType(typeId: 2)
class ProductModel {
  @HiveField(0)
  final String? id;

  @HiveField(1)
  final String? categoryId;

  @HiveField(2)
  final String? name;

  @HiveField(3)
  final int? price;

  @HiveField(4)
  final String? pictureUrl;

  @HiveField(5)
  final DateTime? createdAt;

  @HiveField(6)
  final DateTime? updatedAt;

  @HiveField(7)
  final DateTime? deletedAt;

  ProductModel({
    this.id,
    this.categoryId,
    this.name,
    this.price,
    this.pictureUrl,
    this.createdAt,
    this.updatedAt,
    this.deletedAt,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json["id"],
      categoryId: json["category_id"],
      name: json["name"],
      price: json["price"],
      pictureUrl: json["picture_url"],
      createdAt: parseDate(json["created_at"]),
      updatedAt: parseDate(json["updated_at"]),
      deletedAt: parseDate(json["deleted_at"]),
    );
  }

  Map<String, dynamic> toJson() => {
        "id": id,
        "category_id": categoryId,
        "name": name,
        "price": price,
        "picture_url": pictureUrl,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
        "deleted_at": deletedAt,
      };
}
