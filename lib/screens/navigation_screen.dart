import 'package:dermafaith_app/exports/app_exports.dart';

class DermafaithNavigationBar extends StatefulWidget {
  const DermafaithNavigationBar({super.key});

  @override
  State<DermafaithNavigationBar> createState() => _DermafaithNavigationBarState();
}

class _DermafaithNavigationBarState extends State<DermafaithNavigationBar> {
  int _selectedIndex = 0;

  final List<Widget> _pages = [
    const DermafaithHome(), 
    const Center(child: Text('Favorites Screen')),
    const Center(child: Text('Routine Screen')),
    const Center(child: Text('Profile Screen')),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: DermafaithColorsApp.dashboardColor,
      extendBody: true,
      appBar: DermafaithAppBar(), 
      body: IndexedStack(
        index: _selectedIndex,
        children: _pages,
      ),

      bottomNavigationBar: DermafaithBttnNav(
        selectedIndex: _selectedIndex,
        onItemSelected: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
      ),
    );
  }
}