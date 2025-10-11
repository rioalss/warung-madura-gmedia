import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:get/get.dart';
import 'package:warung_madura_gmedia/common/utils/extension/double_extension.dart';
import 'package:warung_madura_gmedia/common/widgets/bs_confirm_delete.dart';
import 'package:warung_madura_gmedia/common/widgets/empty_data.dart';
import 'package:warung_madura_gmedia/common/widgets/shimmer_card.dart';
import 'package:warung_madura_gmedia/screen/cart/presentation/controllers/cart_controller.dart';
import 'package:warung_madura_gmedia/screen/category/presentation/controllers/category_controller.dart';
import 'package:warung_madura_gmedia/screen/home/presentation/widgets/card_product.dart';
import 'package:warung_madura_gmedia/screen/home/presentation/widgets/categories.dart';
import 'package:warung_madura_gmedia/screen/home/presentation/widgets/page_custom.dart';
import 'package:warung_madura_gmedia/screen/main/presentation/widgets/bottom_nav_widget.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:warung_madura_gmedia/screen/product/presentation/controllers/product_controller.dart';

class ProductSaleScreen extends StatefulWidget {
  const ProductSaleScreen({super.key, this.withSearch = false});
  final bool withSearch;

  @override
  State<ProductSaleScreen> createState() => _ProductSaleScreenState();
}

class _ProductSaleScreenState extends State<ProductSaleScreen> {
  late TextEditingController _searchController;
  List<String>? categoryIds;
  @override
  void initState() {
    _searchController = TextEditingController();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      ProductController.to.getProduct();
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GetBuilder<CategoryController>(builder: (categoryController) {
        return GetBuilder<ProductController>(builder: (productC) {
          return PageCustom(
            onRefresh: () async {
              await categoryController.getCategory();
              await productC.getProduct();
            },
            searchController: _searchController,
            autoFocus: widget.withSearch,
            onChanged: (value) {
              productC.debouncer(
                () {
                  productC.filterProducts(
                    name: _searchController.text,
                    categoryIds: categoryIds,
                  );
                },
              );
            },
            slivers: [
              SliverToBoxAdapter(
                child: Column(
                  children: [
                    Obx(() {
                      return Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16.w),
                        child: Column(
                          children: [
                            16.h.kH,
                            if (categoryController.status.value ==
                                CategoryStatus.loading) ...[
                              SizedBox(
                                width: double.infinity,
                                height: 32.h,
                                child: ListView.separated(
                                  shrinkWrap: true,
                                  itemCount: 4,
                                  scrollDirection: Axis.horizontal,
                                  physics: const NeverScrollableScrollPhysics(),
                                  separatorBuilder: (context, index) => 8.w.kW,
                                  itemBuilder: (context, index) {
                                    return ShimmerCard(
                                      height: 32.h,
                                      width: 100.w,
                                      radius: 4.r,
                                    );
                                  },
                                ),
                              )
                            ] else if (categoryController
                                .listCategory.isEmpty) ...[
                              const SizedBox.shrink()
                            ] else
                              ScrollableCategoryList(
                                categories: categoryController.listCategory,
                                onCategorySelected: (value) {
                                  setState(() {
                                    categoryIds =
                                        value.map((e) => e.id ?? '').toList();
                                  });
                                  productC.debouncer(
                                    () {
                                      productC.filterProducts(
                                        name: _searchController.text,
                                        categoryIds: value
                                            .map((e) => e.id ?? '')
                                            .toList(),
                                      );
                                    },
                                  );
                                },
                              ),
                            24.h.kH,
                          ],
                        ),
                      );
                    }),
                  ],
                ),
              ),
              Obx(() {
                if (productC.status.value == ProductStatus.loading) {
                  return SliverToBoxAdapter(
                    child: Padding(
                      padding: EdgeInsets.all(16.r),
                      child: AlignedGridView.count(
                        physics: const NeverScrollableScrollPhysics(),
                        shrinkWrap: true,
                        crossAxisCount: 2,
                        mainAxisSpacing: 16,
                        crossAxisSpacing: 16,
                        itemCount: 4,
                        itemBuilder: (context, index) {
                          return ShimmerCard(
                            height: 253.h,
                          );
                        },
                      ),
                    ),
                  );
                } else if (productC.filteredProducts.isEmpty) {
                  return SliverToBoxAdapter(
                    child: Padding(
                      padding: EdgeInsets.only(top: 100.h),
                      child: const EmptyData(
                        title: 'Produk tidak ditemukan',
                        subtitle: 'Coba kata kunci atau kategori lain',
                      ),
                    ),
                  );
                }
                return SliverToBoxAdapter(
                  child: Container(
                    padding: EdgeInsets.all(16.r),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(24.r),
                      ),
                    ),
                    child: AnimationLimiter(
                      child: AlignedGridView.count(
                        physics: const NeverScrollableScrollPhysics(),
                        shrinkWrap: true,
                        crossAxisCount: 2,
                        mainAxisSpacing: 16,
                        crossAxisSpacing: 16,
                        itemCount: productC.filteredProducts.length,
                        itemBuilder: (context, index) {
                          return AnimationConfiguration.staggeredList(
                            position: index,
                            duration: .3.seconds,
                            delay: .2.seconds,
                            child: SlideAnimation(
                              verticalOffset: 50.0,
                              child: FadeInAnimation(
                                child: CardProduct(
                                  productModel:
                                      productC.filteredProducts[index],
                                  onTapDelete: () {
                                    BsConfirmDelete.show(
                                      context,
                                      isCategory: false,
                                      id: productC.filteredProducts[index].id ??
                                          '',
                                    );
                                  },
                                  onTapCart: () {
                                    CartController.to.addProduct(
                                        productC.filteredProducts[index]);
                                  },
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                );
              })
            ],
          );
        });
      }),
      bottomNavigationBar: const BottomNavWidget(),
    );
  }
}
