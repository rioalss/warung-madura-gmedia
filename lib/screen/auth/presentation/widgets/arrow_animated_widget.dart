import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:warung_madura_gmedia/common/gen/assets.gen.dart';
import 'package:warung_madura_gmedia/theme/color.dart';

class ArrowAnimated extends StatefulWidget {
  const ArrowAnimated({super.key});

  @override
  State<ArrowAnimated> createState() => _ArrowAnimatedState();
}

class _ArrowAnimatedState extends State<ArrowAnimated>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2000),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  /// Fungsi easing untuk opacity per-panah
  double _opacityForArrow(double t, int index) {
    final shift = (t + index * 0.2) % 1.0;
    // Fade in saat 0 → 0.5, fade out saat 0.5 → 1
    return shift < 0.5 ? shift * 2 : (1 - shift) * 2;
  }

  /// Fungsi translasi horizontal (gerakan ke kanan)
  double _translateForArrow(double t, int index) {
    final shift = (t + index * 0.2) % 1.0;
    return 8.w * shift; // bergerak 8 pixel ke kanan
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        final t = _controller.value;

        return Row(
          mainAxisSize: MainAxisSize.min,
          children: List.generate(3, (i) {
            final opacity = _opacityForArrow(t, i);
            final translateX = _translateForArrow(t, i);

            return Opacity(
              opacity: opacity.clamp(0.0, 1.0),
              child: Transform.translate(
                offset: Offset(translateX, 0),
                child: SvgPicture.asset(
                  Assets.icons.navigateNextIcon.path,
                  width: 16.w,
                  height: 16.h,
                  colorFilter: const ColorFilter.mode(
                    BaseColor.background1,
                    BlendMode.srcIn,
                  ),
                ),
              ),
            );
          }),
        );
      },
    );
  }
}
