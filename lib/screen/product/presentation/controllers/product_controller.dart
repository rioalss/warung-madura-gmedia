import 'dart:io';

import 'package:get/get.dart';
import 'package:get/get_rx/src/rx_workers/utils/debouncer.dart';
import 'package:warung_madura_gmedia/common/data/model/product_model.dart';
import 'package:warung_madura_gmedia/common/widgets/bs_confirm_success.dart';
import 'package:warung_madura_gmedia/common/widgets/toast_custom.dart';
import 'package:warung_madura_gmedia/injector.dart';
import 'package:warung_madura_gmedia/screen/cart/presentation/controllers/cart_controller.dart';
import 'package:warung_madura_gmedia/screen/product/domain/repositories/product_repository.dart';

enum ProductStatus {
  initial,
  loading,
  createSuccess,
  getSuccess,
  getInterestedSuccess,
  getDetailSuccess,
  updateSuccess,
  deleteSuccess,
  error,
}

class ProductController extends GetxController {
  final ProductRepository productRepository;
  ProductController({required this.productRepository});

  static ProductController get to => Get.isRegistered<ProductController>()
      ? Get.find<ProductController>()
      : Get.put(
          ProductController(productRepository: injector<ProductRepository>()));

  Debouncer debouncer = Debouncer(delay: .3.seconds);
  var status = ProductStatus.initial.obs;
  var statusProductInterested = ProductStatus.initial.obs;
  String? _idProduct;
  List<ProductModel> listProduct = [];
  List<ProductModel> listProductInterested = [];
  List<ProductModel> filteredProducts = <ProductModel>[];
  ProductModel? productDetailModel;

  @override
  void onInit() {
    ever(status, _handleStatusChange);
    super.onInit();
  }

  Future<void> _handleStatusChange(ProductStatus status) async {
    if ([
      ProductStatus.createSuccess,
      ProductStatus.updateSuccess,
    ].contains(status)) {
      if (status == ProductStatus.updateSuccess) {
        getProductDetail(id: _idProduct ?? '');
      }
      getProduct();
      BsConfirmSuccess.show(
        Get.context!,
        isCategory: false,
      );
      return;
    }
    if ([
      ProductStatus.deleteSuccess,
    ].contains(status)) {
      getProduct();
      return;
    }
    if ([
      ProductStatus.getSuccess,
    ].contains(status)) {
      getInterestedProducts();
      filterProducts();
      CartController.to.syncCartWithProducts(listProduct);
      return;
    }
  }

  Future<void> createProduct({
    required String categoryId,
    required String name,
    required int price,
    required File picture,
  }) async {
    status.value = ProductStatus.loading;

    final response = await productRepository.createProduct(
      categoryId: categoryId,
      name: name,
      picture: picture,
      price: price,
    );

    if (response.error) {
      status.value = ProductStatus.error;
      CustomToast.error(message: response.message);
      return;
    }

    status.value = ProductStatus.createSuccess;
  }

  Future<void> updateProduct({
    required String id,
    required String categoryId,
    required String name,
    required int price,
    File? picture,
  }) async {
    status.value = ProductStatus.loading;

    final response = await productRepository.updateProduct(
      categoryId: categoryId,
      id: id,
      name: name,
      price: price,
      picture: picture,
    );

    if (response.error) {
      status.value = ProductStatus.error;
      CustomToast.error(message: response.message);
      return;
    }
    _idProduct = id;
    status.value = ProductStatus.updateSuccess;
  }

  Future<void> deleProduct({
    required String id,
  }) async {
    status.value = ProductStatus.loading;

    final response = await productRepository.deleteProduct(id: id);

    if (response.error) {
      status.value = ProductStatus.error;
      CustomToast.error(message: response.message);
      return;
    }

    CustomToast.showToast(message: response.message);
    status.value = ProductStatus.deleteSuccess;
  }

  Future<void> getProduct() async {
    status.value = ProductStatus.loading;

    final response = await productRepository.getProduct();

    if (response.error) {
      status.value = ProductStatus.error;
      CustomToast.error(message: response.message);
      return;
    }

    listProduct = response.data ?? [];
    status.value = ProductStatus.getSuccess;
    update();
  }

  Future<void> getProductDetail({required String id}) async {
    status.value = ProductStatus.loading;

    final response = await productRepository.getProductDetail(id: id);

    if (response.error) {
      status.value = ProductStatus.error;
      CustomToast.error(message: response.message);
      return;
    }

    productDetailModel = response.data;
    status.value = ProductStatus.getDetailSuccess;
    update();
  }

  /// Computes a score to determine how "interesting" a product is.
  /// Higher scores indicate higher relevance or attractiveness.
  double _computeInterestScore(ProductModel p) {
    double score = 0;

    // Add 0.3 if the product has an image
    if (p.pictureUrl?.isNotEmpty ?? false) score += 0.3;

    // Add 0.25 if the product was created within the last 7 days
    if (p.createdAt != null &&
        DateTime.now().difference(p.createdAt!).inDays <= 7) score += 0.25;

    // Add 0.15 if the product was updated within the last 3 days
    if (p.updatedAt != null &&
        DateTime.now().difference(p.updatedAt!).inDays <= 3) score += 0.15;

    // Add 0.2 if the product price is between 10,000 and 50,000
    if (p.price != null && p.price! >= 10000 && p.price! <= 50000) score += 0.2;

    // Add 0.1 if the product is not deleted
    if (p.deletedAt == null) score += 0.1;

    return score;
  }

  void getInterestedProducts({int limit = 3}) async {
    statusProductInterested.value = ProductStatus.loading;
    await 2.delay();
    statusProductInterested.value = ProductStatus.getInterestedSuccess;
    if (listProduct.isEmpty) return;

    final scored = listProduct
        .map((p) => MapEntry(p, _computeInterestScore(p)))
        .toList()
      ..sort((a, b) => b.value.compareTo(a.value));

    listProductInterested
        .assignAll(scored.take(limit).map((e) => e.key).toList());
    update();
  }

  void filterProducts({String? name, List<String>? categoryIds}) {
    filteredProducts.assignAll(
      listProduct.where((product) {
        final matchesName = name == null ||
            product.name?.toLowerCase().contains(name.toLowerCase()) == true;

        final matchesCategory = categoryIds == null || categoryIds.isEmpty
            ? true
            : categoryIds.contains(product.categoryId);

        return matchesName && matchesCategory;
      }).toList(),
    );
    update();
  }
}
