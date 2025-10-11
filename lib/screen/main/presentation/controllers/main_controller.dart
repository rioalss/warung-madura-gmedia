import 'package:get/get.dart';
import 'package:warung_madura_gmedia/common/data/enum/enum_bottom_nav.dart';
import 'package:warung_madura_gmedia/screen/home/presentation/screen/home_screen.dart';
import 'package:warung_madura_gmedia/screen/profile/presentation/screen/profile_screen.dart';

class MainController extends GetxController {
  static MainController get to => Get.isRegistered<MainController>()
      ? Get.find()
      : Get.put(MainController());

  // Gunakan enum, bukan int
  var currentPage = EnumBottomNavPage.home.obs;

  void changeTab(EnumBottomNavPage page) {
    currentPage.value = page;
    switch (page) {
      case EnumBottomNavPage.home:
        Get.offAll(() => const HomeScreen(),
            transition: Transition.noTransition);
        break;
      case EnumBottomNavPage.profile:
        Get.offAll(() => const ProfileScreen(),
            transition: Transition.noTransition);
        break;
      default:
    }
  }

  int get currentIndex => EnumBottomNavPage.values.indexOf(currentPage.value);
}
