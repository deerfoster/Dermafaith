import 'package:dermafaith_app/exports/app_exports.dart';

class DermafaithCardAssetText extends StatelessWidget {

  final String? derma_label;
  final String? derma_text;
  final String? derma_btton;
  final VoidCallback? onTap;

  const DermafaithCardAssetText({
    super.key,
    this.derma_label,
    this.derma_text,
    this.derma_btton,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Padding(padding: 
        EdgeInsets.only(left: 15.0, bottom: 5.0),
        child: Text(derma_label ?? '', 
        style: TextStyle(
          color: DermafaithColorsApp.color2, 
          fontFamily: 'Amarna.ttf', 
          fontSize: 14.0
          )
          ),
        ),
        Card(
        color: DermafaithColorsApp.color2,
        elevation: 1.5,
        shadowColor: DermafaithColorsApp.shadowAppBarColor,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.all(Radius.circular(15.0))),
        child: Padding(
          padding: const EdgeInsets.all(30.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                derma_text ?? '',
                softWrap: true,
                textAlign: TextAlign.center,
                style: 
                TextStyle(
                  fontWeight: FontWeight.normal,
                  fontSize: 18.0,
                  fontFamily: 'Amarna.ttf',
                  color: DermafaithColorsApp.color3,
                ),
              ),
                const SizedBox(height: 25.0),
                InkWell(
                  splashColor: DermafaithColorsApp.shadowAppBarColor,
                  onTap: onTap,
                  borderRadius: BorderRadius.circular(8.0),
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 4.0, vertical: 4.0),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        AwesomeIconsLinear(
                          icon: AwesomeIcons.arrowCircleDownLinear,
                          size: 25.0,
                          strokeColor: DermafaithColorsApp.color3,
                        ),
                        const SizedBox(width: 8.0),
                         Flexible(
                           child: Text(
                            derma_btton ?? '', 
                            style: TextStyle(
                              fontWeight: FontWeight.normal,
                              fontSize: 15.0,
                              fontFamily: 'Amarna.ttf',
                              color: DermafaithColorsApp.color3,
                            ),
                            ),
                         )
                      ],
                    ),
                    ),
                )
            ],
          ),
        ),
        ),
      ],
    );
  }
}