import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:task11/helper/constant/colors_resource.dart';

class AppThemes {
  static final lightTheme = ThemeData(
    primaryColor: ColorsResource.PRIMARY_COLOR,
    textTheme: GoogleFonts.poppinsTextTheme(),
    scaffoldBackgroundColor: ColorsResource.WHITE_COLOR,
    brightness: Brightness.light,
  );

  static final darkTheme = ThemeData(
    primaryColor: ColorsResource.PRIMARY_COLOR,
    textTheme: GoogleFonts.poppinsTextTheme(ThemeData.dark().textTheme),
    scaffoldBackgroundColor: ColorsResource.PRIMARY_COLOR,
    brightness: Brightness.dark,
  );
}
