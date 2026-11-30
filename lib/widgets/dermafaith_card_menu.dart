import 'package:dermafaith_app/exports/app_exports.dart';

class DermafaithBtton extends StatelessWidget {

  final Widget? derma_icon;
  final String? derma_label;
  final VoidCallback onTap;
  final double? width;
  final double? height;

  const DermafaithBtton({
    super.key,
    this.derma_icon,
    this.derma_label,
    required this.onTap,
    this.width = 50.0,
    this.height = 50.0,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4.0),
        child: Material(
          color: DermafaithColorsApp.color2,
          borderRadius: BorderRadius.circular(15.0),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            splashColor: DermafaithColorsApp.shadowAppBarColor,
            onTap: onTap,
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 16.0, horizontal: 8.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (derma_icon != null) derma_icon!, 
                  const SizedBox(height: 8.0),
                  Text(
                    derma_label ?? '',
                    textAlign: TextAlign.center, 
                    style: const TextStyle(
                      fontFamily: 'Amarna.ttf', 
                      fontSize: 11.0,
                      color: DermafaithColorsApp.color3,
                      fontWeight: FontWeight.normal
                      ),
                    )
                ],
              ),
            ),
          ),
        ),
        )
      );
  }

}