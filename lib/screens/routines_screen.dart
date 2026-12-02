import 'package:dermafaith_app/exports/app_exports.dart';

class DermafaithRoutines extends StatefulWidget {
  final String? titulo;

  const DermafaithRoutines({
    super.key,
    this.titulo,
  });

  @override
  State<DermafaithRoutines> createState() => _DermafaithRoutinesState();
}

class _DermafaithRoutinesState extends State<DermafaithRoutines>{
  DateTime _focusedMonth = DateTime(DateTime.now().year, DateTime.now().month, 1);
  DateTime _selectedDay = DateTime(DateTime.now().year, DateTime.now().month, DateTime.now().day);

  late final Map<DateTime, List<dynamic>> _events = {
    DateTime(DateTime.now().year, DateTime.now().month, DateTime.now().day): [
      {'step' : 'Cleanser', 'hour' : '08:00', 'complete' : false},
    ]
  };

  Future<void> _openAddSchedule() async {
    final newSchedule = await showModalBottomSheet(
      context: context, 
      isScrollControlled: true,
      backgroundColor: DermafaithColorsApp.color4,
      builder: (_) => DermafaithAddSheet(selectedDay: _selectedDay)
    );

    if (newSchedule == null) return;

    final normalizedDay = DateTime(
      _selectedDay.year,
      _selectedDay.month,
      _selectedDay.day
    );

    setState(() {
      _events.putIfAbsent(normalizedDay, () => []);
      _events[normalizedDay]!.add(newSchedule);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: DermafaithColorsApp.color3,
      appBar: DermafaithAppBar(),
      body: SingleChildScrollView(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text('Routines', style: TextStyle(fontSize: 25.0, fontWeight: FontWeight.bold)),
                ),
                SizedBox(height: 5.0),
                DermafaithGridviewCalendar(
                  focusedMonth: _focusedMonth, 
                  selectedDay: _selectedDay, 
                  events: _events, 
                  onDaySelected: (day){
                    setState(() {
                      _selectedDay = day;
                    });
                  }, 
                  onMonthChanged: (month){
                    setState(() {
                      _focusedMonth = month;
                    });
                  }
                ),
                SizedBox(height: 10.0),
                DermafaithSchedule(
                  events: _events, 
                  selectedDay: _selectedDay, 
                  onDaySelected: (day){
                    setState(() {
                      _selectedDay = day;
                      _focusedMonth = DateTime(day.year, day.month, 1);
                    });
                  }
                ),
              ],
            ),
          )
        ),
      ),
      floatingActionButton: DermafaithAddRoutine(onPressed: _openAddSchedule),
    );
  }
}