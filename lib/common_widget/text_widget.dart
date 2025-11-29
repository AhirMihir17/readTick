
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../style/app_style.dart';
import '../style/color.dart';

class TextWidget extends StatelessWidget {
  const TextWidget({
    super.key,
    this.text,
    this.color =colorBlack,
    this.fontSize,
    this.fontFamily,
    this.letterSpacing,
    this.textAlign,
    this.onTap,
    this.fontWeight,
    this.textOverflow,
    this.maxLines,
    this.textHeight,
    this.textStyle,
    this.decoration,
  });

  final String? text;
  final Color? color;
  final double? fontSize, letterSpacing, textHeight;
  final String? fontFamily;
  final TextAlign? textAlign;
  final GestureTapCallback? onTap;
  final FontWeight? fontWeight;
  final TextOverflow? textOverflow;
  final int? maxLines;
  final TextStyle? textStyle;
  final TextDecoration? decoration;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Text(
        text?.trim() ?? '',
        textAlign: textAlign,
        maxLines: maxLines,
        overflow: textOverflow,
        style: textStyle ??
            AppStyle.text500.copyWith(
              color: color??colorBlack,
              height: textHeight,
              fontSize: (fontSize ?? 14).sp,
              letterSpacing: letterSpacing,
              decoration: decoration,
              fontFamily: fontFamily,
              fontWeight: fontWeight ?? FontWeight.w500,
            ),
      ),
    );
  }
}
