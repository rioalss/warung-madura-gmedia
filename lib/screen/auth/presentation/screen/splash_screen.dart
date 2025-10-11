import 'package:flutter/material.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:warung_madura_gmedia/common/gen/assets.gen.dart';
import 'package:warung_madura_gmedia/common/services/local/local_storage.dart';
import 'package:warung_madura_gmedia/common/utils/extension/double_extension.dart';
import 'package:warung_madura_gmedia/screen/auth/presentation/screen/login_screen.dart';
import 'package:warung_madura_gmedia/screen/auth/presentation/screen/onboarding_screen.dart';
import 'package:warung_madura_gmedia/screen/home/presentation/screen/home_screen.dart';
import 'package:warung_madura_gmedia/screen/profile/presentation/controllers/profile_controller.dart';
import 'package:warung_madura_gmedia/theme/color.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      FlutterNativeSplash.remove();

      await Future.delayed(const Duration(seconds: 2));
      final storage = LocalStorage.instance;

      final isFirst = await storage.isFirstInstall;
      final token = await storage.token;

      if (isFirst) {
        // First install
        await storage.setFirstInstall(true);
        Get.offAll(() => const OnboardingScreen());
      } else if (token.isEmpty) {
        // Not logged in
        Get.offAll(() => const LoginScreen());
      } else {
        // Logged in
        ProfileController.to.getMe();
        Get.offAll(() => const HomeScreen());
      }
    });

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SvgPicture.asset(
                  Assets.logo.logoSvg.path,
                  width: Get.width * .25,
                ),
                20.h.kH,
                const SpinKitThreeBounce(
                  color: BaseColor.blue500,
                  size: 20,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
