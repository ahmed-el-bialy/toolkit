import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

abstract class AppSpacing {
  static SizedBox verticalSpacing(double height) => SizedBox(height: height.h);

  static SizedBox horizontalSpacing(double width) => SizedBox(width: width.w);

  static SliverToBoxAdapter sliverVerticalSpacing(double height) =>
      SliverToBoxAdapter(child: SizedBox(height: height.h));

  static EdgeInsets edgeHorizontal(double value) =>
      EdgeInsets.symmetric(horizontal: value.w);

  static EdgeInsets edgeVertical(double value) =>
      EdgeInsets.symmetric(vertical: value.h);

  static EdgeInsets edgeAll(double value) => EdgeInsets.all(value.r);

  static EdgeInsets edgeSymmetric({
    double horizontal = 0,
    double vertical = 0,
  }) => EdgeInsets.symmetric(horizontal: horizontal.w, vertical: vertical.h);

  static EdgeInsets edgeOnly({
    double left = 0,
    double top = 0,
    double right = 0,
    double bottom = 0,
  }) => EdgeInsets.only(
    left: left.w,
    top: top.h,
    right: right.w,
    bottom: bottom.h,
  );
}
