import 'package:flutter/material.dart';

class Layout {
  static getSize(BuildContext context) {
    return MediaQuery.of(context).size;
  }

  static getScreenHeight(BuildContext context) {
    return getSize(context).height;
  }

  static getScreenWidth(BuildContext context) {
    return getSize(context).width;
  }

  static getHeight(BuildContext context, double pixels) {
    return getScreenHeight(context) * pixels / 932;
  }

  static getWidth(BuildContext context, double pixels) {
    return getScreenWidth(context) * pixels / 430;
  }
}
