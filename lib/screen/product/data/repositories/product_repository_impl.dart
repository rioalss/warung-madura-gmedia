import 'dart:io';

import 'package:dio/dio.dart';
import 'package:path/path.dart' as path;
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import 'package:warung_madura_gmedia/common/data/model/product_model.dart';
import 'package:warung_madura_gmedia/common/services/network/api_response.dart';
import 'package:warung_madura_gmedia/common/services/network/interceptors/handling_interceptor.dart';
import 'package:warung_madura_gmedia/common/services/network/interceptors/token_interceptor.dart';
import 'package:warung_madura_gmedia/common/services/network/network_client.dart';
import 'package:warung_madura_gmedia/common/services/network/url.dart';
import 'package:warung_madura_gmedia/common/utils/constants/api_constant.dart';
import 'package:warung_madura_gmedia/screen/product/domain/repositories/product_repository.dart';

class ProductRepositoryImpl extends ProductRepository {
  final NetworkClient _client = NetworkClient(
    dioClient: Dio(BaseOptions(baseUrl: Url.baseURL)),
    interceptors: [
      PrettyDioLogger(requestBody: true),
      TokenInterceptor(),
      HandlingInterceptor()
    ],
  );

  @override
  Future<ApiResponse<dynamic>> createProduct({
    required String categoryId,
    required String name,
    required int price,
    required File picture,
  }) async {
    try {
      FormData data = FormData.fromMap({
        ApiConstant.categoryId: categoryId,
        ApiConstant.name: name,
        ApiConstant.price: price,
        ApiConstant.picture: await MultipartFile.fromFile(
          picture.path,
          filename: path.basename(picture.path),
        ),
      });

      final response = await _client.post(
          endpoint: Url.product(ProductEndpoint.createProduct), data: data);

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
  Future<ApiResponse<List<ProductModel>>> getProduct() async {
    try {
      final response = await _client.get(
        endpoint: Url.product(ProductEndpoint.getProduct),
      );

      ApiResponse<List<ProductModel>> apiResponse = ApiResponse(
          data: (response.data[ApiConstant.data] as Iterable)
              .map((e) => ProductModel.fromJson(e))
              .toList(),
          code: response.statusCode!,
          message: response.data[ApiConstant.message],
          error: false);

      return apiResponse;
    } on DioException catch (e) {
      return _client.errorParser(e);
    } catch (e) {
      ApiResponse<List<ProductModel>> response =
          ApiResponse(code: 500, message: e.toString(), error: true);

      return response;
    }
  }

  @override
  Future<ApiResponse> deleteProduct({required String id}) async {
    try {
      final response = await _client.delete(
        endpoint: Url.product(ProductEndpoint.deleteProductById, idProduct: id),
      );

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
  Future<ApiResponse<ProductModel>> getProductDetail(
      {required String id}) async {
    try {
      final response = await _client.get(
        endpoint: Url.product(ProductEndpoint.getProductById, idProduct: id),
      );

      ApiResponse<ProductModel> apiResponse = ApiResponse(
          data: ProductModel.fromJson(
            response.data[ApiConstant.data],
          ),
          code: response.statusCode!,
          message: response.data[ApiConstant.message],
          error: false);

      return apiResponse;
    } on DioException catch (e) {
      return _client.errorParser(e);
    } catch (e) {
      ApiResponse<ProductModel> response =
          ApiResponse(code: 500, message: e.toString(), error: true);

      return response;
    }
  }

  @override
  Future<ApiResponse> updateProduct({
    required String id,
    required String categoryId,
    required String name,
    required int price,
    File? picture,
  }) async {
    try {
      FormData data = FormData.fromMap({
        ApiConstant.method: ApiConstant.put,
        ApiConstant.categoryId: categoryId,
        ApiConstant.name: name,
        ApiConstant.price: price,
        ApiConstant.picture:
            (picture == null || picture.path.toLowerCase().startsWith('http'))
                ? null
                : await MultipartFile.fromFile(
                    picture.path,
                    filename: path.basename(picture.path),
                  ),
      });

      final response = await _client.post(
          endpoint:
              Url.product(ProductEndpoint.updateProductById, idProduct: id),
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
