import 'package:flutter/material.dart';

class Responsive {
  static double width(BuildContext context) => MediaQuery.of(context).size.width;
  static double height(BuildContext context) => MediaQuery.of(context).size.height;

  static double font(BuildContext context, double size) {
    return size * (width(context) / 375);
  }

  static EdgeInsets pagePadding(BuildContext context) {
    return const EdgeInsets.symmetric(horizontal: 16.0);
  }
}