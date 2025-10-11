import 'package:get/get.dart';
import 'package:warung_madura_gmedia/common/data/model/user_model.dart';
import 'package:warung_madura_gmedia/common/widgets/toast_custom.dart';
import 'package:warung_madura_gmedia/injector.dart';
import 'package:warung_madura_gmedia/screen/profile/domain/repositories/profile_repository.dart';

enum ProfileStatus {
  initial,
  loading,
  success,
  error,
}

class ProfileController extends GetxController {
  final ProfileRepository profileRepository;
  ProfileController({required this.profileRepository});

  static ProfileController get to => Get.isRegistered<ProfileController>()
      ? Get.find<ProfileController>()
      : Get.put(
          ProfileController(profileRepository: injector<ProfileRepository>()));

  var status = ProfileStatus.initial.obs;

  UserModel? userModel;

  @override
  void onInit() {
    ever(status, _handleStatusChange);
    super.onInit();
  }

  Future<void> _handleStatusChange(ProfileStatus status) async {}

  Future<void> getMe() async {
    status.value = ProfileStatus.loading;

    final response = await profileRepository.getMe();

    if (response.error) {
      status.value = ProfileStatus.error;
      CustomToast.error(message: response.message);
      return;
    }

    userModel = response.data;
    // CustomToast.showToast(message: response.message);
    status.value = ProfileStatus.success;
    update();
  }
}
