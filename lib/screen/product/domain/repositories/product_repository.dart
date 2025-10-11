import 'dart:io';
import 'package:warung_madura_gmedia/common/data/model/product_model.dart';
import 'package:warung_madura_gmedia/common/services/network/api_response.dart';

abstract class ProductRepository {
  Future<ApiResponse<dynamic>> createProduct({
    required String categoryId,
    required String name,
    required int price,
    required File picture,
  });
  Future<ApiResponse<dynamic>> updateProduct({
    required String id,
    required String categoryId,
    required String name,
    required int price,
    File? picture,
  });
  Future<ApiResponse<dynamic>> deleteProduct({required String id});
  Future<ApiResponse<List<ProductModel>>> getProduct();
  Future<ApiResponse<ProductModel>> getProductDetail({required String id});
}
