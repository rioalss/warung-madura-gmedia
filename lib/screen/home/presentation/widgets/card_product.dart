import 'dart:ui';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:warung_madura_gmedia/common/data/model/product_model.dart';
import 'package:warung_madura_gmedia/common/gen/assets.gen.dart';
import 'package:warung_madura_gmedia/common/utils/extension/double_extension.dart';
import 'package:warung_madura_gmedia/common/utils/extension/int_extension.dart';
import 'package:warung_madura_gmedia/common/widgets/button.dart';
import 'package:warung_madura_gmedia/screen/product/presentation/screen/detail_product_screen.dart';
import 'package:warung_madura_gmedia/theme/color.dart';
import 'package:warung_madura_gmedia/theme/typography.dart';

class CardProduct extends StatelessWidget {
  const CardProduct(
      {super.key,
      required this.productModel,
      this.onTapDelete,
      this.onTapCart});
  final ProductModel productModel;
  final void Function()? onTapDelete;
  final void Function()? onTapCart;

  @override
  Widget build(BuildContext context) {
    return Bounceable(
      onTap: () {
        Get.to(() => DetailProductScreen(idProduct: productModel.id ?? ''));
      },
      child: SizedBox(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: Get.width,
              height: 150.h,
              child: Stack(
                children: [
                  Positioned.fill(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(8.r),
                      child: CachedNetworkImage(
                        imageUrl: productModel.pictureUrl ?? '-',
                        fit: BoxFit.cover,
                        errorWidget: (context, url, error) =>
                            const Icon(Icons.image_not_supported_outlined),
                        progressIndicatorBuilder: (context, url, progress) =>
                            SizedBox(
                          height: 50,
                          width: 50,
                          child: FittedBox(
                            fit: BoxFit.scaleDown,
                            child: CircularProgressIndicator(
                              value: progress.progress,
                              valueColor: const AlwaysStoppedAnimation(
                                  BaseColor.blue500),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    right: 6.w,
                    bottom: 6.h,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(6),
                      child: BackdropFilter(
                        filter: ImageFilter.blur(
                          sigmaX: 30,
                          sigmaY: 30,
                        ),
                        child: Bounceable(
                          onTap: onTapDelete,
                          child: Container(
                            width: 24.w,
                            height: 24.h,
                            padding: EdgeInsets.all(6.r),
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(4.r),
                                color: Colors.transparent,
                                border: Border.all(
                                    width: 1,
                                    color: Colors.white.withOpacity(.5))),
                            child: SvgPicture.asset(
                              Assets.icons.trashIcon.path,
                              colorFilter: const ColorFilter.mode(
                                Colors.white,
                                BlendMode.srcIn,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  )
                ],
              ),
            ),
            12.h.kH,
            Text(
              productModel.name ?? '-',
              style: Font.medium.fs16.grayscale800(),
            ),
            4.h.kH,
            Text(
              productModel.price?.toRupiah ?? '-',
              style: Font.regular.fs14.grayscale600(),
            ),
            12.h.kH,
            Button(
              onPressed: onTapCart,
              iconColor: Colors.white,
              icon: Assets.icons.plusIcon.path,
              text: 'Keranjang',
            )
          ],
        ),
      ),
    );
  }
}
