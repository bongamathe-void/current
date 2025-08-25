import 'package:current/data/notifiers.dart';
import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_calendar/calendar.dart';

class NormalCalendar extends StatefulWidget {
  const NormalCalendar({super.key});

  @override
  State<NormalCalendar> createState() => _NormalCalendarState();
}

class _NormalCalendarState extends State<NormalCalendar> {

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
        Expanded(child: SfCalendar(key: ValueKey(menuItem), view: menuItem == 'e1' ? CalendarView.day : menuItem == 'e2' ? CalendarView.week : CalendarView.month,))
      ],
    );
  }
}