import 'package:dermafaith_app/exports/app_exports.dart';

class DermafaithCardAsset extends StatelessWidget {

  final String ch_image;
  final String? ch_title;
  final String ch_description;
  final double? width;
  final double? height;

  const DermafaithCardAsset({
    super.key,
    required this.ch_image,
    this.ch_title,
    required this.ch_description,
    this.width = 200,
    this.height = 250,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      
    );
  }

}