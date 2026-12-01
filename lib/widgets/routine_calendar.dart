import 'package:dermafaith_app/exports/app_exports.dart';

class DermafaithCalendar extends StatelessWidget {
  final DateTime focusedDay;
  final DateTime? selectedDay;
  final Map<DateTime, List<dynamic>> events;
  final Function(DateTime, DateTime) onDaySelected;
  final Function(DateTime) onPageChanged;

  const DermafaithCalendar({
    super.key,
    required this.focusedDay,
    required this.selectedDay,
    required this.events,
    required this.onDaySelected,
    required this.onPageChanged,
  });

  @override
  Widget build(BuildContext context){
    return TableCalendar(
      firstDay: DateTime.utc(2024, 1, 1), 
      lastDay: DateTime.utc(2070, 12, 31),
      focusedDay: focusedDay,
      selectedDayPredicate: (day) => isSameDay(selectedDay, day),
      eventLoader: (day) => events[day] ?? [],
      onDaySelected: onDaySelected,
      onPageChanged: onPageChanged,
      calendarStyle: CalendarStyle(
        todayDecoration: BoxDecoration(
          color: DermafaithColorsApp.color2,
          shape: BoxShape.circle
        ),
        selectedDecoration: const BoxDecoration(
          color: DermafaithColorsApp.color2,
          shape: BoxShape.circle
        ),
        markerDecoration: BoxDecoration(
          color: DermafaithColorsApp.color3,
          shape: BoxShape.circle
        ),
      ),
      headerStyle: const HeaderStyle(
        formatButtonVisible: false,
        titleCentered: true,
        titleTextStyle: TextStyle(
          fontSize: 18.0,
          fontWeight: FontWeight.bold,
          color: DermafaithColorsApp.shadowAppBarColor
        )
      ),
    );
  }

}