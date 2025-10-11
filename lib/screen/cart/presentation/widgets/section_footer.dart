import 'package:flutter/material.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gradient_borders/box_borders/gradient_box_border.dart';
import 'package:warung_madura_gmedia/common/gen/assets.gen.dart';
import 'package:warung_madura_gmedia/common/utils/extension/double_extension.dart';
import 'package:warung_madura_gmedia/common/utils/extension/int_extension.dart';
import 'package:warung_madura_gmedia/common/widgets/dotted.dart';
import 'package:warung_madura_gmedia/theme/color.dart';
import 'package:warung_madura_gmedia/theme/typography.dart';

class SectionFooter extends StatelessWidget {
  const SectionFooter(
      {super.key,
      required this.total,
      this.onTap,
      required this.totalSelected});
  final int total;
  final int totalSelected;
  final void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(
        bottom: 24.h,
        top: 16.h,
        left: 16.w,
        right: 16.w,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(8.r),
        ),
      ),
      child: Row(
        children: [
          Expanded(
            flex: 5,
            child: Container(
              height: 47.h,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8.r),
                color: BaseColor.blue50,
                border: const GradientBoxBorder(
                  gradient: LinearGradient(
                    begin: Alignment.bottomLeft,
                    end: Alignment.topRight,
                    colors: [BaseColor.blue400, BaseColor.blue100],
                  ),
                  width: .5,
                ),
              ),
              child: Row(
                children: [
                  Padding(
                    padding:
                        EdgeInsets.symmetric(vertical: 11.5.h, horizontal: 6.w),
                    child: SizedBox(
                      width: 24.w,
                      height: 24.h,
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          SvgPicture.asset(Assets.icons.cartOutlineIcons.path),
                          if (totalSelected > 0)
                            Positioned(
                              right: 0,
                              top: 0,
                              child: Container(
                                width: 14.w,
                                height: 14.h,
                                decoration: const BoxDecoration(
                                    color: BaseColor.green600,
                                    shape: BoxShape.circle),
                                child: Text(
                                  '$totalSelected',
                                  textAlign: TextAlign.center,
                                  style: Font.semiBold.fs12.white(),
                                ),
                              ),
                            )
                        ],
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 46.h,
                    child: Padding(
                      padding: EdgeInsets.symmetric(vertical: 1.h),
                      child: CustomPaint(
                        painter: DashedLineVerticalPainter(),
                      ),
                    ),
                  ),
                  8.w.kW,
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Text(
                        'Total Tagihan:',
                        style: Font.regular.fs12.blue400(),
                      ),
                      Text(
                        total.toRupiah,
                        style: Font.semiBold.fs14.blue600(),
                      ),
                    ],
                  )
                ],
              ),
            ),
          ),
          8.w.kW,
          Expanded(
            flex: 2,
            child: Bounceable(
              onTap: onTap,
              child: Container(
                height: 47.h,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: BaseColor.blue500,
                  borderRadius: BorderRadius.circular(8.r),
                ),
                child: Text(
                  'Bayar',
                  style: Font.medium.fs16.grayscale50(),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
