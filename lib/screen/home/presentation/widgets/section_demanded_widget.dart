import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:warung_madura_gmedia/common/data/model/product_model.dart';
import 'package:warung_madura_gmedia/common/utils/extension/double_extension.dart';
import 'package:warung_madura_gmedia/common/utils/extension/int_extension.dart';
import 'package:warung_madura_gmedia/common/widgets/empty_data.dart';
import 'package:warung_madura_gmedia/common/widgets/shimmer_card.dart';
import 'package:warung_madura_gmedia/screen/product/presentation/screen/detail_product_screen.dart';
import 'package:warung_madura_gmedia/theme/color.dart';
import 'package:warung_madura_gmedia/theme/typography.dart';

class SectionDemandedWidget extends StatefulWidget {
  const SectionDemandedWidget(
      {super.key, required this.products, this.isLoading = false});
  final List<ProductModel> products;
  final bool isLoading;

  @override
  State<SectionDemandedWidget> createState() => _SectionDemandedWidgetState();
}

class _SectionDemandedWidgetState extends State<SectionDemandedWidget> {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        color: Colors.white,
      ),
      child: Column(
        children: [
          24.h.kH,
          Padding(
            padding: EdgeInsets.only(left: 16.w),
            child: Row(
              children: [
                Text(
                  'Diminati pembeli',
                  style: Font.bold.fs16.grayscale800(),
                ),
                10.w.kW,
                const Text('😍'),
              ],
            ),
          ),
          16.h.kH,
          if (widget.isLoading)
            _loading()
          else if (widget.products.isEmpty) ...[
            const EmptyData(
              title: 'Belum ada produk diminati',
              subtitle:
                  'Produk yang sering dilihat atau dibeli akan muncul di sini.',
            )
          ] else
            _content(),
          24.h.kH,
        ],
      ),
    );
  }

  SingleChildScrollView _content() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Padding(
        padding: EdgeInsets.only(left: 16.w),
        child: Row(
          children: List.generate(
            widget.products.length,
            (index) {
              return _card(index);
            },
          ),
        ),
      ),
    );
  }

  SingleChildScrollView _loading() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Padding(
        padding: EdgeInsets.only(left: 16.w),
        child: Row(
          children: List.generate(
            3,
            (index) {
              return Padding(
                padding: EdgeInsets.only(right: 16.w),
                child: ShimmerCard(
                  height: 184.h,
                  width: 132.w,
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _card(int index) {
    return Bounceable(
      onTap: () {
        Get.to(() =>
            DetailProductScreen(idProduct: widget.products[index].id ?? ''));
      },
      child: Container(
        width: 132.w,
        margin: EdgeInsets.only(right: 16.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 132.h,
              width: 132.w,
              clipBehavior: Clip.antiAlias,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8.r),
              ),
              child: CachedNetworkImage(
                imageUrl: widget.products[index].pictureUrl ?? '-',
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
                      valueColor:
                          const AlwaysStoppedAnimation(BaseColor.blue500),
                    ),
                  ),
                ),
              ),
            ),
            12.h.kH,
            SizedBox(
              width: 132.w,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.products[index].name ?? '-',
                    textAlign: TextAlign.start,
                    style: Font.medium.fs16.grayscale700(),
                  ),
                  4.h.kH,
                  Text(
                    widget.products[index].price?.toRupiah ?? '-',
                    textAlign: TextAlign.start,
                    style: Font.regular.fs14.grayscale600(),
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
