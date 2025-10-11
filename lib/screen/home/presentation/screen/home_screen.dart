import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:warung_madura_gmedia/common/utils/extension/double_extension.dart';
import 'package:warung_madura_gmedia/screen/category/presentation/controllers/category_controller.dart';
import 'package:warung_madura_gmedia/screen/home/presentation/widgets/carousel_widget.dart';
import 'package:warung_madura_gmedia/screen/home/presentation/widgets/page_custom.dart';
import 'package:warung_madura_gmedia/screen/home/presentation/widgets/section_demanded_widget.dart';
import 'package:warung_madura_gmedia/screen/home/presentation/widgets/section_product_sale_home.dart';
import 'package:warung_madura_gmedia/screen/main/presentation/widgets/bottom_nav_widget.dart';
import 'package:warung_madura_gmedia/screen/product/presentation/controllers/product_controller.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      CategoryController.to.getCategory();
      ProductController.to.getProduct();
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GetBuilder<ProductController>(builder: (productC) {
        return PageCustom(
          readOnly: true,
          onRefresh: () async {
            await productC.getProduct();
          },
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: Column(
                  children: [
                    24.h.kH,
                    const CarouselWidget(),
                    24.h.kH,
                  ],
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: SectionDemandedWidget(
                products: productC.listProductInterested,
                isLoading: productC.statusProductInterested.value ==
                    ProductStatus.loading,
              ),
            ),
            SliverToBoxAdapter(
              child: 24.h.kH,
            ),
            Obx(() {
              return SliverToBoxAdapter(
                child: SectionProductSaleHome(
                  products: productC.listProduct,
                  isLoading: productC.status.value == ProductStatus.loading,
                ),
              );
            }),
            SliverToBoxAdapter(
              child: 24.h.kH,
            ),
          ],
        );
      }),
      bottomNavigationBar: const BottomNavWidget(),
    );
  }
}
