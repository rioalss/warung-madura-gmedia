import 'package:dio/dio.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import 'package:warung_madura_gmedia/common/data/model/category_model.dart';
import 'package:warung_madura_gmedia/common/services/network/api_response.dart';
import 'package:warung_madura_gmedia/common/services/network/interceptors/handling_interceptor.dart';
import 'package:warung_madura_gmedia/common/services/network/interceptors/token_interceptor.dart';
import 'package:warung_madura_gmedia/common/services/network/network_client.dart';
import 'package:warung_madura_gmedia/common/services/network/url.dart';
import 'package:warung_madura_gmedia/common/utils/constants/api_constant.dart';
import 'package:warung_madura_gmedia/screen/category/domain/repositories/category_repository.dart';

class CategoryRepositoryImpl extends CategoryRepository {
  final NetworkClient _client = NetworkClient(
    dioClient: Dio(BaseOptions(baseUrl: Url.baseURL)),
    interceptors: [
      PrettyDioLogger(requestBody: true),
      TokenInterceptor(),
      HandlingInterceptor()
    ],
  );

  @override
  Future<ApiResponse<dynamic>> createCategory(
      {required String category}) async {
    try {
      FormData data = FormData.fromMap({
        ApiConstant.name: category,
      });

      final response = await _client.post(
          endpoint: Url.category(CategoryEndpoint.createCategory), data: data);

      ApiResponse<dynamic> apiResponse = ApiResponse(
          data: response.data,
          code: response.statusCode!,
          message: response.data[ApiConstant.message],
          error: false);

      return apiResponse;
    } on DioException catch (e) {
      return _client.errorParser(e);
    } catch (e) {
      ApiResponse<String> response =
          ApiResponse(code: 500, message: e.toString(), error: true);

      return response;
    }
  }

  @override
  Future<ApiResponse<List<CategoryModel>>> getCategory() async {
    try {
      final response = await _client.get(
        endpoint: Url.category(CategoryEndpoint.getCategory),
      );

      ApiResponse<List<CategoryModel>> apiResponse = ApiResponse(
          data: (response.data[ApiConstant.data] as Iterable)
              .map((e) => CategoryModel.fromJson(e))
              .toList(),
          code: response.statusCode!,
          message: response.data[ApiConstant.message],
          error: false);

      return apiResponse;
    } on DioException catch (e) {
      return _client.errorParser(e);
    } catch (e) {
      ApiResponse<List<CategoryModel>> response =
          ApiResponse(code: 500, message: e.toString(), error: true);

      return response;
    }
  }

  @override
  Future<ApiResponse> deleteCategory({required String id}) async {
    try {
      FormData data = FormData.fromMap({
        ApiConstant.method: ApiConstant.delete,
      });

      final response = await _client.post(
          endpoint:
              Url.category(CategoryEndpoint.createCategory, idCategory: id),
          data: data);

      ApiResponse<dynamic> apiResponse = ApiResponse(
          data: response.data,
          code: response.statusCode!,
          message: response.data[ApiConstant.message],
          error: false);

      return apiResponse;
    } on DioException catch (e) {
      return _client.errorParser(e);
    } catch (e) {
      ApiResponse<String> response =
          ApiResponse(code: 500, message: e.toString(), error: true);

      return response;
    }
  }

  @override
  Future<ApiResponse<CategoryModel>> getCategoryDetail(
      {required String id}) async {
    try {
      final response = await _client.get(
        endpoint: Url.category(CategoryEndpoint.getCategory, idCategory: id),
      );

      ApiResponse<CategoryModel> apiResponse = ApiResponse(
          data: CategoryModel.fromJson(
            response.data[ApiConstant.data],
          ),
          code: response.statusCode!,
          message: response.data[ApiConstant.message],
          error: false);

      return apiResponse;
    } on DioException catch (e) {
      return _client.errorParser(e);
    } catch (e) {
      ApiResponse<CategoryModel> response =
          ApiResponse(code: 500, message: e.toString(), error: true);

      return response;
    }
  }

  @override
  Future<ApiResponse> updateCategory(
      {required String id, required String category}) async {
    try {
      FormData data = FormData.fromMap({
        ApiConstant.method: ApiConstant.put,
        ApiConstant.name: category,
      });

      final response = await _client.post(
          endpoint:
              Url.category(CategoryEndpoint.createCategory, idCategory: id),
          data: data);

      ApiResponse<dynamic> apiResponse = ApiResponse(
          data: response.data,
          code: response.statusCode!,
          message: response.data[ApiConstant.message],
          error: false);

      return apiResponse;
    } on DioException catch (e) {
      return _client.errorParser(e);
    } catch (e) {
      ApiResponse<String> response =
          ApiResponse(code: 500, message: e.toString(), error: true);

      return response;
    }
  }
}
