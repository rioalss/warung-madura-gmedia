import 'package:flutter/material.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:gradient_borders/box_borders/gradient_box_border.dart';
import 'package:warung_madura_gmedia/common/data/enum/enum_bottom_nav.dart';
import 'package:warung_madura_gmedia/common/gen/assets.gen.dart';
import 'package:warung_madura_gmedia/screen/main/presentation/controllers/main_controller.dart';
import 'package:warung_madura_gmedia/screen/main/presentation/widgets/bs_option.dart';
import 'package:warung_madura_gmedia/theme/color.dart';

class BottomNavWidget extends StatelessWidget {
  const BottomNavWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return SafeArea(
        child: Container(
          height: 63.h,
          decoration: BoxDecoration(
            color: Colors.transparent,
            image: DecorationImage(
              image: Image.asset(Assets.images.navBg.path).image,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(.1),
                offset: const Offset(0, -1),
                blurRadius: 50,
              ),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildNavItem(
                page: EnumBottomNavPage.home,
                iconPath: Assets.icons.homeIcon.path,
                isActive: MainController.to.currentPage.value ==
                    EnumBottomNavPage.home,
                onTap: () {
                  MainController.to.changeTab(EnumBottomNavPage.home);
                },
              ),
              _buildCenterButton(),
              _buildNavItem(
                page: EnumBottomNavPage.profile,
                iconPath: Assets.icons.personIcon.path,
                isActive: MainController.to.currentPage.value ==
                    EnumBottomNavPage.profile,
                onTap: () {
                  MainController.to.changeTab(EnumBottomNavPage.profile);
                },
              ),
            ],
          ),
        ),
      );
    });
  }

  Widget _buildNavItem({
    required EnumBottomNavPage page,
    required String iconPath,
    required bool isActive,
    required VoidCallback onTap,
  }) {
    return Expanded(
      child: Bounceable(
        onTap: onTap,
        child: SvgPicture.asset(
          iconPath,
          width: 24.w,
          height: 24.h,
          fit: BoxFit.scaleDown,
          colorFilter: ColorFilter.mode(
            isActive ? BaseColor.blue500 : Colors.black,
            BlendMode.srcIn,
          ),
        ),
      ),
    );
  }

  Widget _buildCenterButton() {
    return Bounceable(
      onTap: () {
        BsOption.show(Get.context!);
      },
      child: Container(
        width: 109.w,
        height: 46.h,
        padding: EdgeInsets.symmetric(horizontal: 45.17.w, vertical: 13.67.h),
        decoration: BoxDecoration(
          border: const GradientBoxBorder(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [BaseColor.blue100, BaseColor.blue600],
            ),
            width: .5,
          ),
          borderRadius: BorderRadius.circular(12.r),
          color: BaseColor.blue500,
        ),
        child: SvgPicture.asset(Assets.icons.plusBigIcons.path),
      ),
    );
  }
}
