import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:warung_madura_gmedia/common/gen/assets.gen.dart';
import 'package:warung_madura_gmedia/common/utils/extension/double_extension.dart';
import 'package:warung_madura_gmedia/common/widgets/button.dart';
import 'package:warung_madura_gmedia/common/widgets/input.dart';
import 'package:warung_madura_gmedia/screen/category/presentation/controllers/category_controller.dart';
import 'package:warung_madura_gmedia/theme/typography.dart';

class BsAddCategory extends StatefulWidget {
  const BsAddCategory({
    super.key,
  });

  /// Static function to show modal
  static Future<void> show(BuildContext context) async {
    return showModalBottomSheet<void>(
      context: context,
      useSafeArea: true,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => const BsAddCategory(),
    );
  }

  @override
  State<BsAddCategory> createState() => _BsAddCategoryState();
}

class _BsAddCategoryState extends State<BsAddCategory> {
  final _category = TextEditingController();
  final _key = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return GetBuilder<CategoryController>(builder: (categoryC) {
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
          child: Form(
            key: _key,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SvgPicture.asset(Assets.icons.dragLineBsIcon.path),
                24.h.kH,
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Tambah Kategori',
                    style: Font.bold.fs20.grayscale800(),
                  ),
                ),
                14.h.kH,
                Input(
                  controller: _category,
                  label: 'Kategori',
                  hint: 'Cth: Makanan manis',
                  validator: (value) {
                    final input = value?.trim().toLowerCase();
                    if (input == null || input.isEmpty) {
                      return 'Kategori tidak boleh kosong.';
                    }

                    final isDuplicate = categoryC.listCategory.any(
                      (e) => (e.name ?? '').toLowerCase() == input,
                    );

                    if (isDuplicate) {
                      return 'Kategori ini sudah tersedia.';
                    }

                    return null;
                  },
                ),
                30.h.kH,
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
                    Obx(() {
                      if (categoryC.status.value == CategoryStatus.loading) {
                        return const Expanded(child: LoadingButton());
                      }
                      return Expanded(
                        child: Button(
                          onPressed: () async {
                            if (_key.currentState?.validate() ?? false) {
                              Get.back();
                              await .5.delay();
                              categoryC.createCategory(name: _category.text);
                            }
                          },
                          text: 'Tambah',
                        ),
                      );
                    }),
                  ],
                ),
                Padding(
                    padding: EdgeInsets.only(
                        bottom: MediaQuery.of(context).viewInsets.bottom))
              ],
            ),
          ),
        ),
      );
    });
  }
}
