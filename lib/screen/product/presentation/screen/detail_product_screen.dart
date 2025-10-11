import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:warung_madura_gmedia/common/gen/assets.gen.dart';
import 'package:warung_madura_gmedia/common/utils/extension/double_extension.dart';
import 'package:warung_madura_gmedia/common/utils/extension/int_extension.dart';
import 'package:warung_madura_gmedia/common/widgets/bs_confirm_delete.dart';
import 'package:warung_madura_gmedia/common/widgets/button.dart';
import 'package:warung_madura_gmedia/common/widgets/full_image.dart';
import 'package:warung_madura_gmedia/screen/cart/presentation/controllers/cart_controller.dart';
import 'package:warung_madura_gmedia/screen/product/presentation/controllers/product_controller.dart';
import 'package:warung_madura_gmedia/screen/product/presentation/widgets/bs_add_product.dart';
import 'package:warung_madura_gmedia/theme/color.dart';
import 'package:warung_madura_gmedia/theme/typography.dart';

class DetailProductScreen extends StatefulWidget {
  const DetailProductScreen({super.key, required this.idProduct});
  final String idProduct;

  @override
  State<DetailProductScreen> createState() => _DetailProductScreenState();
}

class _DetailProductScreenState extends State<DetailProductScreen> {
  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback(
      (timeStamp) {
        ProductController.to.getProductDetail(id: widget.idProduct);
      },
    );
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GetBuilder<ProductController>(builder: (productC) {
        return Obx(() {
          if (productC.status.value == ProductStatus.loading) {
            return _loading();
          }
          return SizedBox.expand(
            child: Stack(
              fit: StackFit.expand,
              children: [
                _img(productC),
                _content(productC, context),
              ],
            ),
          );
        });
      }),
    );
  }

  Positioned _content(ProductController productC, BuildContext context) {
    return Positioned(
      bottom: 0,
      top: Get.height * .7,
      right: 0,
      left: 0,
      child: SafeArea(
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          decoration: BoxDecoration(
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                blurRadius: 10,
                color: Colors.black.withOpacity(.5),
                offset: const Offset(0, -1),
              )
            ],
            borderRadius: BorderRadius.circular(16.r),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              20.h.kH,
              Align(
                  alignment: Alignment.center,
                  child: SvgPicture.asset(Assets.icons.dragLineBsIcon.path)),
              20.h.kH,
              Text(
                productC.productDetailModel?.name ?? '-',
                style: Font.bold.fs28.grayscale800(),
              ),
              5.h.kH,
              Text(
                productC.productDetailModel?.price?.toRupiah ?? '-',
                style: Font.bold.fs15.blue400(),
              ),
              const Spacer(),
              Row(
                children: [
                  Expanded(
                    flex: 2,
                    child: Button(
                      onPressed: () {
                        BsConfirmDelete.show(
                          context,
                          isCategory: false,
                          id: productC.productDetailModel?.id ?? '',
                        );
                      },
                      text: 'Hapus',
                      bgColor: BaseColor.red500,
                    ),
                  ),
                  10.w.kW,
                  Expanded(
                    flex: 3,
                    child: Button(
                      onPressed: () {
                        BsAddProduct.show(context,
                            productModel: productC.productDetailModel);
                      },
                      text: 'Edit',
                      outline: true,
                    ),
                  ),
                  10.w.kW,
                  Expanded(
                    flex: 3,
                    child: Button(
                      onPressed: () {
                        CartController.to
                            .addProduct(productC.productDetailModel!);
                      },
                      text: 'Keranjang',
                    ),
                  ),
                ],
              ),
              20.h.kH,
            ],
          ),
        ),
      ),
    );
  }

  Positioned _img(ProductController productC) {
    return Positioned(
      top: 0,
      bottom: Get.height * .15,
      right: 0,
      left: 0,
      child: GestureDetector(
        onTap: () {
          Get.to(() => FullImageScreen(
              imagePath: productC.productDetailModel?.pictureUrl ?? ''));
        },
        child: Hero(
          tag: productC.productDetailModel?.pictureUrl ?? '',
          child: CachedNetworkImage(
            imageUrl: productC.productDetailModel?.pictureUrl ?? '-',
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
      ),
    );
  }

  Center _loading() {
    return const Center(
      child: SpinKitThreeBounce(
        size: 25,
        color: BaseColor.blue400,
      ),
    );
  }
}
