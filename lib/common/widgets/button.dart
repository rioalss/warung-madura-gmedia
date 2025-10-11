import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:flutter_svg/svg.dart';
import 'package:warung_madura_gmedia/common/utils/extension/double_extension.dart';
import 'package:warung_madura_gmedia/theme/color.dart';
import 'package:warung_madura_gmedia/theme/typography.dart';

enum IconLoc { prefix, suffix }

class Button extends StatelessWidget {
  const Button({
    super.key,
    required this.onPressed,
    required this.text,
    this.icon,
    this.width,
    this.height,
    this.fontStyle,
    this.bgColor,
    this.iconLoc = IconLoc.prefix,
    this.disabled = false,
    this.iconColor,
    this.gap,
    this.outline = false,
    this.outlineColor,
  });

  final Function()? onPressed;
  final String text;
  final String? icon;
  final Color? iconColor;
  final double? gap;
  final double? width;
  final double? height;
  final Color? bgColor;
  final TextStyle? fontStyle;
  final IconLoc iconLoc;
  final bool disabled;
  final bool outline;
  final Color? outlineColor;

  @override
  Widget build(BuildContext context) {
    final Color effectiveBg =
        outline ? Colors.transparent : (bgColor ?? BaseColor.blue500);

    final Color effectiveBorder =
        outlineColor ?? (bgColor ?? BaseColor.blue500);

    final Color effectiveText =
        outline ? effectiveBorder : BaseColor.grayscale50;

    return ElevatedButton(
      onPressed: disabled ? null : onPressed,
      style: ElevatedButton.styleFrom(
        elevation: outline ? 0 : 1,
        backgroundColor: effectiveBg,
        surfaceTintColor: Colors.transparent,
        side: outline
            ? BorderSide(color: effectiveBorder, width: 1.5)
            : BorderSide.none,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8.r),
        ),
        fixedSize: Size(width ?? double.infinity, height ?? 48.h),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Expanded(
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: icon == null
                  ? Text(
                      text,
                      style: (fontStyle ??
                              Font.medium.fs16().copyWith(color: effectiveText))
                          .copyWith(
                        color:
                            disabled ? BaseColor.grayscale400 : effectiveText,
                      ),
                    )
                  : iconLoc == IconLoc.prefix
                      ? _iconPrefix(effectiveText)
                      : _iconSuffix(effectiveText),
            ),
          ),
        ],
      ),
    );
  }

  Widget _iconPrefix(Color textColor) {
    return Row(
      children: [
        if (icon != null)
          SvgPicture.asset(
            icon!,
            colorFilter:
                ColorFilter.mode(iconColor ?? textColor, BlendMode.srcIn),
            width: 14.w,
            height: 14.h,
          ),
        gap?.w.kW ?? 8.w.kW,
        Text(text,
            style: fontStyle ?? Font.medium.fs16().copyWith(color: textColor)),
      ],
    );
  }

  Widget _iconSuffix(Color textColor) {
    return Row(
      children: [
        Text(text,
            style: fontStyle ?? Font.medium.fs16().copyWith(color: textColor)),
        gap?.w.kW ?? 8.w.kW,
        if (icon != null)
          SvgPicture.asset(
            icon!,
            colorFilter:
                ColorFilter.mode(iconColor ?? textColor, BlendMode.srcIn),
            width: 14.w,
            height: 14.h,
          ),
      ],
    );
  }
}

class LoadingButton extends StatelessWidget {
  const LoadingButton({super.key, this.width, this.height, this.bgColor});
  final double? width;
  final double? height;
  final Color? bgColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width ?? double.infinity,
      height: height ?? 48.h,
      decoration: BoxDecoration(
        color: bgColor ?? BaseColor.blue500,
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: const SpinKitThreeBounce(
        color: Colors.white,
        size: 20,
      ),
    );
  }
}
