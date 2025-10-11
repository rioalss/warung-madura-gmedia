import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:warung_madura_gmedia/common/data/enum/enum_payment_method.dart';
import 'package:warung_madura_gmedia/common/gen/assets.gen.dart';
import 'package:warung_madura_gmedia/common/utils/extension/double_extension.dart';
import 'package:warung_madura_gmedia/screen/cart/presentation/screen/success_transaction_screen.dart';
import 'package:warung_madura_gmedia/screen/cart/presentation/widgets/card_payment.dart';
import 'package:warung_madura_gmedia/theme/color.dart';
import 'package:warung_madura_gmedia/theme/typography.dart';

class QrisPaymentScreen extends StatefulWidget {
  const QrisPaymentScreen({super.key, required this.total});
  final int total;
  @override
  State<QrisPaymentScreen> createState() => _QrisPaymentScreenState();
}

class _QrisPaymentScreenState extends State<QrisPaymentScreen> {
  @override
  void initState() {
    2.5.delay(
      () {
        Get.to(() => SuccessTransactionScreen(
              paymentMethod: EnumPaymentMethod.qris,
              total: widget.total,
            ));
      },
    );
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _appbar(),
      body: SafeArea(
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
                      child: Column(
                        children: [
                          24.h.kH,
                          Text(
                            'Scan Code Berikut',
                            style: Font.regular.fs16.grayscale600(),
                          ),
                          8.h.kH,
                          Container(
                            width: 360.w,
                            height: 360.h,
                            margin: EdgeInsets.symmetric(horizontal: 17.w),
                            clipBehavior: Clip.antiAlias,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(8.r),
                            ),
                            child: Image.asset(
                              Assets.images.barcode.path,
                              fit: BoxFit.cover,
                            ),
                          )
                        ],
                      ),
                    ),
                    SliverToBoxAdapter(
                      child: 24.h.kH,
                    ),
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: 17.w),
                        child: CardPayment(
                          paymentMethod: EnumPaymentMethod.qris,
                          total: widget.total,
                        ),
                      ),
                    ),
                  ],
                ),
              )
            ],
          ),
        ),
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
      leading: IconButton(
        icon: const Icon(Icons.arrow_back, color: BaseColor.grayscale600),
        onPressed: () => Get.back(),
      ),
    );
  }
}
