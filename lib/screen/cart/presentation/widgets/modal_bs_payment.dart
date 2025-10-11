import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:warung_madura_gmedia/common/data/enum/enum_payment_method.dart';
import 'package:warung_madura_gmedia/common/gen/assets.gen.dart';
import 'package:warung_madura_gmedia/common/utils/extension/double_extension.dart';
import 'package:warung_madura_gmedia/theme/typography.dart';

class ModalBsPayment extends StatelessWidget {
  const ModalBsPayment({super.key, this.paymentMethod});
  final EnumPaymentMethod? paymentMethod;

  /// Static function to show modal
  static Future<EnumPaymentMethod?> show(BuildContext context,
      {EnumPaymentMethod? current}) async {
    return showModalBottomSheet<EnumPaymentMethod>(
      context: context,
      isDismissible: true,
      useSafeArea: true,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => ModalBsPayment(paymentMethod: current),
    );
  }

  @override
  Widget build(BuildContext context) {
    final List<EnumPaymentMethod> paymentMethods = [
      EnumPaymentMethod.cash,
      EnumPaymentMethod.qris,
    ];

    return SafeArea(
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.all(24.r),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(24.r),
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SvgPicture.asset(Assets.icons.dragLineBsIcon.path),
            24.h.kH,
            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: paymentMethods.length,
              separatorBuilder: (_, __) => 32.h.kH,
              itemBuilder: (context, index) {
                final method = paymentMethods[index];
                final bool isSelected = method == paymentMethod;

                return GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () => Get.back(result: method),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Image.asset(
                        method.icon,
                        height: 32.h,
                        width: 32.w,
                        fit: BoxFit.scaleDown,
                      ),
                      24.w.kW,
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(method.name,
                                style: Font.bold.fs16.grayscale950()),
                            8.h.kH,
                            Text(
                              'Support text',
                              style: Font.regular.fs14.grayscale500(),
                            ),
                          ],
                        ),
                      ),
                      15.w.kW,
                      AnimatedSwitcher(
                        duration: const Duration(milliseconds: 200),
                        transitionBuilder: (child, anim) => ScaleTransition(
                          scale: anim,
                          child: child,
                        ),
                        child: SvgPicture.asset(
                          isSelected
                              ? Assets.icons.radioSelectedIcon.path
                              : Assets.icons.radioUnselectedIcon.path,
                          key: ValueKey(isSelected),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
