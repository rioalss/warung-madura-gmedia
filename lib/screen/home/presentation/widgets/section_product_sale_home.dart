import 'package:flutter/material.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:warung_madura_gmedia/common/data/model/product_model.dart';
import 'package:warung_madura_gmedia/common/gen/assets.gen.dart';
import 'package:warung_madura_gmedia/common/utils/extension/double_extension.dart';
import 'package:warung_madura_gmedia/common/widgets/bs_confirm_delete.dart';
import 'package:warung_madura_gmedia/common/widgets/empty_data.dart';
import 'package:warung_madura_gmedia/common/widgets/shimmer_card.dart';
import 'package:warung_madura_gmedia/screen/cart/presentation/controllers/cart_controller.dart';
import 'package:warung_madura_gmedia/screen/home/presentation/screen/product_sale_screen.dart';
import 'package:warung_madura_gmedia/screen/home/presentation/widgets/card_product.dart';
import 'package:warung_madura_gmedia/theme/color.dart';
import 'package:warung_madura_gmedia/theme/typography.dart';

class SectionProductSaleHome extends StatelessWidget {
  const SectionProductSaleHome(
      {super.key, required this.products, this.isLoading = false});
  final List<ProductModel> products;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      width: double.infinity,
      decoration: const BoxDecoration(
        color: Colors.white,
      ),
      child: Column(
        children: [
          24.h.kH,
          _label(),
          16.h.kH,
          if (isLoading) ...[
            _loading(),
          ] else if (products.isEmpty) ...[
            const EmptyData()
          ] else
            _content(),
          24.h.kH,
        ],
      ),
    );
  }

  Row _label() {
    return Row(
      children: [
        Expanded(
          child: Text(
            'Produk yang dijual ',
            style: Font.bold.fs16.grayscale800(),
          ),
        ),
        Bounceable(
          onTap: () {
            Get.to(() => const ProductSaleScreen(),
                transition: Transition.noTransition);
          },
          child: Row(
            children: [
              Text(
                'Lihat Semua',
                style: Font.medium.fs16.blue500(),
              ),
              8.w.kW,
              SvgPicture.asset(
                height: 14.h,
                width: 14.w,
                colorFilter:
                    const ColorFilter.mode(BaseColor.blue500, BlendMode.srcIn),
                Assets.icons.navigateNextIcon.path,
              )
            ],
          ),
        ),
      ],
    );
  }

  AlignedGridView _content() {
    return AlignedGridView.count(
      mainAxisSpacing: 16,
      crossAxisSpacing: 16,
      itemCount: products.length > 2 ? 2 : products.length,
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      crossAxisCount: 2,
      itemBuilder: (context, index) {
        return CardProduct(
          productModel: products[index],
          onTapCart: () {
            CartController.to.addProduct(products[index]);
          },
          onTapDelete: () {
            BsConfirmDelete.show(
              context,
              isCategory: false,
              id: products[index].id ?? '',
            );
          },
        );
      },
    );
  }

  AlignedGridView _loading() {
    return AlignedGridView.count(
      mainAxisSpacing: 16,
      crossAxisSpacing: 16,
      itemCount: 4,
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      crossAxisCount: 2,
      itemBuilder: (context, index) {
        return ShimmerCard(
          height: 253.h,
        );
      },
    );
  }
}
