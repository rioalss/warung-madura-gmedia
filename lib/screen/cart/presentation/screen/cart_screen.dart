import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:warung_madura_gmedia/common/data/enum/enum_payment_method.dart';
import 'package:warung_madura_gmedia/common/data/model/cart_model.dart';
import 'package:warung_madura_gmedia/common/gen/assets.gen.dart';
import 'package:warung_madura_gmedia/common/utils/extension/double_extension.dart';
import 'package:warung_madura_gmedia/common/widgets/empty_data.dart';
import 'package:warung_madura_gmedia/common/widgets/toast_custom.dart';
import 'package:warung_madura_gmedia/screen/cart/presentation/controllers/cart_controller.dart';
import 'package:warung_madura_gmedia/screen/cart/presentation/screen/qris_payment_screen.dart';
import 'package:warung_madura_gmedia/screen/cart/presentation/screen/success_transaction_screen.dart';
import 'package:warung_madura_gmedia/screen/cart/presentation/widgets/card_cart.dart';
import 'package:warung_madura_gmedia/screen/cart/presentation/widgets/modal_bs_payment.dart';
import 'package:warung_madura_gmedia/screen/cart/presentation/widgets/section_footer.dart';
import 'package:warung_madura_gmedia/screen/cart/presentation/widgets/section_payment_method.dart';
import 'package:warung_madura_gmedia/screen/main/presentation/widgets/bottom_nav_widget.dart';
import 'package:warung_madura_gmedia/theme/color.dart';
import 'package:warung_madura_gmedia/theme/typography.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  EnumPaymentMethod? paymentMethod;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _appbar(),
      body: GetBuilder<CartController>(builder: (cartC) {
        return SafeArea(
          child: SizedBox.expand(
            child: Stack(
              children: [
                Positioned(
                    right: 0,
                    top: 0,
                    child: Image.asset(Assets.images.blurRight.path)),
                Positioned(
                    left: 0,
                    bottom: 0,
                    child: Image.asset(Assets.images.blurLeft.path)),
                Positioned.fill(
                  child: CustomScrollView(
                    slivers: [
                      SliverToBoxAdapter(
                        child: 8.h.kH,
                      ),
                      _contentCart(
                        cartModels: cartC.cartItems,
                        onDecrement: (item) {
                          cartC.updateQuantity(
                              item.product.id!, item.quantity - 1);
                        },
                        onIncrement: (item) {
                          cartC.updateQuantity(
                              item.product.id!, item.quantity + 1);
                        },
                        onRemove: (item) {
                          cartC.removeProduct(item.product.id!);
                        },
                      ),
                      SliverToBoxAdapter(
                        child: 8.h.kH,
                      ),
                      SliverToBoxAdapter(
                        child: SectionPaymentMethod(
                          paymentMethod: paymentMethod,
                          onTap: () async {
                            EnumPaymentMethod? res = await ModalBsPayment.show(
                                context,
                                current: paymentMethod);
                            if (res != null) {
                              setState(() {
                                paymentMethod = res;
                              });
                            }
                          },
                        ),
                      ),
                      SliverToBoxAdapter(
                        child: 200.h.kH,
                      ),
                    ],
                  ),
                ),
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 0,
                  child: SectionFooter(
                    total: cartC.totalPrice.toInt(),
                    totalSelected: cartC.cartCount,
                    onTap: () {
                      if (cartC.cartItems.isEmpty) {
                        CustomToast.error(
                            message: 'Keranjang anda masih kosong.');
                        return;
                      }
                      if (paymentMethod == null) {
                        CustomToast.error(
                            message: 'Anda belum memilih metode pembayaran.');
                        return;
                      }
                      if (paymentMethod == EnumPaymentMethod.qris) {
                        Get.to(() => QrisPaymentScreen(
                              total: cartC.totalPrice.toInt(),
                            ));
                      } else {
                        Get.to(() => SuccessTransactionScreen(
                              paymentMethod: paymentMethod!,
                              total: cartC.totalPrice.toInt(),
                            ));
                      }
                    },
                  ),
                ),
              ],
            ),
          ),
        );
      }),
      bottomNavigationBar: const BottomNavWidget(),
    );
  }

  SliverToBoxAdapter _contentCart({
    required List<CartModel> cartModels,
    void Function(CartModel item)? onIncrement,
    void Function(CartModel item)? onDecrement,
    void Function(CartModel item)? onRemove,
  }) {
    return SliverToBoxAdapter(
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16.5.w, vertical: 32.h),
        color: Colors.white,
        child: Builder(builder: (context) {
          if (cartModels.isEmpty) {
            return const Center(
              child: EmptyData(
                title: 'Keranjang Kosong',
                subtitle: 'Tambahkan produk ke keranjang untuk melanjutkan',
              ),
            );
          }
          return ListView.separated(
            physics: const NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            itemCount: cartModels.length,
            separatorBuilder: (context, index) => 40.h.kH,
            itemBuilder: (context, index) {
              final item = cartModels[index];
              return CardCart(
                cartItem: item,
                onDecrement: () => onDecrement?.call(item),
                onIncrement: () => onIncrement?.call(item),
                onRemove: () => onRemove?.call(item),
              );
            },
          );
        }),
      ),
    );
  }

  AppBar _appbar() {
    return AppBar(
      surfaceTintColor: Colors.white,
      backgroundColor: Colors.white,
      foregroundColor: Colors.white,
      centerTitle: true,
      elevation: 4,
      shadowColor: BaseColor.shadow.withOpacity(0.15),
      title: Text(
        'Keranjang Saya',
        style: Font.bold.fs20.grayscale800(),
      ),
      leading: IconButton(
        icon: const Icon(Icons.arrow_back, color: BaseColor.grayscale600),
        onPressed: () => Get.back(),
      ),
    );
  }
}
