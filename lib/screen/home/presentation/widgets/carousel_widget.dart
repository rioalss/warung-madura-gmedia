import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:warung_madura_gmedia/common/utils/constants/app_constant.dart';

class CarouselWidget extends StatelessWidget {
  const CarouselWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return CarouselSlider.builder(
        options: CarouselOptions(
          autoPlay: true,
          viewportFraction: 0.8,
          initialPage: 0,
          height: 156.h,
        ),
        itemCount: AppConstant.listBanner.length,
        itemBuilder: (BuildContext context, int itemIndex, int pageViewIndex) {
          return Container(
            margin: EdgeInsets.only(right: 8.w),
            clipBehavior: Clip.antiAlias,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8.r),
            ),
            child: Image.asset(
              fit: BoxFit.fill,
              AppConstant.listBanner[itemIndex],
            ),
          );
        });
  }
}
