import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:warung_madura_gmedia/common/gen/assets.gen.dart';
import 'package:warung_madura_gmedia/common/utils/extension/double_extension.dart';
import 'package:warung_madura_gmedia/common/widgets/header.dart';
import 'package:warung_madura_gmedia/common/widgets/input.dart';
import 'package:warung_madura_gmedia/screen/home/presentation/screen/product_sale_screen.dart';
import 'package:warung_madura_gmedia/theme/color.dart';

class PageCustom extends StatelessWidget {
  const PageCustom(
      {super.key,
      required this.slivers,
      required this.onRefresh,
      this.readOnly = false,
      this.autoFocus = false,
      this.onChanged,
      this.searchController});
  final List<Widget> slivers;
  final bool readOnly;
  final bool autoFocus;
  final TextEditingController? searchController;
  final Future<void> Function() onRefresh;
  final void Function(String?)? onChanged;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SizedBox.expand(
        child: Stack(
          children: [
            Positioned(
                right: 0,
                top: 0,
                child: Image.asset(Assets.images.blurRight.path)),
            Positioned(
                left: 0,
                bottom: 0,
                child: Image.asset(Assets.images.blurLeft.path)),
            Positioned.fill(
              child: RefreshIndicator(
                onRefresh: onRefresh,
                child: CustomScrollView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  slivers: [
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: 16.w,
                        ),
                        child: Column(
                          children: [
                            Header(
                              onTapSearch: () {
                                if (readOnly) {
                                  Get.to(() => const ProductSaleScreen(
                                      withSearch: true));
                                }
                              },
                            ),
                            32.h.kH,
                            Input(
                              controller: searchController,
                              hint: 'Cari nama produk ...',
                              borderColor: Colors.transparent,
                              filled: true,
                              readOnly: readOnly,
                              onTap: !readOnly
                                  ? null
                                  : () {
                                      Get.to(() => const ProductSaleScreen(
                                          withSearch: true));
                                    },
                              filledColor: Colors.white,
                              borderRadius: 10,
                              autoFocus: autoFocus,
                              prefixWidget: Padding(
                                padding: EdgeInsets.only(left: 8.w, right: 6.w),
                                child: SvgPicture.asset(
                                  Assets.icons.searchIcon.path,
                                  colorFilter: const ColorFilter.mode(
                                      BaseColor.blue400, BlendMode.srcIn),
                                ),
                              ),
                              onChanged: onChanged,
                            ),
                          ],
                        ),
                      ),
                    ),
                    ...slivers,
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
