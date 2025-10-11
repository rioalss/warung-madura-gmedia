import 'package:dio/dio.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import 'package:warung_madura_gmedia/common/data/model/user_model.dart';
import 'package:warung_madura_gmedia/common/services/network/api_response.dart';
import 'package:warung_madura_gmedia/common/services/network/interceptors/handling_interceptor.dart';
import 'package:warung_madura_gmedia/common/services/network/interceptors/token_interceptor.dart';
import 'package:warung_madura_gmedia/common/services/network/network_client.dart';
import 'package:warung_madura_gmedia/common/services/network/url.dart';
import 'package:warung_madura_gmedia/common/utils/constants/api_constant.dart';
import 'package:warung_madura_gmedia/screen/profile/domain/repositories/profile_repository.dart';

class ProfileRepositoryImpl extends ProfileRepository {
  final NetworkClient _client = NetworkClient(
    dioClient: Dio(BaseOptions(baseUrl: Url.baseURL)),
    interceptors: [
      PrettyDioLogger(requestBody: true),
      TokenInterceptor(),
      HandlingInterceptor()
    ],
  );

  @override
  Future<ApiResponse<UserModel>> getMe() async {
    try {
      final response = await _client.post(
        endpoint: Url.profile(ProfileEndpoint.getProfile),
      );

      ApiResponse<UserModel> apiResponse = ApiResponse(
          data: UserModel.fromJson(
            response.data[ApiConstant.data],
          ),
          code: response.statusCode!,
          message: response.data[ApiConstant.message],
          error: false);

      return apiResponse;
    } on DioException catch (e) {
      return _client.errorParser(e);
    } catch (e) {
      ApiResponse<UserModel> response =
          ApiResponse(code: 500, message: e.toString(), error: true);

      return response;
    }
  }
}
