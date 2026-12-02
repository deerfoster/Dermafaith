import 'package:dermafaith_app/exports/app_exports.dart';

class DermafaithGridviewCalendar extends StatelessWidget{
  final DateTime focusedMonth;
  final DateTime selectedDay;
  final Map<DateTime, List> events;
  final ValueChanged<DateTime> onDaySelected;
  final ValueChanged<DateTime> onMonthChanged;

  const DermafaithGridviewCalendar({
    super.key,
    required this.focusedMonth,
    required this.selectedDay,
    required this.events,
    required this.onDaySelected,
    required this.onMonthChanged
  });

  DateTime _normalize(DateTime d) => DateTime(d.year, d.month, d.day);

  bool _isSameDay(DateTime a, DateTime b) => a.year == b.year && a.month == b.month && a.day == b.day;

  List <DateTime?> _buildMonthCells() {
    final firstDay = DateTime(focusedMonth.year, focusedMonth.month, 1);
    final daysInMonth = DateTime(focusedMonth.year, focusedMonth.month + 1, 0).day;
    final leadingEmpty = firstDay.weekday - 1;

    final cells = <DateTime?>[];
    for (int i = 0; i < leadingEmpty; i++){
      cells.add(null);
    }
    for (int day = 1; day <= daysInMonth; day++){
      cells.add(DateTime(focusedMonth.year, focusedMonth.month, day));
    }
    return cells;
  }

  @override
  Widget build(BuildContext context){
    final cells = _buildMonthCells();
    final today = _normalize(DateTime.now());
    const weekLabels = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          children: [
            IconButton(
              color: DermafaithColorsApp.color2,
              iconSize: 40.0,
              icon: const Icon(Icons.chevron_left),
              onPressed: () => onMonthChanged(DateTime(focusedMonth.year, focusedMonth.month - 1, 1)),
            ),
            Text('${focusedMonth.month}/${focusedMonth.year}', style: const TextStyle(fontSize: 18.0, fontWeight: FontWeight.bold, color: DermafaithColorsApp.color2)
            ),
            IconButton(
              color: DermafaithColorsApp.color2,
              iconSize: 40.0,
              icon: const Icon(Icons.chevron_right),
              onPressed: () => onMonthChanged(DateTime(focusedMonth.year, focusedMonth.month + 1, 1)),
            ),
          ],
        ),
        const SizedBox(height: 8.0),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 15.0, vertical: 15.0),
          decoration: BoxDecoration(
            color: DermafaithColorsApp.color2,
            borderRadius: BorderRadius.circular(30.0),
          ),
          child: Row(
            children: weekLabels
            .map(
              (label) => Expanded(
                child: Center(
                  child: Text(
                    label, 
                    style: const TextStyle(fontWeight: FontWeight.bold, color: DermafaithColorsApp.color3), 
                  ),
                )
              )
            )
            .toList(),
          ),
        ),
        const SizedBox(height: 15.0),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: cells.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 7,
            crossAxisSpacing: 6,
            mainAxisSpacing: 6,
            childAspectRatio: 1.0
          ), 
          itemBuilder: (context, index){
            final date = cells[index];
            if (date == null){
              return const SizedBox.shrink();
            }

            final normalized = _normalize(date);
            final isSelected = _isSameDay(normalized, _normalize(selectedDay));
            final isToday = _isSameDay(normalized, today);
            final hasEvents = (events[normalized]?.isNotEmpty ?? false);

            return GestureDetector(
              onTap: () => onDaySelected(normalized),
              child: Container(
                decoration: BoxDecoration(
                  color: isSelected ? DermafaithColorsApp.color2 : Colors.transparent,
                  borderRadius: BorderRadius.circular(15.0),
                  border: Border.all(
                    color: isToday ? DermafaithColorsApp.color2 : DermafaithColorsApp.color2,
                    width: 2.5
                  )
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('${date.day}', style: 
                      TextStyle(
                        fontWeight: isSelected? FontWeight.bold : FontWeight.normal,
                        color: isSelected? DermafaithColorsApp.color3 : DermafaithColorsApp.color2
                      )
                    ),
                    if (hasEvents)
                      Container(
                        margin: const EdgeInsets.only(top: 3.0),
                        width: 5.0,
                        height: 5.0,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: isSelected ? DermafaithColorsApp.color3: DermafaithColorsApp.color2
                        ),
                      )
                  ],
                ),
              ),
            );
          }
        )
      ],
    );
  }
}