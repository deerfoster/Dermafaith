import 'package:dermafaith_app/exports/app_exports.dart';

class DermafaithAddSheet extends StatefulWidget{
  final DateTime selectedDay;

  const DermafaithAddSheet({
    super.key,
    required this.selectedDay,
  });

  @override
  State<DermafaithAddSheet> createState() => _DermafaithAddSheetState();
}

class _DermafaithAddSheetState extends State<DermafaithAddSheet>{
  final TextEditingController _stepController = TextEditingController();
  final TextEditingController _hourController = TextEditingController();

  @override
  void dispose(){
    _stepController.dispose();
    _hourController.dispose();
    super.dispose();
  }

  void _handleSave(){
    final stepText = _stepController.text.trim();
    if (stepText.isEmpty) return;

    final hourText = _hourController.text.trim().isEmpty ? '' : _hourController.text.trim();

    Navigator.pop(context, {
      'step' : stepText,
      'hour' : hourText,
      'complete' : false
    });
  }

  @override
  Widget build(BuildContext context){
    return Padding(
      padding: EdgeInsets.only(left: 16.0, right: 16.0, top: 16.0, bottom: MediaQuery.of(context).viewInsets.bottom + 16.0,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Add routine: ',
            style: const TextStyle(fontSize: 20.0, fontWeight: FontWeight.bold, color: DermafaithColorsApp.color5),
          ),
          const SizedBox(height: 20.0),
          TextField(
            controller: _stepController,
            decoration: InputDecoration(
              enabledBorder: UnderlineInputBorder(borderSide: BorderSide(color: DermafaithColorsApp.color5)),
              focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: DermafaithColorsApp.color5)),
              labelText: 'Routine / step',
              hintText: 'e.g Cleanser, Micellar Water',
              labelStyle: TextStyle(color: DermafaithColorsApp.color5, fontSize: 18.0),
              hintStyle: TextStyle(color: DermafaithColorsApp.color5, fontSize: 15.0)
            ),
            style: TextStyle(color: DermafaithColorsApp.color3),
            cursorColor: DermafaithColorsApp.color3,
          ),
          const SizedBox(height: 15.0),
          TextField(
            controller: _hourController,
            decoration: InputDecoration(
              enabledBorder: UnderlineInputBorder(borderSide: BorderSide(color: DermafaithColorsApp.color5)),
              focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: DermafaithColorsApp.color5)),
              labelText: 'Hour / hour',
              hintText: '08:00',
              labelStyle: TextStyle(color: DermafaithColorsApp.color5, fontSize: 18.0),
              hintStyle: TextStyle(color: DermafaithColorsApp.color5, fontSize: 15.0)
            ),
            style: TextStyle(color: DermafaithColorsApp.color5),
            cursorColor: DermafaithColorsApp.color5,
          ),
          const SizedBox(height: 20.0),
          SizedBox(
            width: 550.0,
            height: 50.0,
            child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: DermafaithColorsApp.color5),
                onPressed: _handleSave, 
                child: const Text('Confirm', style: TextStyle(color: DermafaithColorsApp.color4, fontSize: 18.0, fontWeight: FontWeight.bold)
              ),
            )
          )
        ],
      ),
    );
  }
}