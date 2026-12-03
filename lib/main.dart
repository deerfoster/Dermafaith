import 'package:dermafaith_app/exports/app_exports.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // App locale for `intl` date formatting. Change 'en' to e.g. 'es' to
  // localize app texts/dates.
  // (Supported `intl` locales require `initializeDateFormatting` for them.)
  await initializeDateFormatting('en', null); // <- change app language here
  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
  } on FirebaseException catch (e) {
    if (e.code != 'duplicate-app') {
      rethrow;
    }
  }
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Dermafaith',
      debugShowCheckedModeBanner: false,

      theme: ThemeData(useMaterial3: true, fontFamily: 'Amarna.ttf'),
      builder: (BuildContext context, Widget? child) {
        // ignore: deprecated_member_use
        return MaterialUiCompatibilityBridge(child: child!);
      },
      initialRoute: DermafaithAppRoutes.home,
      routes: DermafaithAppRoutes.routes,
    );
  }
}
