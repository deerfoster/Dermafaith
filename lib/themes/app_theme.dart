import 'package:dermafaith_app/exports/app_exports.dart';

abstract class DermafaithColorsApp(){
  static const Color dashboardColor = Color(0xFFE7DCC5);
  static const Color color2 = Color(0xFF341F1A);
  static const Color color3 = Color(0xFFE7DCC5);
  static const Color color4 = Color(0XFF301728);
  static const Color color5 = Color(0XFFCFE1E2);
  static const Color shadowAppBarColor = Color(0xFF251511);

  static final ThemeData dermaFaithColors = ThemeData(
    fontFamily: 'Amarna.ttf',
    scaffoldBackgroundColor: dashboardColor,
    colorScheme: ColorScheme.fromSeed(
      seedColor: dashboardColor,
      primary: color4,
      secondary: color3,
      surface: color2
      )
    );
}