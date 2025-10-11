import 'package:dio/dio.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import 'package:warung_madura_gmedia/common/services/local/local_storage.dart';
import 'package:warung_madura_gmedia/common/services/network/api_response.dart';
import 'package:warung_madura_gmedia/common/services/network/interceptors/handling_interceptor.dart';
import 'package:warung_madura_gmedia/common/services/network/interceptors/token_interceptor.dart';
import 'package:warung_madura_gmedia/common/services/network/network_client.dart';
import 'package:warung_madura_gmedia/common/services/network/url.dart';
import 'package:warung_madura_gmedia/common/utils/constants/api_constant.dart';
import 'package:warung_madura_gmedia/screen/auth/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl extends AuthRepository {
  final NetworkClient _client = NetworkClient(
    dioClient: Dio(BaseOptions(baseUrl: Url.baseURL)),
    interceptors: [
      PrettyDioLogger(requestBody: true),
      TokenInterceptor(),
      HandlingInterceptor()
    ],
  );

  @override
  Future<ApiResponse<String>> login({
    required String email,
    required String password,
  }) async {
    try {
      FormData data = FormData.fromMap({
        ApiConstant.email: email,
        ApiConstant.password: password,
      });

      final response = await _client.post(
          endpoint: Url.auth(AuthEndpoint.login), data: data);

      ApiResponse<String> apiResponse = ApiResponse(
          data: response.data[ApiConstant.data][ApiConstant.token],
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
  Future<ApiResponse<dynamic>> logout() async {
    try {
      await LocalStorage.instance.deleteData();

      return ApiResponse<dynamic>(
        data: null,
        code: 200,
        message: "Logout berhasil",
        error: false,
      );
    } catch (e) {
      return ApiResponse<dynamic>(
        data: null,
        code: 500,
        message: "Logout gagal: ${e.toString()}",
        error: true,
      );
    }
  }
}
