import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// Responsive padding widget
class ResponsivePadding extends StatelessWidget {
  final Widget child;
  final EdgeInsets? padding;
  final double? all;
  final double? horizontal;
  final double? vertical;
  final double? top;
  final double? bottom;
  final double? left;
  final double? right;

  const ResponsivePadding({
    super.key,
    required this.child,
    this.padding,
    this.all,
    this.horizontal,
    this.vertical,
    this.top,
    this.bottom,
    this.left,
    this.right,
  });

  @override
  Widget build(BuildContext context) {
    if (padding != null) {
      return Padding(
        padding: EdgeInsets.fromLTRB(
          padding!.left.w,
          padding!.top.h,
          padding!.right.w,
          padding!.bottom.h,
        ),
        child: child,
      );
    }

    return Padding(
      padding: EdgeInsets.only(
        top: (top ?? vertical ?? all ?? 0).h,
        bottom: (bottom ?? vertical ?? all ?? 0).h,
        left: (left ?? horizontal ?? all ?? 0).w,
        right: (right ?? horizontal ?? all ?? 0).w,
      ),
      child: child,
    );
  }
}

/// Responsive sized box
class ResponsiveSizedBox extends StatelessWidget {
  final double? width;
  final double? height;
  final Widget? child;

  const ResponsiveSizedBox({
    super.key,
    this.width,
    this.height,
    this.child,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width?.w,
      height: height?.h,
      child: child,
    );
  }
}

/// Responsive text widget
class ResponsiveText extends StatelessWidget {
  final String text;
  final TextStyle? style;
  final TextAlign? textAlign;
  final int? maxLines;
  final TextOverflow? overflow;

  const ResponsiveText(
    this.text, {
    super.key,
    this.style,
    this.textAlign,
    this.maxLines,
    this.overflow,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: style?.copyWith(
        fontSize: style?.fontSize?.sp,
      ),
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: overflow,
    );
  }
}

/// Responsive container with border radius
class ResponsiveContainer extends StatelessWidget {
  final Widget? child;
  final double? width;
  final double? height;
  final EdgeInsets? padding;
  final EdgeInsets? margin;
  final double? borderRadius;
  final Color? color;
  final BoxDecoration? decoration;

  const ResponsiveContainer({
    super.key,
    this.child,
    this.width,
    this.height,
    this.padding,
    this.margin,
    this.borderRadius,
    this.color,
    this.decoration,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width?.w,
      height: height?.h,
      padding: padding != null
          ? EdgeInsets.fromLTRB(
              padding!.left.w,
              padding!.top.h,
              padding!.right.w,
              padding!.bottom.h,
            )
          : null,
      margin: margin != null
          ? EdgeInsets.fromLTRB(
              margin!.left.w,
              margin!.top.h,
              margin!.right.w,
              margin!.bottom.h,
            )
          : null,
      decoration: decoration ??
          (borderRadius != null || color != null
              ? BoxDecoration(
                  color: color,
                  borderRadius: borderRadius != null
                      ? BorderRadius.circular(borderRadius!.r)
                      : null,
                )
              : null),
      child: child,
    );
  }
}

