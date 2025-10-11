import 'package:flutter/material.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:warung_madura_gmedia/common/gen/assets.gen.dart';
import 'package:warung_madura_gmedia/common/gen/fonts.gen.dart' as gen;
import 'package:warung_madura_gmedia/common/utils/extension/double_extension.dart';
import 'package:warung_madura_gmedia/screen/cart/presentation/controllers/cart_controller.dart';
import 'package:warung_madura_gmedia/screen/cart/presentation/screen/cart_screen.dart';
import 'package:warung_madura_gmedia/screen/profile/presentation/screen/profile_screen.dart';
import 'package:warung_madura_gmedia/theme/color.dart';
import 'package:warung_madura_gmedia/theme/typography.dart';

class Header extends StatelessWidget {
  const Header({super.key, this.onTapSearch});
  final void Function()? onTapSearch;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            'MASPOS',
            style: Font.bold.fs24.blue600.family(gen.FontFamily.montserrat),
          ),
        ),
        Bounceable(
            onTap: onTapSearch,
            child: SvgPicture.asset(Assets.icons.searchIcon.path)),
        16.w.kW,
        Bounceable(
          onTap: () => Get.to(() => const CartScreen()),
          child: SizedBox(
            width: 24.w,
            height: 24.h,
            child: Stack(
              alignment: Alignment.center,
              children: [
                SvgPicture.asset(Assets.icons.cartOutlineIcons.path),
                GetBuilder<CartController>(
                  builder: (cartC) {
                    if (cartC.cartCount == 0) {
                      return const SizedBox.shrink();
                    }
                    return Positioned(
                      right: 0,
                      top: 0,
                      child: Container(
                        width: 14.w,
                        height: 14.h,
                        decoration: const BoxDecoration(
                            color: BaseColor.green600, shape: BoxShape.circle),
                        child: Text(
                          '${cartC.cartCount}',
                          textAlign: TextAlign.center,
                          style: Font.semiBold.fs12.white(),
                        ),
                      ),
                    );
                  },
                )
              ],
            ),
          ),
        ),
        8.w.kW,
        Bounceable(
          onTap: () {
            Get.to(() => const ProfileScreen());
          },
          child: Container(
            width: 32.w,
            height: 32.h,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
            ),
            child: Image.asset(Assets.images.pp.path),
          ),
        )
      ],
    );
  }
}
