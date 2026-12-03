import 'package:dermafaith_app/exports/app_exports.dart';

class DermafaithNavigationBar extends StatefulWidget {
  const DermafaithNavigationBar({super.key});

  @override
  State<DermafaithNavigationBar> createState() =>
      _DermafaithNavigationBarState();
}

class _DermafaithNavigationBarState extends State<DermafaithNavigationBar> {
  int _selectedIndex = 0;

  void _selectTab(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> pages = <Widget>[
      DermafaithHome(onSelectTab: _selectTab),
      FavoritesScreen(onSelectTab: _selectTab),
      DermafaithRoutines(onSelectTab: _selectTab),
      ProfileScreen(onSelectTab: _selectTab),
    ];

    return Scaffold(
      backgroundColor: DermafaithColorsApp.dashboardColor,
      extendBody: true,
      body: IndexedStack(index: _selectedIndex, children: pages),
      bottomNavigationBar: DermafaithBttnNav(
        selectedIndex: _selectedIndex,
        onItemSelected: _selectTab,
      ),
    );
  }
}
