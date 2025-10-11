import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:warung_madura_gmedia/common/gen/assets.gen.dart';
import 'package:warung_madura_gmedia/common/utils/extension/double_extension.dart';
import 'package:warung_madura_gmedia/common/widgets/button.dart';
import 'package:warung_madura_gmedia/theme/typography.dart';

class BsConfirm extends StatelessWidget {
  const BsConfirm({
    super.key,
  });

  /// Static function to show modal
  static Future<bool?> show(BuildContext context) async {
    return await showModalBottomSheet<bool?>(
      context: context,
      useSafeArea: true,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => const BsConfirm(),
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
            SvgPicture.asset(
              Assets.icons.logout.path,
              height: 100,
            ),
            10.h.kH,
            Text(
              'Keluar dari Akun?',
              style: Font.bold.fs16.grayscale950(),
              textAlign: TextAlign.center,
            ),
            6.h.kH,
            Text(
              'Anda akan keluar dari akun ini. Semua\nsesi aktif akan diakhiri.',
              style: Font.regular.fs14.grayscale500(),
              textAlign: TextAlign.center,
            ),
            20.h.kH,
            Row(
              children: [
                Expanded(
                  child: Button(
                    onPressed: () {
                      Get.back();
                    },
                    text: 'Batal',
                    outline: true,
                  ),
                ),
                24.w.kW,
                Expanded(
                  child: Button(
                    onPressed: () async {
                      Get.back(result: true);
                    },
                    text: 'Ya, keluar',
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
