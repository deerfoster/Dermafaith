import 'package:dermafaith_app/exports/app_exports.dart';

class DermafaithHome extends StatelessWidget {
  final ValueChanged<int>? onSelectTab;

  const DermafaithHome({super.key, this.onSelectTab});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        DermafaithAppBar(onSelectTab: onSelectTab),
        Expanded(
          child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 20.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 10.0),
                      Text('Welcome, @User!', style: TextStyle(fontFamily: 'Amarna.ttf', fontSize: 20.0, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 30.0),
                      DermafaithCardAsset(
                        dermaLabel: 'Daily Routines',
                        dermaTitle: 'Here you can start your journey into a brand new Skincare experience.',
                        dermaBtton: 'Start Routine',
                        dermaImage: 'assets/images/stockImage_01.png',
                        onTap: () {
                          onSelectTab?.call(2);
                        },
                      ),
                      const SizedBox(height: 30.0),
                      Row(
                        children: [
                          DermafaithBtton(
                            dermaIcon: AwesomeIconsLinear(
                              icon: AwesomeIcons.usersProfileCircleLinear,
                              strokeColor: DermafaithColorsApp.color3,
                              size: 30.0,
                              ),
                            dermaLabel: 'My Information',
                            onTap: (){
                              onSelectTab?.call(3);
                            }
                            ),
                            DermafaithBtton(
                            dermaIcon: AwesomeIconsLinear(
                              icon: AwesomeIcons.helpMagicStarLinear,
                              strokeColor: DermafaithColorsApp.color3,
                              size: 30.0,
                              ),
                            dermaLabel: 'My Favorites',
                            onTap: (){
                              onSelectTab?.call(1);
                            }
                            ),
                            DermafaithBtton(
                            dermaIcon: AwesomeIconsLinear(
                              icon: AwesomeIcons.gridElement3Linear,
                              strokeColor: DermafaithColorsApp.color3,
                              size: 30.0,
                              ),
                            dermaLabel: 'My Routines',
                            onTap: (){
                              onSelectTab?.call(2);
                            }
                            ),
                        ],
                      ),
                      const SizedBox(height: 30.0),
                      DermafaithImage(
                        dermaImage: 'assets/images/stockImage_02.png',
                        height: 100.0,
                      ),
                      const SizedBox(height: 30.0),
                      DermafaithCardAssetText(
                        dermaLabel: 'Favorite Products',
                        dermaText: 'Do you have any products in mind? Here you can save all of them, try it.',
                        dermaBtton: 'Select favorites',
                        onTap: () {
                          onSelectTab?.call(1);
                        },
                      ),
                      const SizedBox(height: 80.0),
                    ],
                  ),
              ),
        ),
      ],
    );
  }
}