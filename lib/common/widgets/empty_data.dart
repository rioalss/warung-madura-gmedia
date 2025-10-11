import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:warung_madura_gmedia/common/gen/assets.gen.dart';
import 'package:warung_madura_gmedia/common/utils/extension/double_extension.dart';
import 'package:warung_madura_gmedia/theme/typography.dart';

class EmptyData extends StatelessWidget {
  const EmptyData({super.key, this.icon, this.title, this.subtitle});
  final String? icon;
  final String? title;
  final String? subtitle;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SvgPicture.asset(icon ?? Assets.icons.checkBox.path),
        12.h.kH,
        Text(
          title ?? 'Belum ada produk',
          style: Font.medium.fs14.grayscale700(),
        ),
        4.h.kH,
        Text(
          subtitle ?? 'Tambahkan produk baru untuk mulai berjualan',
          style: Font.regular.fs12.grayscale500(),
        ),
      ],
    );
  }
}
