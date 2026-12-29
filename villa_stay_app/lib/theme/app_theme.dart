import 'package:material_ui/material_ui.dart';

// Colours taken from the Figma design.
class AppColors {
  static const Color pink = Color(0xFFE8A0B5);
  static const Color lightPink = Color(0xFFFCE8EF);
  static const Color darkPink = Color(0xFF8E3557);
  static const Color text = Color(0xFF241C20);
  static const Color grey = Color(0xFF6F686B);
  static const Color border = Color(0xFFE9E5E7);
}

// Setting fontFamily here applies Open Sans to the whole app.
final ThemeData appTheme = ThemeData(
  fontFamily: 'OpenSans',
  scaffoldBackgroundColor: Colors.white,
  colorScheme: ColorScheme.fromSeed(
    seedColor: AppColors.pink,
    primary: AppColors.darkPink,
    surface: Colors.white,
  ),
);

// Text styles used on many pages.
class AppText {
  static const TextStyle title = TextStyle(
    fontSize: 26,
    fontWeight: FontWeight.w700,
    color: AppColors.text,
    height: 1.25,
  );

  static const TextStyle heading = TextStyle(
    fontSize: 17,
    fontWeight: FontWeight.w700,
    color: AppColors.text,
  );

  static const TextStyle label = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    color: AppColors.text,
  );

  static const TextStyle body = TextStyle(fontSize: 14, color: AppColors.grey);

  static const TextStyle link = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    color: AppColors.darkPink,
  );
}