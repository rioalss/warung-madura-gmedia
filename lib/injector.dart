import 'package:get/get.dart';
import 'package:get_it/get_it.dart';
import 'package:warung_madura_gmedia/screen/auth/data/repositories/auth_repository_impl.dart';
import 'package:warung_madura_gmedia/screen/auth/domain/repositories/auth_repository.dart';
import 'package:warung_madura_gmedia/screen/auth/presentation/controllers/auth_controller.dart';
import 'package:warung_madura_gmedia/screen/cart/presentation/controllers/cart_controller.dart';
import 'package:warung_madura_gmedia/screen/category/data/repositories/category_repository_impl.dart';
import 'package:warung_madura_gmedia/screen/category/domain/repositories/category_repository.dart';
import 'package:warung_madura_gmedia/screen/category/presentation/controllers/category_controller.dart';
import 'package:warung_madura_gmedia/screen/main/presentation/controllers/main_controller.dart';
import 'package:warung_madura_gmedia/screen/product/data/repositories/product_repository_impl.dart';
import 'package:warung_madura_gmedia/screen/product/domain/repositories/product_repository.dart';
import 'package:warung_madura_gmedia/screen/product/presentation/controllers/product_controller.dart';
import 'package:warung_madura_gmedia/screen/profile/data/repositories/profile_repository_impl.dart';
import 'package:warung_madura_gmedia/screen/profile/domain/repositories/profile_repository.dart';
import 'package:warung_madura_gmedia/screen/profile/presentation/controllers/profile_controller.dart';

final injector = GetIt.instance;

void injectorSetup() {
  injector.registerLazySingleton<AuthRepository>(() => AuthRepositoryImpl());
  injector.registerSingleton<AuthController>(
      AuthController(authRepository: injector<AuthRepository>()));

  injector.registerLazySingleton<CategoryRepository>(
      () => CategoryRepositoryImpl());
  injector.registerSingleton<CategoryController>(
      CategoryController(categoryRepository: injector<CategoryRepository>()));

  injector
      .registerLazySingleton<ProductRepository>(() => ProductRepositoryImpl());
  injector.registerSingleton<ProductController>(
      ProductController(productRepository: injector<ProductRepository>()));

  injector
      .registerLazySingleton<ProfileRepository>(() => ProfileRepositoryImpl());
  injector.registerSingleton<ProfileController>(
      ProfileController(profileRepository: injector<ProfileRepository>()));
}

void injectorControllers() {
  Get.put(MainController());
  Get.put(CartController());
  Get.put(AuthController(authRepository: injector<AuthRepository>()));
  Get.put(
      CategoryController(categoryRepository: injector<CategoryRepository>()));
  Get.put(ProfileController(profileRepository: injector<ProfileRepository>()));
  Get.put(ProductController(productRepository: injector<ProductRepository>()));
}
