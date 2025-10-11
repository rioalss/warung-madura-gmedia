import 'package:flutter/material.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:warung_madura_gmedia/common/data/enum/enum_payment_method.dart';
import 'package:warung_madura_gmedia/common/gen/assets.gen.dart';
import 'package:warung_madura_gmedia/common/utils/extension/double_extension.dart';
import 'package:warung_madura_gmedia/theme/typography.dart';

class SectionPaymentMethod extends StatelessWidget {
  const SectionPaymentMethod({super.key, this.paymentMethod, this.onTap});
  final EnumPaymentMethod? paymentMethod;
  final void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return Bounceable(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 18.5.h),
        decoration: const BoxDecoration(
          color: Colors.white,
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                'Bayar  menggunakan',
                style: Font.regular.fs16.grayscale500(),
              ),
            ),
            if (paymentMethod != null) ...[
              Image.asset(
                paymentMethod!.icon,
                width: 24.w,
                height: 24.h,
                fit: BoxFit.scaleDown,
              ),
              4.w.kW,
              Text(
                paymentMethod!.name,
                style: Font.semiBold.fs12.grayscale700(),
              ),
              8.w.kW,
            ],
            SvgPicture.asset(Assets.icons.navigateNextIcon.path)
          ],
        ),
      ),
    );
  }
}
