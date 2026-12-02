import 'package:dermafaith_app/exports/app_exports.dart';

class DermafaithAddRoutine extends StatelessWidget{
  final VoidCallback onPressed;

  const DermafaithAddRoutine({
    super.key,
    required this.onPressed
  });

  @override
  Widget build(BuildContext context){
    return Padding(
      padding: const EdgeInsets.only(bottom: 90.0),
      child: FloatingActionButton(
        onPressed: onPressed,
        backgroundColor: DermafaithColorsApp.color4,
        foregroundColor: DermafaithColorsApp.color5,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(25.0)
        ),
        child: const AwesomeIconsLinear(icon: AwesomeIcons.gridElementPlusLinear, strokeColor: DermafaithColorsApp.color5, size: 25.0),
      ),
    );
  }
}