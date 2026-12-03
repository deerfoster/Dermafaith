import 'package:dermafaith_app/exports/app_exports.dart';
import 'package:firebase_database/firebase_database.dart';

class DermafaithRoutines extends StatefulWidget {
  final String? titulo;
  final ValueChanged<int>? onSelectTab;

  const DermafaithRoutines({
    super.key,
    this.titulo,
    this.onSelectTab,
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

  @override
  void initState() {
    super.initState();
    _loadRoutines();
  }

  Future<void> _loadRoutines() async {
    final snapshot = await FirebaseDatabase.instance.ref('routines').get();

    final rebuilt = <DateTime, List<dynamic>>{};

    if (snapshot.value is Map) {
      final root = snapshot.value as Map;
      root.forEach((dayKey, dayValue) {
        final normalizedDay = _parseDateKey(dayKey.toString());
        if (normalizedDay == null) return;

        final routines = <dynamic>[];
        if (dayValue is Map) {
          dayValue.forEach((_, routine) {
            if (routine is Map) {
              routines.add(Map<String, dynamic>.from(routine));
            }
          });
        } else if (dayValue is List) {
          for (final routine in dayValue) {
            if (routine is Map) {
              routines.add(Map<String, dynamic>.from(routine));
            }
          }
        }

        if (routines.isNotEmpty) {
          rebuilt[normalizedDay] = routines;
        }
      });
    }

    if (!mounted) return;

    setState(() {
      _events.clear();
      _events.addAll(rebuilt);
    });
  }

  DateTime? _parseDateKey(String key) {
    final parts = key.split('-');
    if (parts.length != 3) return null;

    final year = int.tryParse(parts[0]);
    final month = int.tryParse(parts[1]);
    final day = int.tryParse(parts[2]);
    if (year == null || month == null || day == null) return null;

    return DateTime(year, month, day);
  }

  String _dateKey(DateTime day) {
    final year = day.year.toString().padLeft(4, '0');
    final month = day.month.toString().padLeft(2, '0');
    final dayOfMonth = day.day.toString().padLeft(2, '0');
    return '$year-$month-$dayOfMonth';
  }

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

    await FirebaseDatabase.instance
        .ref('routines/${_dateKey(normalizedDay)}')
        .push()
        .set(newSchedule);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: DermafaithColorsApp.color3,
      appBar: DermafaithAppBar(onSelectTab: widget.onSelectTab),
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