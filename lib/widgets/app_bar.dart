import 'package:dermafaith_app/exports/app_exports.dart';

class DermafaithAppBar extends StatelessWidget implements PreferredSizeWidget{
  const DermafaithAppBar({super.key});

  @override
  Widget build(BuildContext context){
    return AppBar(
        backgroundColor: DermafaithColorsApp.color4,
        elevation: 1.5,
        shadowColor: DermafaithColorsApp.shadowAppBarColor,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            bottom: Radius.circular(20.0)
          )
        ),
        leading: Container(
          alignment: Alignment.centerLeft,
          child: Padding(
            padding: const EdgeInsets.only(left: 20.0),
            child: Builder(
              builder: (BuildContext context) {
                return IconButton( 
                  padding: EdgeInsets.zero,
                  icon: AwesomeIconsLinear(icon: AwesomeIcons.essentialMenuLinear, size: 30, strokeColor: DermafaithColorsApp.color5),
                  onPressed: (){Scaffold.of(context).openDrawer();},
                  tooltip: MaterialLocalizations.of(context).openAppDrawerTooltip,
                );
              }
            ),
          ),
        ),
        title: Image.asset('assets/images/DermafaithTitle.png', width: 130.0, height: 90.0),
      );
    }
    @override
    Size get preferredSize => const Size.fromHeight(70.0);
  }