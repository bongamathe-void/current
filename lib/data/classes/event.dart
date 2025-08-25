import 'package:flutter/material.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';

enum EventType {
  practical,
  demo,
  report,
  test,
  miscellaneous
}

class Event {
  String name;
  String module;
  String? description;
  EventType type;
  DateTime? dueDate;
  IconData icon;

  Event({required this.name, 
        required this.module, 
        this.description, 
        required this.type, 
        this.dueDate
        }) : icon = _getIconForType(type);

  static IconData _getIconForType(EventType type){
    switch(type){
      case EventType.practical :
        return MdiIcons.flask;
      case EventType.demo : 
        return MdiIcons.accountVoice;
      case EventType.report : 
        return Icons.description;
      case EventType.test : 
        return Icons.assignment;
      default:
        return Icons.event;
    }
  }
}

class EventManager with ChangeNotifier{
  final List<Event> _events = [];

  List<Event> get events => _events;

  void addEvent(Event newEvent){
    _events.add(newEvent);
    notifyListeners();
  }
}