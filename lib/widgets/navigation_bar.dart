import 'package:dermafaith_app/exports/app_exports.dart';

class DermafaithBttnNav extends StatelessWidget {
  final int selectedIndex;
  final Function(int) onItemSelected;

  const DermafaithBttnNav({
    super.key,
    required this.selectedIndex,
    required this.onItemSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 20.0, right: 20.0, bottom: 20.0),
      child: Container(
        height: 70.0,
        decoration: BoxDecoration(
          color: DermafaithColorsApp.color4,
          borderRadius: BorderRadius.circular(30.0),
          boxShadow: [
            BoxShadow(
              color: DermafaithColorsApp.shadowAppBarColor,
              blurRadius: 2,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _buildNavItem(0, AwesomeIcons.essentialHome2Linear),
            _buildNavItem(1, AwesomeIcons.helpHeartAddLinear),
            _buildNavItem(2, AwesomeIcons.contentEditArchiveBookLinear),
            _buildNavItem(3, AwesomeIcons.usersUserLinear),
          ],
        ),
      ),
    );
  }
  Widget _buildNavItem(int index, dynamic icon) {
    final isSelected = selectedIndex == index;
    return GestureDetector(
      onTap: () => onItemSelected(index),
      behavior: HitTestBehavior.opaque,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 12.0),
        decoration: BoxDecoration(
          color: isSelected ? const Color.fromARGB(255, 33, 16, 28) : Colors.transparent,
          borderRadius: BorderRadius.circular(30.0),
        ),
        child: AwesomeIconsLinear(
          icon: icon,
          size: 30.0,
          strokeColor: isSelected 
              ? const Color.fromARGB(255, 146, 165, 166)
              : DermafaithColorsApp.color5,
        ),
      ),
    );
  }
}