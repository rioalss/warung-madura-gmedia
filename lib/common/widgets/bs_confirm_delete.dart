import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:warung_madura_gmedia/common/gen/assets.gen.dart';
import 'package:warung_madura_gmedia/common/utils/extension/double_extension.dart';
import 'package:warung_madura_gmedia/common/widgets/button.dart';
import 'package:warung_madura_gmedia/screen/category/presentation/controllers/category_controller.dart';
import 'package:warung_madura_gmedia/screen/product/presentation/controllers/product_controller.dart';
import 'package:warung_madura_gmedia/theme/color.dart';
import 'package:warung_madura_gmedia/theme/typography.dart';

class BsConfirmDelete extends StatelessWidget {
  const BsConfirmDelete({
    super.key,
    required this.isCategory,
    required this.id,
  });
  final String id;
  final bool isCategory;

  /// Static function to show modal
  static Future<void> show(
    BuildContext context, {
    required bool isCategory,
    required String id,
  }) async {
    return showModalBottomSheet<void>(
      context: context,
      useSafeArea: true,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => BsConfirmDelete(
        isCategory: isCategory,
        id: id,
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
            const Icon(
              Icons.delete_outlined,
              color: BaseColor.red600,
              size: 50,
            ),
            24.h.kH,
            Text(
              'Hapus ${isCategory ? "Kategori" : "Produk"}?',
              style: Font.bold.fs20.grayscale800(),
              textAlign: TextAlign.center,
            ),
            8.h.kH,
            Text(
              isCategory
                  ? 'Kategori ini akan dihapus secara permanen.\nSemua produk di dalamnya juga akan ikut terhapus.'
                  : 'Apakah kamu yakin ingin menghapus produk ini?\nTindakan ini tidak dapat dibatalkan.',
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
                    text: 'Kembali',
                    outline: true,
                  ),
                ),
                24.w.kW,
                Obx(() {
                  if (CategoryController.to.status.value ==
                          CategoryStatus.loading ||
                      ProductController.to.status.value ==
                          ProductStatus.loading) {
                    return const Expanded(child: LoadingButton());
                  }
                  return Expanded(
                    child: Button(
                      onPressed: () async {
                        Get.back();
                        await .5.delay();
                        if (isCategory) {
                          CategoryController.to.deleteCategory(id: id);
                        } else {
                          ProductController.to.deleProduct(id: id);
                        }
                      },
                      text: 'Hapus Produk',
                    ),
                  );
                }),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
