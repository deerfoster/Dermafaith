import 'package:dermafaith_app/exports/app_exports.dart';

class DermafaithMenuBttn extends StatelessWidget{
  final ValueChanged<int>? onSelectTab;
  const DermafaithMenuBttn({super.key, this.onSelectTab});

  @override
  Widget build(BuildContext context){
    return PopupMenuButton<int>(
      color: DermafaithColorsApp.color4,
      tooltip: 'Menu',
      padding: EdgeInsets.zero,
      icon: AwesomeIconsLinear(
        icon: AwesomeIcons.essentialMenuLinear,
        size: 30.0,
        strokeColor: DermafaithColorsApp.color5,
      ),
      onSelected: (int index){
        onSelectTab?.call(index);
      },
      itemBuilder: (BuildContext context) => <PopupMenuEntry<int>>[
        PopupMenuItem<int>(value: 0, child: const Text('Home', style: TextStyle(color: DermafaithColorsApp.color5))
        ),
        PopupMenuItem<int>(value: 1, child: const Text('Favorites', style: TextStyle(color: DermafaithColorsApp.color5))
        ),
        PopupMenuItem<int>(value: 2, child: const Text('Routines', style: TextStyle(color: DermafaithColorsApp.color5))
        ),
        PopupMenuItem<int>(value: 3, child: const Text('Profile', style: TextStyle(color: DermafaithColorsApp.color5))
        ),
      ]
    );
  }
}
