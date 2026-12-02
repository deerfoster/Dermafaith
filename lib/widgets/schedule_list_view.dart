import 'package:dermafaith_app/exports/app_exports.dart';

class DermafaithSchedule extends StatelessWidget {
  final Map<DateTime, List<dynamic>> events;
  final DateTime selectedDay;
  final ValueChanged<DateTime> onDaySelected;

  const DermafaithSchedule({
    super.key,
    required this.events,
    required this.selectedDay,
    required this.onDaySelected,
  });

  bool _isSameDay(DateTime a, DateTime b) => 
  a.year == b.year && a.month == b.month && a.day == b.day;

  @override
  Widget build(BuildContext context) {
    final scheduledEntries = events.entries
    .where((entry) => entry.value.isNotEmpty)
    .toList()
    ..sort((a, b) => a.key.compareTo(b.key));

    if(scheduledEntries.isEmpty){
      return const Padding(
        padding: EdgeInsets.symmetric(vertical: 24.0),
        child: Center(
          child: Text('There`s no routines here yet.'),
        ),
      );
    }
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: scheduledEntries.length,
      itemBuilder: (context, Index){
        final day = scheduledEntries[Index].key;
        final dayRoutines = scheduledEntries[Index].value;
        final isSelected = _isSameDay(day, selectedDay);

        final stepsSummary = dayRoutines
        .map((item) => item is Map ? (item['step']?.toString() ?? '') : item.toString())
        .where((text) => text.isNotEmpty)
        .join(', ');

        return Card(
          color: DermafaithColorsApp.color2,
          margin: const EdgeInsets.symmetric(vertical: 15.0),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15.0)
          ),
          child: ListTile(
            selected: isSelected,
            onTap: () => onDaySelected(day),
            title: Padding(
              padding: const EdgeInsets.symmetric(vertical: 5.0),
              child: Text('${day.day}/${day.month}/${day.year}',
              style: const TextStyle(color: DermafaithColorsApp.color3, fontWeight: FontWeight.bold),
              ),
            ),
            subtitle: Padding(
              padding: const EdgeInsets.symmetric(vertical: 10.0),
              child: Text(stepsSummary.isNotEmpty ? stepsSummary : '${dayRoutines.length} Routine(s)', style: TextStyle(color: DermafaithColorsApp.color3),
              ),
            ),
            trailing: Text('${dayRoutines.length}', style: TextStyle(color: DermafaithColorsApp.color3, fontSize: 20.0)),
          ),
        );
      }
    );
  }
}
