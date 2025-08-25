import 'package:flutter/material.dart';
import 'package:hive/hive.dart';

part 'task.g.dart';

@HiveType(typeId: 0)
class Task extends HiveObject{
  @HiveField(0)
  String description;

  @HiveField(1)
  bool completed;

  Task({required this.description, this.completed = false});

  void setComplete(){
    completed = true;
  }
}

class TaskManager with ChangeNotifier{

  final Box<Task> _taskBox = Hive.box<Task>('tasks');

  List<Task> get tasks => _taskBox.values.toList();

  void addTask(Task newTask){
    _taskBox.add(newTask);
    notifyListeners();
  }

  void removeTask(Task rmTask) async{
    await rmTask.delete();
    notifyListeners();
  }

  void editDescription(Task edTask, String newDescription) async {
  edTask.description = newDescription;
  await edTask.save(); // 👈 saves the change to Hive
  notifyListeners();
  }
}