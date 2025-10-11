import 'package:warung_madura_gmedia/common/services/network/api_response.dart';

abstract class AuthRepository {
  Future<ApiResponse<String>> login(
      {required String email, required String password});
  Future<ApiResponse<dynamic>> logout();
}
