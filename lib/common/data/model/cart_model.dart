import 'package:hive/hive.dart';
import 'package:warung_madura_gmedia/common/data/model/product_model.dart';

part 'cart_model.g.dart';

@HiveType(typeId: 1)
class CartModel extends HiveObject {
  @HiveField(0)
  String id;

  @HiveField(1)
  ProductModel product;

  @HiveField(2)
  int quantity;

  CartModel({
    required this.id,
    required this.product,
    this.quantity = 1,
  });
}
