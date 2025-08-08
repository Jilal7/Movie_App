import 'package:flutter/services.dart';
import 'package:task11/helper/constant/colors_resource.dart';

class SystemTheme {
  static final light = SystemUiOverlayStyle.light.copyWith(
    statusBarIconBrightness: Brightness.light,
    statusBarBrightness: Brightness.light,
    statusBarColor: ColorsResource.PRIMARY_COLOR,
    systemNavigationBarColor: ColorsResource.PRIMARY_COLOR,
    systemNavigationBarIconBrightness: Brightness.light,
  );

  static final dark = SystemUiOverlayStyle.dark.copyWith(
    statusBarIconBrightness: Brightness.dark,
    statusBarBrightness: Brightness.dark,
    statusBarColor: ColorsResource.PRIMARY_COLOR,
    systemNavigationBarColor: ColorsResource.PRIMARY_COLOR,
    systemNavigationBarIconBrightness: Brightness.dark,
  );

  static void apply(SystemUiOverlayStyle style) {
    SystemChrome.setSystemUIOverlayStyle(style);
  }
}
