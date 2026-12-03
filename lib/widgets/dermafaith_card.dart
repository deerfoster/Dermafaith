import 'package:dermafaith_app/exports/app_exports.dart';

class DermafaithCardAsset extends StatelessWidget {

  final String? dermaImage;
  final String? dermaTitle;
  final String? dermaBtton;
  final String? dermaLabel;
  final VoidCallback? onTap;
  final double? width;
  final double? height;

  const DermafaithCardAsset({
    super.key,
    this.dermaImage,
    this.dermaTitle,
    this.dermaBtton,
    this.dermaLabel,
    this.onTap,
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
        child: Text(dermaLabel ?? '', 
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
                            Text(dermaTitle ?? '', 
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
                                InkWell(
                                  splashColor: DermafaithColorsApp.shadowAppBarColor,
                                  onTap: onTap,
                                  borderRadius: BorderRadius.circular(15.0),
                                  child: Padding(
                                    padding: EdgeInsets.symmetric(horizontal: 4.0, vertical: 4.0),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        AwesomeIconsLinear(icon: AwesomeIcons.arrowCircleDownLinear, size: 25.0, strokeColor: DermafaithColorsApp.color3),
                                        const SizedBox(height: 8.0),
                                        Flexible(
                                          child: Text(
                                            dermaBtton ?? 'Start Routine', style: const TextStyle(fontWeight: FontWeight.normal, fontSize: 15.0, fontFamily: 'Amarna.ttf', color: DermafaithColorsApp.color3),
                                          )
                                        )
                                      ],
                                    ),
                                  ),
                                )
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
                            dermaImage ?? '', 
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