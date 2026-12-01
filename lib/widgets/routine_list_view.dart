import 'package:dermafaith_app/exports/app_exports.dart';

class RoutineListView extends StatelessWidget {
  final List<dynamic> dayEvents;
  final Function(bool?, int) onCheckBoxChanged;

  const RoutineListView({
    super.key,
    required this.dayEvents,
    required this.onCheckBoxChanged,
  });

  @override
  Widget build(BuildContext context) {
    if (dayEvents.isEmpty){
      return const Center(
        child: Text('No tienes rutinas agendadas, presiona "+" para agregar una.',
        textAlign: TextAlign.center,
        style: TextStyle(color: Color.fromARGB(255, 174, 164, 134)),
        ),
      );
    }
    return ListView.builder(
      padding: EdgeInsets.only(left: 80.0, bottom: 8.0),
      itemCount: dayEvents.length,
      itemBuilder: (context, index){
        final routine = dayEvents[index];
        return Card(
          margin: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15.0)),
          elevation: 2.0,
          child: ListTile(
            leading: CircleAvatar(
              backgroundColor: DermafaithColorsApp.color3,
              child: const AwesomeIconsLinear(icon: AwesomeIcons.essentialEmojiNormalLinear, strokeColor: DermafaithColorsApp.color2),
            ),
            title: Text(
              routine['paso'] ?? 'Sin nombre',
              style: const TextStyle(fontWeight: FontWeight.bold)
            ),
            subtitle: Text(routine['hora'] ?? ''),
            trailing: Checkbox(
              activeColor: DermafaithColorsApp.color3,
              value: routine['completado'] ?? false, 
              onChanged: (val) => onCheckBoxChanged(val, index),
            ),
          ),
        );
      }
    );
  }
}