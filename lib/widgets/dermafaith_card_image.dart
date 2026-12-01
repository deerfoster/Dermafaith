import 'package:dermafaith_app/exports/app_exports.dart';

class DermafaithImage extends StatelessWidget {

  final String? dermaImage;
  final double? height;

  const DermafaithImage({
    super.key,
    this.dermaImage,
    this.height = 150.0,
  });

  @override
  Widget build(BuildContext context) {
    if (dermaImage == null || dermaImage!.isEmpty) {
      return const SizedBox.shrink(); 
    }
    return Material(
      color: DermafaithColorsApp.color2,
      borderRadius: BorderRadius.circular(15.0),
      clipBehavior: Clip.antiAlias,
      child: SizedBox(
        width: double.infinity,
        height: height,
        child: Image.asset(dermaImage!, fit: BoxFit.cover),
      ),
    );
  }

}