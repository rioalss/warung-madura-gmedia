import 'package:get/get.dart';
import 'package:warung_madura_gmedia/common/data/enum/enum_bottom_nav.dart';
import 'package:warung_madura_gmedia/common/services/local/local_storage.dart';
import 'package:warung_madura_gmedia/common/utils/constants/storage_key.dart';
import 'package:warung_madura_gmedia/common/widgets/toast_custom.dart';
import 'package:warung_madura_gmedia/injector.dart';
import 'package:warung_madura_gmedia/screen/auth/domain/repositories/auth_repository.dart';
import 'package:warung_madura_gmedia/screen/auth/presentation/screen/login_screen.dart';
import 'package:warung_madura_gmedia/screen/home/presentation/screen/home_screen.dart';
import 'package:warung_madura_gmedia/screen/main/presentation/controllers/main_controller.dart';

enum AuthStatus {
  initial,
  loading,
  loginSuccess,
  logoutSuccess,
  error,
}

class AuthController extends GetxController {
  final AuthRepository authRepository;
  AuthController({required this.authRepository});

  static AuthController get to => Get.isRegistered<AuthController>()
      ? Get.find<AuthController>()
      : Get.put(AuthController(authRepository: injector<AuthRepository>()));

  var status = AuthStatus.initial.obs;

  // Login
  String _token = "";

  @override
  void onInit() {
    ever(status, _handleStatusChange);
    super.onInit();
  }

  Future<void> _handleStatusChange(AuthStatus status) async {
    if (status == AuthStatus.loginSuccess) {
      await LocalStorage.instance.setData<String>(StorageKey.token, _token);
      MainController.to.currentPage = EnumBottomNavPage.home.obs;
      Get.offAll(
        () => const HomeScreen(),
        transition: Transition.fade,
        duration: .5.seconds,
      );
      return;
    }
    if (status == AuthStatus.logoutSuccess) {
      Get.offAll(() => const LoginScreen());
      return;
    }
  }

  Future<void> login({
    required String email,
    required String password,
  }) async {
    status.value = AuthStatus.loading;

    final response = await authRepository.login(
      email: email,
      password: password,
    );

    if (response.error) {
      status.value = AuthStatus.error;
      CustomToast.error(message: response.message);
      return;
    }
    _token = response.data ?? "";
    status.value = AuthStatus.loginSuccess;
  }

  Future<void> logout() async {
    status.value = AuthStatus.loading;

    final response = await authRepository.logout();

    if (response.error) {
      CustomToast.error(message: response.message);
      status.value = AuthStatus.error;
      return;
    }
    CustomToast.showToast(message: response.message);
    status.value = AuthStatus.logoutSuccess;
  }
}
