import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:warung_madura_gmedia/common/data/enum/enum_payment_method.dart';
import 'package:warung_madura_gmedia/common/utils/extension/date_time_extension.dart';
import 'package:warung_madura_gmedia/common/utils/extension/double_extension.dart';
import 'package:warung_madura_gmedia/common/utils/extension/int_extension.dart';
import 'package:warung_madura_gmedia/theme/color.dart';
import 'package:warung_madura_gmedia/theme/typography.dart';

class CardPayment extends StatelessWidget {
  const CardPayment(
      {super.key, required this.total, required this.paymentMethod});
  final int total;
  final EnumPaymentMethod paymentMethod;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 200.h,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Row(
        children: [
          Expanded(
            child: Container(
              padding: EdgeInsets.only(top: 16.h, bottom: 16.h, left: 24.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        DateTime.now().toSimpleDate,
                        style: Font.regular.fs12.grayscale700(),
                      ),
                      Text(
                        'ID 0100jnaka9***',
                        style: Font.regular.fs12.grayscale700(),
                      ),
                    ],
                  ),
                  8.h.kH,
                  const Divider(
                    thickness: .1,
                    color: BaseColor.grayscale700,
                  ),
                  16.h.kH,
                  Text(
                    'Total Bayar',
                    style: Font.regular.fs14.grayscale500(),
                  ),
                  8.h.kH,
                  Text(
                    total.toRupiah,
                    style: Font.medium.fs20.grayscale950(),
                  ),
                  const Spacer(),
                  Row(
                    crossAxisAlignment: paymentMethod == EnumPaymentMethod.qris
                        ? CrossAxisAlignment.start
                        : CrossAxisAlignment.end,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Text(
                        'Metode Pembayaran',
                        style: Font.regular.fs14.grayscale500(),
                      ),
                      8.w.kW,
                      if (paymentMethod == EnumPaymentMethod.qris)
                        Image.asset(height: 17.h, EnumPaymentMethod.qris.icon)
                      else
                        Text(
                          'Tunai',
                          style: Font.semiBold.fs12.blue800(),
                        )
                    ],
                  )
                ],
              ),
            ),
          ),
          8.w.kW,
          SizedBox(
            width: 40.w,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: List.generate(
                5,
                (index) => RotatedBox(
                  quarterTurns: 3,
                  child: Text(
                    'MASPOS',
                    style: Font.bold.fs8.grayscale200(),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
