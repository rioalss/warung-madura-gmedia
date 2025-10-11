import 'package:flutter/material.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:warung_madura_gmedia/common/data/enum/enum_payment_method.dart';
import 'package:warung_madura_gmedia/common/gen/assets.gen.dart';
import 'package:warung_madura_gmedia/common/utils/extension/double_extension.dart';
import 'package:warung_madura_gmedia/screen/cart/presentation/controllers/cart_controller.dart';
import 'package:warung_madura_gmedia/screen/cart/presentation/widgets/card_payment.dart';
import 'package:warung_madura_gmedia/screen/home/presentation/screen/home_screen.dart';
import 'package:warung_madura_gmedia/theme/color.dart';
import 'package:warung_madura_gmedia/theme/typography.dart';

class SuccessTransactionScreen extends StatelessWidget {
  const SuccessTransactionScreen(
      {super.key, required this.total, required this.paymentMethod});
  final int total;
  final EnumPaymentMethod paymentMethod;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: BaseColor.blue500,
      body: PopScope(
        canPop: false,
        onPopInvokedWithResult: (didPop, result) {
          CartController.to.clearCart();
          Get.offAll(() => const HomeScreen(),
              transition: Transition.fade, duration: 1.seconds);
        },
        child: SafeArea(
          child: Stack(
            children: [
              Positioned(
                  right: 0,
                  top: 20,
                  child: SvgPicture.asset(
                    Assets.icons.vectorRightIcon.path,
                    width: 382.w,
                    height: 412.h,
                  )),
              Positioned(
                  left: 0,
                  bottom: 0,
                  child: SvgPicture.asset(
                    Assets.icons.vectorLeftIcon.path,
                    fit: BoxFit.none,
                  )),
              Positioned.fill(
                child: SingleChildScrollView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  child: Column(
                    children: [
                      AppBar(
                        backgroundColor: Colors.transparent,
                        automaticallyImplyLeading: false,
                        title: Padding(
                          padding: EdgeInsets.symmetric(horizontal: 12.w),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Bounceable(
                                onTap: () {
                                  CartController.to.clearCart();
                                  Get.offAll(() => const HomeScreen(),
                                      transition: Transition.fade,
                                      duration: 1.seconds);
                                },
                                child: const Icon(
                                  Icons.close,
                                  color: Colors.white,
                                ),
                              ),
                              Bounceable(
                                onTap: () {},
                                child: const Icon(
                                  Icons.share_outlined,
                                  color: Colors.white,
                                ),
                              )
                            ],
                          ),
                        ),
                      ),
                      81.h.kH,
                      Text(
                        'Pembayaran Berhasil',
                        style: Font.bold.fs24.background1(),
                      ),
                      4.h.kH,
                      Text(
                        'Yuk! Mulai Siapkan Pesanan',
                        style: Font.regular.fs16.background1(),
                      ),
                      32.h.kH,
                      SvgPicture.asset(
                        Assets.icons.successTransIcon.path,
                        height: 189.h,
                      ),
                      40.h.kH,
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 17.w),
                        child: CardPayment(
                          paymentMethod: paymentMethod,
                          total: total,
                        ),
                      ),
                    ],
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
