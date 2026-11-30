import 'package:dermafaith_app/exports/app_exports.dart';

class DermafaithImage extends StatelessWidget {

  final String? derma_image;
  final double? height;

  const DermafaithImage({
    super.key,
    this.derma_image,
    this.height = 150.0,
  });

  @override
  Widget build(BuildContext context) {
    if (derma_image == null || derma_image!.isEmpty) {
      return const SizedBox.shrink(); 
    }
    return Material(
      color: DermafaithColorsApp.color2,
      borderRadius: BorderRadius.circular(15.0),
      clipBehavior: Clip.antiAlias,
      child: Container(
        width: double.infinity,
        height: height,
        child: Image.asset(derma_image!, fit: BoxFit.cover),
      ),
    );
  }

}