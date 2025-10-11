import 'package:get/get.dart';
import 'package:hive/hive.dart';
import 'package:warung_madura_gmedia/common/data/model/cart_model.dart';
import 'package:warung_madura_gmedia/common/data/model/product_model.dart';
import 'package:warung_madura_gmedia/common/utils/constants/storage_key.dart';
import 'package:warung_madura_gmedia/common/widgets/toast_custom.dart';

class CartController extends GetxController {
  static CartController get to => Get.isRegistered<CartController>()
      ? Get.find()
      : Get.put(CartController());

  late Box<CartModel> _cartBox;
  final RxList<CartModel> _cartItems = <CartModel>[].obs;

  List<CartModel> get cartItems => _cartItems;

  int get cartCount => _cartItems.length;

  @override
  void onInit() {
    super.onInit();
    _initCart();
  }

  // ===========================
  // Initialize Hive Box & Load Cart
  // ===========================
  Future<void> _initCart() async {
    _cartBox = await Hive.openBox<CartModel>(StorageKey.cart);
    await _loadCartFromLocal();
  }

  Future<void> _loadCartFromLocal() async {
    _cartItems.clear();
    _cartItems.addAll(_cartBox.values);
    update();
  }

  // ===========================
  // Add / Update Product
  // ===========================
  void addProduct(ProductModel product, {int quantity = 1}) {
    final index =
        _cartItems.indexWhere((item) => item.product.id == product.id);
    if (index != -1) {
      _cartItems[index].quantity += quantity;
      _cartItems[index].save();
      CustomToast.showToast(
          message: 'Jumlah ${_cartItems[index].product.name} diperbarui',
          type: TypeToast.info);
    } else {
      final cartItem =
          CartModel(id: product.id!, product: product, quantity: quantity);
      _cartItems.add(cartItem);
      _cartBox.put(cartItem.id, cartItem);
      CustomToast.showToast(
          message: '${product.name} berhasil ditambahkan ke keranjang',
          type: TypeToast.success);
    }
    update();
  }

  void updateQuantity(String productId, int quantity) {
    final index = _cartItems.indexWhere((item) => item.product.id == productId);
    if (index != -1) {
      if (quantity <= 0) {
        removeProduct(productId);
      } else {
        _cartItems[index].quantity = quantity;
        _cartItems[index].save();
      }
    }
    update();
  }

  void removeProduct(String productId) {
    final index = _cartItems.indexWhere((item) => item.product.id == productId);
    if (index != -1) {
      final name = _cartItems[index].product.name;
      _cartItems[index].delete();
      _cartItems.removeAt(index);
      CustomToast.showToast(
        message: '$name berhasil dihapus dari keranjang',
      );
    }
    update();
  }

  void clearCart() async {
    await _cartBox.clear();
    _cartItems.clear();
    update();
  }

  // ===========================
  // Sync Cart with updated ProductModel
  // ===========================
  void syncCartWithProducts(List<ProductModel> updatedProducts) {
    for (var updatedProduct in updatedProducts) {
      final index =
          _cartItems.indexWhere((item) => item.product.id == updatedProduct.id);
      if (index != -1) {
        _cartItems[index].product = updatedProduct;
        _cartItems[index].save();
      }
    }
    update();
  }

  // ===========================
  // Getters
  // ===========================
  int get totalItems => _cartItems.fold(0, (sum, item) => sum + item.quantity);

  double get totalPrice => _cartItems.fold(
      0, (sum, item) => sum + (item.product.price ?? 0) * item.quantity);
}
