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
    final sortedDays = events.keys.toList()..sort((a, b) => a.compareTo(b));

    final routineItems = [];
    for (final day in sortedDays) {
      final routines = events[day] ?? [];
      for (final routine in routines) {
        if (routine is Map) {
          routineItems.add({
            'day': day,
            'step': routine['step']?.toString() ?? '',
            'hour': routine['hour']?.toString() ?? '',
            'complete': routine['complete'] ?? false,
          });
        }
      }
    }
    if (routineItems.isEmpty) {
      return const Padding(
        padding: EdgeInsets.symmetric(vertical: 24.0),
        child: Center(child: Text("There's no routines avaible yet")),
      );
    }
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: routineItems.length,
      itemBuilder: (context, index) {
        final item = routineItems[index];
        final day = item['day'] as DateTime;
        final step = item['step'] as String;
        final hour = item['hour'] as String;
        final isSelected = _isSameDay(day, selectedDay);

        return Card(
          color: DermafaithColorsApp.color2,
          margin: const EdgeInsets.symmetric(vertical: 10.0),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15.0),
          ),
          child: ListTile(
            enabled: false,
            selected: isSelected,
            onTap: () => onDaySelected(day),
            title: Padding(
              padding: const EdgeInsets.symmetric(vertical: 5.0),
              child: Text(
                step,
                style: const TextStyle(
                  color: DermafaithColorsApp.color3,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            subtitle: Padding(
              padding: const EdgeInsets.symmetric(vertical: 10.0),
              child: Text(
                '${day.day}/${day.month}/${day.year}',
                style: TextStyle(color: DermafaithColorsApp.color3),
              ),
            ),
            trailing: hour.isNotEmpty
                ? Text(
                    hour,
                    style: TextStyle(
                      color: DermafaithColorsApp.color3,
                      fontSize: 20.0,
                    ),
                  )
                : null,
          ),
        );
      },
    );
  }
}
