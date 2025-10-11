import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:warung_madura_gmedia/common/gen/assets.gen.dart';
import 'package:warung_madura_gmedia/common/utils/extension/double_extension.dart';
import 'package:warung_madura_gmedia/common/widgets/button.dart';
import 'package:warung_madura_gmedia/screen/product/presentation/widgets/bs_add_product.dart';
import 'package:warung_madura_gmedia/theme/typography.dart';

class BsConfirmSuccess extends StatelessWidget {
  const BsConfirmSuccess({
    super.key,
    required this.isCategory,
  });
  final bool isCategory;

  /// Static function to show modal
  static Future<void> show(
    BuildContext context, {
    required bool isCategory,
  }) async {
    return showModalBottomSheet<void>(
      context: context,
      useSafeArea: true,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => BsConfirmSuccess(
        isCategory: isCategory,
      ),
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
              Assets.icons.confirmSuccessIcon.path,
              height: 102.h,
            ),
            24.h.kH,
            Text(
              'Yeay, Berhasil!',
              style: Font.bold.fs20.grayscale800(),
            ),
            8.h.kH,
            Text(
              isCategory
                  ? 'Kategori baru sudah terbentuk. Yuk, mulai\ntambahkan produknya!'
                  : 'Produk kamu sudah masuk daftar! Yuk,\ntambahin lagi.',
              textAlign: TextAlign.center,
              style: Font.regular.fs16.grayscale600(),
            ),
            24.h.kH,
            Row(
              children: [
                Expanded(
                  child: Button(
                    onPressed: () {
                      Get.back();
                    },
                    text: isCategory ? 'Nanti aja' : 'Kembali',
                    outline: true,
                  ),
                ),
                24.w.kW,
                Expanded(
                  child: Button(
                    onPressed: () async {
                      Get.back();
                      await .5.delay();
                      BsAddProduct.show(Get.context!);
                    },
                    text: 'Tambah Produk',
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
