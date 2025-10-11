import 'package:warung_madura_gmedia/common/data/model/category_model.dart';
import 'package:warung_madura_gmedia/common/services/network/api_response.dart';

abstract class CategoryRepository {
  Future<ApiResponse<dynamic>> createCategory({required String category});
  Future<ApiResponse<dynamic>> updateCategory({required String id, required String category});
  Future<ApiResponse<dynamic>> deleteCategory({required String id});
  Future<ApiResponse<List<CategoryModel>>> getCategory();
  Future<ApiResponse<CategoryModel>> getCategoryDetail(
      {required String id});
}
