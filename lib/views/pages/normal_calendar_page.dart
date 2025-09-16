import 'package:current/data/classes/event.dart';
import 'package:current/data/notifiers.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';
import 'package:syncfusion_flutter_calendar/calendar.dart';

class NormalCalendar extends StatefulWidget {
  const NormalCalendar({super.key});

  @override
  State<NormalCalendar> createState() => _NormalCalendarState();
}

class _NormalCalendarState extends State<NormalCalendar> {

  void openAddWidget(DateTime? date){
    showModalBottomSheet(context: context, 
    isScrollControlled: false, builder: (context) => AddItemSheet(pickedDate: date,),);
  }

  String? menuItem = 'e1';
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 25.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              ValueListenableBuilder(valueListenable: displayModeNotifier, builder: (context, displayMode, child) {
                return Container(
                padding: EdgeInsets.only(left: 12.0, right: 12.0),
                decoration: BoxDecoration(
                  color: Color.fromRGBO(103, 80, 164, 1.0),
                  borderRadius: BorderRadius.circular(16)
                ),
                child: DropdownButton(value: menuItem,
                style: const TextStyle(color: Color.fromARGB(255, 255, 255, 255), fontSize: 16.0),
                icon: Icon(Icons.arrow_drop_down, color: const Color.fromARGB(255, 255, 255, 255),),
                items: [DropdownMenuItem(value: 'e1', child: Text('Day', style: TextStyle(color: displayMode ? Colors.black87 : Colors.white70),),), 
                        DropdownMenuItem(value: 'e2', child: Text('Week', style: TextStyle(color: displayMode ? Colors.black87 : Colors.white70),),),
                        DropdownMenuItem(value: 'e3', child: Text('Month', style: TextStyle(color: displayMode ? Colors.black87 : Colors.white70),),),], 
                onChanged: (String? value) => setState(() {
                  menuItem = value;
                }),),
              );
              },)
            ],
          ),
        ),
        Expanded(child: SfCalendar(key: ValueKey(menuItem), view: menuItem == 'e1' ? CalendarView.day : menuItem == 'e2' ? CalendarView.week : CalendarView.month,
                                  onLongPress: (CalendarLongPressDetails details) {
                                    openAddWidget(details.date);
                                  },))
      ],
    );
  }
}

class AddItemSheet extends StatefulWidget {
  const AddItemSheet({super.key,required this.pickedDate});

  final DateTime? pickedDate;
  @override
  State<AddItemSheet> createState() => _AddItemSheetState();
}

class _AddItemSheetState extends State<AddItemSheet> {

  late TextEditingController nameController;
  late TextEditingController moduleController;
  late TextEditingController descriptionController;

  String? menuItem = 'm1';

  @override
  void initState() {
    super.initState();
    nameController = TextEditingController(text: '');
    moduleController = TextEditingController(text: '');
    descriptionController = TextEditingController(text: '');
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Container(
        width: double.infinity,
        child: Padding(
          padding: const EdgeInsets.only(top: 8.0, bottom: 8.0, left: 32.0, right: 32.0),
          child: Column(
            
            children: [
              Container(
                width: 80,
                height: 4,
                margin: EdgeInsets.only(bottom: 12, top: 12),
                decoration: BoxDecoration(color: displayModeNotifier.value ? Colors.black54 : Colors.white60,
                                          borderRadius: BorderRadius.circular(2)),
              ),
              TextField(
                controller: nameController,
                decoration: InputDecoration(border: OutlineInputBorder(), hintText: 'Name'),
                onChanged: (value) => setState(() {
                  
                }),
              ),
              SizedBox(height: 8),
              TextField(
                controller: moduleController,
                decoration: InputDecoration(border: OutlineInputBorder(), hintText: 'Module'),
                onChanged: (value) => setState(() {
                  
                }),
              ),
              SizedBox(height: 8),
              TextField(
                controller: descriptionController,
                decoration: InputDecoration(border: OutlineInputBorder(), hintText: 'Description'),
                onChanged: (value) => setState(() {
                  
                }),
              ),
              SizedBox(height: 8),
              Container(
                padding: EdgeInsets.only(left: 12.0, right: 12.0),
                decoration: BoxDecoration(
                  color: Color.fromRGBO(103, 80, 164, 1.0),
                  borderRadius: BorderRadius.circular(16)
                ),
                child: DropdownButton(value: menuItem,
                  //style: const TextStyle(color: Color.fromARGB(255, 255, 255, 255), fontSize: 16.0),
                  icon: Icon(Icons.arrow_drop_down, color: const Color.fromARGB(255, 255, 255, 255),),
                  items: [DropdownMenuItem(value: 'm1', child: Text('practical')), 
                          DropdownMenuItem(value: 'm2', child: Text('demo')),
                          DropdownMenuItem(value: 'm3', child: Text('report')),
                          DropdownMenuItem(value: 'm4', child: Text('test')),
                          DropdownMenuItem(value: 'm5', child: Text('miscellaneous')),], 
                  onChanged: (String? value) => setState(() {
                    menuItem = value;
                  }),),
              ),

              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  ElevatedButton.icon(onPressed: () {
                    if (nameController.text.isNotEmpty){
                      EventType eventType;
                      if (menuItem == 'm1') {
                        eventType = EventType.practical;
                      }else if (menuItem == 'm2'){
                        eventType = EventType.demo;
                      }else if (menuItem == 'm3'){
                        eventType = EventType.report;
                      }else if (menuItem == 'm4'){
                        eventType = EventType.test;
                      }else{
                        eventType = EventType.miscellaneous;
                      }

                      context.read<EventManager>().addEvent(Event(name: nameController.text, module: moduleController.text, type: eventType, description: descriptionController.text,
                                                            dueDate: widget.pickedDate));
                      Navigator.pop(context);
                    }  
                  }, label: Text('Add'), icon: Icon(Icons.stars),)
                ],
              ),
              Lottie.asset('assets/lotties/itemAddVisual.json')
            ],
          ),
        ),
      ),
    );
  }
}