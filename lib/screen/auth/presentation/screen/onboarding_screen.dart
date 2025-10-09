import 'package:flutter/material.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:warung_madura_gmedia/common/utils/extension/double_extension.dart';
import 'package:warung_madura_gmedia/screen/auth/presentation/screen/login_screen.dart';
import 'package:warung_madura_gmedia/screen/auth/presentation/widgets/arrow_animated_widget.dart';
import 'package:warung_madura_gmedia/screen/auth/presentation/widgets/background_gradient_widget.dart';
import 'package:warung_madura_gmedia/screen/auth/presentation/widgets/image_background_widget.dart';
import 'package:warung_madura_gmedia/theme/color.dart';
import 'package:warung_madura_gmedia/theme/typography.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Stack(
          fit: StackFit.expand,
          children: [
            const BackgroundGradientWidget(
              stops: [.3, 1],
            ),
            _buildContent(),
            _buildStartButton(),
          ],
        ),
      ),
    );
  }

  // ---------------------------
  // Content Section
  // ---------------------------
  Widget _buildContent() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        32.h.kH,
        _buildTitle(),
        3.h.kH,
        _buildImageBackground(),
      ],
    );
  }

  Widget _buildTitle() {
    return Text.rich(
      TextSpan(
        children: [
          TextSpan(
            text: 'Kasir Pintar, Bisnis Lancar!\nYuk, Coba ',
            style: Font.regular.fs28.grayscale800(),
          ),
          TextSpan(
            text: 'MASPOS',
            style: Font.bold.fs32.blue600(),
          ),
        ],
      ),
      textAlign: TextAlign.center,
    );
  }

  // ---------------------------
  // Image Background Layer
  // ---------------------------
  Widget _buildImageBackground() {
    return Expanded(
      child: Stack(
        fit: StackFit.expand,
        children: [
          const ImageBackgroundWidget(),
          _buildForegroundFade(),
        ],
      ),
    );
  }

  Widget _buildForegroundFade() {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Colors.white.withOpacity(1),
            Colors.white.withOpacity(.5),
            Colors.white.withOpacity(0),
          ],
          stops: const [0.0, 0.4, 1.0],
        ),
      ),
    );
  }

  // ---------------------------
  // Start Button
  // ---------------------------
  Widget _buildStartButton() {
    return Positioned(
      bottom: 80.h,
      left: 24.w,
      right: 24.w,
      child: Bounceable(
        onTap: () => Get.to(() => const LoginScreen()),
        child: Container(
          width: Get.width,
          padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 14.5.w),
          decoration: BoxDecoration(
            color: BaseColor.blue500,
            borderRadius: BorderRadius.circular(8.r),
          ),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  'Yuk mulai cobain',
                  style: Font.medium.fs16.grayscale50(),
                ),
              ),
              const ArrowAnimated(),
            ],
          ),
        ),
      ),
    );
  }
}
