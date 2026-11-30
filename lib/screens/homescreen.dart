import 'package:dermafaith_app/exports/app_exports.dart';

class DermafaithHome extends StatelessWidget {
  const DermafaithHome({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 10.0),
              Text('Welcome, @User!', style: TextStyle(fontFamily: 'Amarna.ttf', fontSize: 20.0, fontWeight: FontWeight.bold)),
              const SizedBox(height: 30.0),
              DermafaithCardAsset(
                derma_label: 'Daily Routines',
                derma_title: 'Here you can start your journey into a brand new Skincare experience.',
                derma_btton: 'Start Routine',
                derma_image: 'assets/images/stockImage_01.png',
              ),
              const SizedBox(height: 30.0),
              Row(
                children: [
                  DermafaithBtton(
                    derma_icon: AwesomeIconsLinear(
                      icon: AwesomeIcons.usersProfileCircleLinear,
                      strokeColor: DermafaithColorsApp.color3,
                      size: 30.0,
                      ),
                    derma_label: 'My Information',
                    onTap: (){}
                    ),
                    DermafaithBtton(
                    derma_icon: AwesomeIconsLinear(
                      icon: AwesomeIcons.helpMagicStarLinear,
                      strokeColor: DermafaithColorsApp.color3,
                      size: 30.0,
                      ),
                    derma_label: 'My Favorites',
                    onTap: (){}
                    ),
                    DermafaithBtton(
                    derma_icon: AwesomeIconsLinear(
                      icon: AwesomeIcons.gridElement3Linear,
                      strokeColor: DermafaithColorsApp.color3,
                      size: 30.0,
                      ),
                    derma_label: 'My Routines',
                    onTap: (){}
                    ),
                ],
              ),
              const SizedBox(height: 30.0),
              DermafaithImage(
                derma_image: 'assets/images/stockImage_02.png',
                height: 100.0,
              ),
              const SizedBox(height: 30.0),
              DermafaithCardAssetText(
                derma_label: 'Favorite Products',
                derma_text: 'Do you have any products in mind? Here you can save all of them, try it.',
                derma_btton: 'Select favorites',
                onTap: (){},
              ),
              const SizedBox(height: 80.0),
            ],
          ),
      );
  }
}