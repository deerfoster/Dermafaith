import 'package:dermafaith_app/exports/app_exports.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
        return MaterialApp(
      title: 'Dermafaith',
      debugShowCheckedModeBanner: false, 
      
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Amarna.ttf'
      ),
      home: const DermafaithNavigationBar(),
    );

  }
}
