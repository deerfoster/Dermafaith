import 'package:dermafaith_app/exports/app_exports.dart';

class DermafaithCardAsset extends StatelessWidget {

  final String? derma_image;
  final String? derma_title;
  final String? derma_btton;
  final String? derma_label;
  final double? width;
  final double? height;

  const DermafaithCardAsset({
    super.key,
    this.derma_image,
    this.derma_title,
    this.derma_btton,
    this.derma_label,
    this.width = 350,
    this.height = 250,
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
        IntrinsicHeight(
              child: Card(
              color: DermafaithColorsApp.color2,
              elevation: 1.5,
              shadowColor: DermafaithColorsApp.shadowAppBarColor,
              margin: EdgeInsets.zero,
              shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.all(Radius.circular(15.0))),
              child: ClipRRect(
                borderRadius: BorderRadiusGeometry.all(Radius.circular(15.0)),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 30.0, vertical: 25.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(derma_title ?? '', 
                            style: 
                            TextStyle(
                              fontWeight: FontWeight.normal,
                              fontSize: 18.0,
                              fontFamily: 'Amarna.ttf',
                              color: DermafaithColorsApp.color3
                              )
                            ),
                            SizedBox(height: 20.0),
                            Row(
                              children: [
                                IconButton(
                                  onPressed: (){}, 
                                  icon: AwesomeIconsLinear(
                                    icon: AwesomeIcons.arrowCircleDownLinear,
                                    size: 25.0,
                                    strokeColor: DermafaithColorsApp.color3,
                                    ),
                                  ),
                                  Text(derma_btton ?? 'Start routine', 
                                  style: 
                                  TextStyle(
                                    fontWeight: FontWeight.normal,
                                    fontSize: 15.0,
                                    fontFamily: 'Amarna.ttf',
                                    color: DermafaithColorsApp.color3
                                    )
                                  ),
                              ],
                            )
                          ],
                        ),
                        ),
                    ),
                    ClipRRect(
                          borderRadius: BorderRadius.only(
                            topRight: Radius.circular(15.0),
                            bottomRight: Radius.circular(15.0)
                          ),
                          child: Image.asset(
                            derma_image ?? '', 
                            width: 120.0, 
                            fit: BoxFit.cover
                          ),
                    )
                  ],
                ),
              ),
              ),
            ),
      ],
    );
  }
}