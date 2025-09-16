import 'package:current/data/classes/event.dart';
import 'package:current/data/notifiers.dart';
import 'package:current/widgets/title_card.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

class EventList extends StatefulWidget {
  const EventList({super.key});

  @override
  State<EventList> createState() => _EventListState();
}

class _EventListState extends State<EventList> {

  List<Event> displayEvents = [
    Event(name: 'Practical 2', module: 'EHN', type: EventType.practical, description: 'AES,DES and RC4', dueDate: DateTime.now()),
    Event(name: 'Class Test 2', module: 'EMK', type: EventType.test, description: 'PWM,timers and communication', dueDate: DateTime.now()),
    Event(name: 'Prac 3 Demo', module: 'EMK', type: EventType.demo, description: 'Communication system', dueDate: DateTime.now()),
    Event(name: 'Prac 1 Report', module: 'ENE', type: EventType.report, description: 'Color sensor write up', dueDate: DateTime.now()),
    Event(name: 'Prac Session', module: 'EDC', type: EventType.miscellaneous, description: 'Compression', dueDate: DateTime.now()),
  ];
  @override
  Widget build(BuildContext context) {
    final List<Event> eventList = context.watch<EventManager>().events;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TitleCard(title: 'Coming up'),
        ...List.generate(displayEvents.length, (index) => EventCard(event: displayEvents.elementAt(index)),),
        ...List.generate(eventList.length, (index) => EventCard(event: eventList[index])),
        Divider(),
      ],
    );
  }
}

class EventCard extends StatelessWidget {
  const EventCard({super.key, required this.event});

  final Event event;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onHorizontalDragEnd: (details) {
        print('Will use this to delete events');
      },
      child: ValueListenableBuilder(valueListenable: displayModeNotifier, builder: (context, displayMode, child) {
        return Card(
        color: displayMode ? Color(0xFFF9F1FC) : Color.fromRGBO(208, 188, 255, 0.7),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
        child: ListTile(
          leading: CircleAvatar(
            backgroundColor: Colors.deepPurple[100],
            child: Text(
              event.module,
              style: TextStyle(
                color: Colors.deepPurple[800],
                fontWeight: FontWeight.bold
              ),),
          ),
          trailing: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(event.icon, size: 18,),
              const SizedBox(height: 18,),
              if (event.dueDate != null)
                Text(DateFormat('EEE dd MMM').format(event.dueDate!), 
                      style: TextStyle(fontSize: 10, color: Colors.black87),)
            ],
          ),
          title: Text(
            event.name,
            style: const TextStyle(fontWeight: FontWeight.w600, color: Colors.black87),
          ),
          subtitle: Text(event.description ?? '', style: const TextStyle(fontSize: 14, color: Colors.black87),)
        ),
      );
      },),
    );
  }
}
