import 'package:dermafaith_app/exports/app_exports.dart';

class DermafaithAppRoutes {
  const DermafaithAppRoutes._();

  static const String home = '/';
  static const String routines = '/routines';
  static const String favorites = '/favorites';
  static const String profiles = '/profiles';
  static const String details = '/details';

  static final Map<String, WidgetBuilder> routes = <String, WidgetBuilder>{
    home: (BuildContext context) => const DermafaithNavigationBar(),
    routines: (BuildContext context) => const DermafaithRoutines(),
    favorites: (BuildContext context) => const FavoritesScreen(),
    profiles: (BuildContext context) => const ProfileScreen(),
  };
}