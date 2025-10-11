import 'package:warung_madura_gmedia/common/data/model/user_model.dart';
import 'package:warung_madura_gmedia/common/services/network/api_response.dart';

abstract class ProfileRepository {
  Future<ApiResponse<UserModel>> getMe();
}
