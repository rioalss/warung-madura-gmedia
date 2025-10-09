import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:warung_madura_gmedia/common/utils/extension/double_extension.dart';
import 'package:warung_madura_gmedia/theme/color.dart';
import 'package:warung_madura_gmedia/theme/typography.dart';

enum IconLoc { prefix, suffix }

class Button extends StatelessWidget {
  const Button(
      {super.key,
      required this.onPressed,
      required this.text,
      this.icon,
      this.width,
      this.height,
      this.fontStyle,
      this.bgColor,
      this.iconLoc = IconLoc.prefix,
      this.disabled = false});

  final Function()? onPressed;
  final String text;
  final String? icon;
  final double? width;
  final double? height;
  final TextStyle? fontStyle;
  final Color? bgColor;
  final IconLoc iconLoc;
  final bool disabled;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: disabled ? null : onPressed,
      style: ElevatedButton.styleFrom(
          backgroundColor: bgColor ?? BaseColor.blue500,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8.r),
          ),
          fixedSize: Size(width ?? double.infinity, height ?? 48.h)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Expanded(
            child: FittedBox(
                fit: BoxFit.scaleDown,
                child: icon == null
                    ? Text(
                        text,
                        style: disabled
                            ? fontStyle ?? Font.medium.fs16.white()
                            : fontStyle ?? Font.medium.fs16.grayscale50(),
                      )
                    : iconLoc == IconLoc.prefix
                        ? _iconPrefix()
                        : _iconSuffix()),
          ),
        ],
      ),
    );
  }

  Widget _iconPrefix() {
    return Row(
      children: [
        if (icon != null)
          SvgPicture.asset(
            icon!,
            width: 20.w,
            height: 20.h,
          ),
        8.w.kW,
        Text(text, style: fontStyle ?? Font.regular.fs20.black()),
      ],
    );
  }

  Widget _iconSuffix() {
    return Row(
      children: [
        Text(text, style: fontStyle ?? Font.regular.fs20.black()),
        8.w.kW,
        if (icon != null)
          SvgPicture.asset(
            icon!,
            width: 20.w,
            height: 20.h,
          ),
      ],
    );
  }
}
