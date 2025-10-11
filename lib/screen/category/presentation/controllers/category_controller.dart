import 'package:get/get.dart';
import 'package:get/get_rx/src/rx_workers/utils/debouncer.dart';
import 'package:warung_madura_gmedia/common/data/model/category_model.dart';
import 'package:warung_madura_gmedia/common/widgets/bs_confirm_success.dart';
import 'package:warung_madura_gmedia/common/widgets/toast_custom.dart';
import 'package:warung_madura_gmedia/injector.dart';
import 'package:warung_madura_gmedia/screen/category/domain/repositories/category_repository.dart';

enum CategoryStatus {
  initial,
  loading,
  createSuccess,
  getSuccess,
  getDetailSuccess,
  updateSuccess,
  deleteSuccess,
  error,
}

class CategoryController extends GetxController {
  final CategoryRepository categoryRepository;
  CategoryController({required this.categoryRepository});

  static CategoryController get to => Get.isRegistered<CategoryController>()
      ? Get.find<CategoryController>()
      : Get.put(CategoryController(
          categoryRepository: injector<CategoryRepository>()));

  Debouncer debouncer = Debouncer(delay: .3.seconds);
  var status = CategoryStatus.initial.obs;
  List<CategoryModel> listCategory = [];
  final List<CategoryModel> filteredCategory = <CategoryModel>[];

  CategoryModel? categoryDetailModel;

  @override
  void onInit() {
    ever(status, _handleStatusChange);
    super.onInit();
  }

  Future<void> _handleStatusChange(CategoryStatus status) async {
    if (status == CategoryStatus.createSuccess) {
      getCategory();
      BsConfirmSuccess.show(
        Get.context!,
        isCategory: true,
      );
      return;
    }
    if ([
      CategoryStatus.updateSuccess,
      CategoryStatus.deleteSuccess,
    ].contains(status)) {
      getCategory();

      return;
    }
  }

  Future<void> createCategory({
    required String name,
  }) async {
    status.value = CategoryStatus.loading;

    final response = await categoryRepository.createCategory(category: name);

    if (response.error) {
      status.value = CategoryStatus.error;
      CustomToast.error(message: response.message);
      return;
    }
    status.value = CategoryStatus.createSuccess;
  }

  Future<void> updateCategory({
    required String name,
    required String id,
  }) async {
    status.value = CategoryStatus.loading;

    final response =
        await categoryRepository.updateCategory(category: name, id: id);

    if (response.error) {
      status.value = CategoryStatus.error;
      CustomToast.error(message: response.message);
      return;
    }

    status.value = CategoryStatus.updateSuccess;
  }

  Future<void> deleteCategory({
    required String id,
  }) async {
    status.value = CategoryStatus.loading;

    final response = await categoryRepository.deleteCategory(id: id);

    if (response.error) {
      status.value = CategoryStatus.error;
      CustomToast.error(message: response.message);
      return;
    }

    CustomToast.showToast(message: response.message);
    status.value = CategoryStatus.deleteSuccess;
  }

  Future<void> getCategory() async {
    status.value = CategoryStatus.loading;

    final response = await categoryRepository.getCategory();

    if (response.error) {
      status.value = CategoryStatus.error;
      CustomToast.error(message: response.message);
      return;
    }

    listCategory = response.data ?? [];
    filteredCategory.assignAll(listCategory);
    // CustomToast.showToast(message: response.message);
    status.value = CategoryStatus.getSuccess;
    update();
  }

  Future<void> getCategoryDetail({required String id}) async {
    status.value = CategoryStatus.loading;

    final response = await categoryRepository.getCategoryDetail(id: id);

    if (response.error) {
      status.value = CategoryStatus.error;
      CustomToast.error(message: response.message);
      return;
    }

    categoryDetailModel = response.data;
    CustomToast.showToast(message: response.message);
    status.value = CategoryStatus.getDetailSuccess;
    update();
  }

  void filterCategory(String query) {
    if (query.isEmpty) {
      // Reset to full list
      filteredCategory.assignAll(listCategory);
    } else {
      final lowerQuery = query.toLowerCase();
      filteredCategory.assignAll(
        listCategory
            .where((c) => (c.name ?? '').toLowerCase().contains(lowerQuery)),
      );
    }
    update();
  }
}
