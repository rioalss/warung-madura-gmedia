import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:warung_madura_gmedia/common/data/model/cart_model.dart';
import 'package:warung_madura_gmedia/common/gen/assets.gen.dart';
import 'package:warung_madura_gmedia/common/utils/extension/double_extension.dart';
import 'package:warung_madura_gmedia/common/utils/extension/int_extension.dart';
import 'package:warung_madura_gmedia/theme/color.dart';
import 'package:warung_madura_gmedia/theme/typography.dart';

class CardCart extends StatelessWidget {
  const CardCart({
    super.key,
    required this.cartItem,
    this.onIncrement,
    this.onDecrement,
    this.onRemove,
  });

  final CartModel cartItem;

  // Callback functions
  final VoidCallback? onIncrement;
  final VoidCallback? onDecrement;
  final VoidCallback? onRemove;

  @override
  Widget build(BuildContext context) {
    final product = cartItem.product;
    final quantity = cartItem.quantity;
    final subtotal = (product.price ?? 0) * quantity;

    // Validasi minimal 1 untuk decrement
    void handleDecrement() {
      if (quantity <= 1) return;
      onDecrement?.call();
    }

    return SizedBox(
      height: 87.h,
      child: Row(
        children: [
          // Image
          Container(
            height: 87.h,
            width: 80.w,
            clipBehavior: Clip.antiAlias,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(4.r),
            ),
            child: CachedNetworkImage(
              imageUrl: product.pictureUrl ?? '-',
              fit: BoxFit.cover,
              errorWidget: (context, url, error) =>
                  const Icon(Icons.image_not_supported_outlined),
              progressIndicatorBuilder: (context, url, progress) => SizedBox(
                height: 50,
                width: 50,
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: CircularProgressIndicator(
                    value: progress.progress,
                    valueColor: const AlwaysStoppedAnimation(BaseColor.blue500),
                  ),
                ),
              ),
            ),
          ),
          8.w.kW,
          // Info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  product.name ?? '-',
                  style: Font.bold.fs16.grayscale900(),
                ),
                4.h.kH,
                Text(
                  product.price?.toRupiah ?? '-',
                  style: Font.regular.fs12.grayscale500(),
                ),
                const Spacer(),
                // Subtotal
                Text(
                  subtotal.toRupiah,
                  style: Font.medium.fs16.grayscale700(),
                ),
              ],
            ),
          ),
          10.w.kW,
          // Buttons
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Trash
              GestureDetector(
                onTap: onRemove,
                child: Container(
                  padding: EdgeInsets.all(6.r),
                  decoration: BoxDecoration(
                    border: Border.all(
                      width: .5,
                      color: BaseColor.grayscale500,
                    ),
                    borderRadius: BorderRadius.circular(4.r),
                  ),
                  child: SvgPicture.asset(Assets.icons.trashIcon.path),
                ),
              ),
              // Quantity
              Container(
                width: 94.w,
                height: 32.h,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8.r),
                  border: Border.all(
                    width: .5,
                    color: BaseColor.grayscale500,
                  ),
                ),
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: handleDecrement,
                      child: Padding(
                        padding: EdgeInsets.only(left: 4.w),
                        child: SvgPicture.asset(Assets.icons.minusIcon.path),
                      ),
                    ),
                    Expanded(
                      child: Text(
                        '$quantity',
                        textAlign: TextAlign.center,
                        style: Font.regular.fs14.grayscale600(),
                      ),
                    ),
                    GestureDetector(
                      onTap: onIncrement,
                      child: Padding(
                        padding: EdgeInsets.only(right: 4.w),
                        child: SvgPicture.asset(Assets.icons.plusIcon.path),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
