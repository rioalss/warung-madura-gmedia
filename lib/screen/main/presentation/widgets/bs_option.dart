import 'package:flutter/material.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:gradient_borders/box_borders/gradient_box_border.dart';
import 'package:warung_madura_gmedia/common/gen/assets.gen.dart';
import 'package:warung_madura_gmedia/common/utils/extension/double_extension.dart';
import 'package:warung_madura_gmedia/screen/category/presentation/widgets/bs_add_category.dart';
import 'package:warung_madura_gmedia/screen/product/presentation/widgets/bs_add_product.dart';
import 'package:warung_madura_gmedia/theme/color.dart';
import 'package:warung_madura_gmedia/theme/typography.dart';

class BsOption extends StatelessWidget {
  const BsOption({
    super.key,
  });

  /// Static function to show modal
  static Future<void> show(BuildContext context) async {
    return showModalBottomSheet<void>(
      context: context,
      useSafeArea: true,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => const BsOption(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.all(24.r),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(24.r),
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SvgPicture.asset(Assets.icons.dragLineBsIcon.path),
            24.h.kH,
            Row(
              children: [
                Expanded(
                  child: _card(
                    title: 'Kategori',
                    subtitle: 'Buat menu produk lebih rapi',
                    onTap: () async {
                      Get.back();
                      await .5.delay();
                      BsAddCategory.show(Get.context!);
                    },
                  ),
                ),
                24.w.kW,
                Expanded(
                  child: _card(
                    title: 'Produk',
                    subtitle: 'Tambahin makanan atau minuman ',
                    onTap: () async {
                      Get.back();
                      await .5.delay();
                      BsAddProduct.show(Get.context!);
                    },
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }

  Widget _card(
      {required String title,
      required String subtitle,
      required void Function()? onTap}) {
    return Bounceable(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(16.r),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24.r),
          border: const GradientBoxBorder(
            gradient: LinearGradient(
              begin: Alignment.bottomCenter,
              end: Alignment.topCenter,
              colors: [
                BaseColor.blue100,
                BaseColor.blue400,
              ],
            ),
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                SvgPicture.asset(
                  Assets.icons.plusBigIcons.path,
                  height: 24.h,
                  fit: BoxFit.scaleDown,
                  colorFilter:
                      const ColorFilter.mode(BaseColor.gray, BlendMode.srcIn),
                ),
                12.w.kW,
                Expanded(
                  child: Text(
                    title,
                    style: Font.bold.fs16.grayscale950(),
                  ),
                )
              ],
            ),
            10.5.h.kH,
            Text(
              subtitle,
              textAlign: TextAlign.left,
              style: Font.regular.fs14.grayscale500(),
            )
          ],
        ),
      ),
    );
  }
}
