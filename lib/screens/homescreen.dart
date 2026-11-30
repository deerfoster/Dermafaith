import 'package:dermafaith_app/exports/app_exports.dart';

class DermafaithHome extends StatelessWidget {
  const DermafaithHome({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: DermafaithColorsApp.dashboardColor,
      appBar: DermafaithAppBar(),
      body: const Center(
        child: Text('¡Hola Mundo!'),
      ),
    );
  }
}