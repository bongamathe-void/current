import 'package:current/data/classes/task.dart';
import 'package:current/data/constants.dart';
import 'package:current/data/notifiers.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';

List<Task> tasks = [
    Task(description: 'Draft resume'),
    Task(description: 'Schedule meeting with team'),
    Task(description: 'Purchase Pico 2 W'),
  ];

class TodoList extends StatefulWidget {
  const TodoList({super.key});

  @override
  State<TodoList> createState() => _TodoListState();
}

class _TodoListState extends State<TodoList> {

  void openAddWidget(){
    showModalBottomSheet(context: context, 
    isScrollControlled: false, builder: (context) => AddItemSheet(),);
  }

  bool globalEditMode = false;

  @override
  Widget build(BuildContext context) {

    final List<Task> taskList = context.watch<TaskManager>().tasks;

    return Container(
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(20.0), color: Color.fromRGBO(225, 191, 255, 1.0),),
      constraints: BoxConstraints(minHeight: 200),
      child: Padding(
        padding: const EdgeInsets.all(18.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 18.0),
                  child: Text('Tasks', style: KStyles.tasksHeading,),
                ),
                Row(
                  children: [
                    IconButton(onPressed: () {
                      openAddWidget();
                    }, icon: Icon(Icons.add, color: Colors.black87,),),
                    IconButton(onPressed: () {
                      setState(() {
                        globalEditMode = !globalEditMode;
                      });
                    }, icon: Icon(Icons.edit, color: Colors.black87,)),
                  ],
                )
              ],
            ),
            Divider(color: Colors.black54, thickness: 2.0, indent: 10, endIndent: 10,),
            // List Items will go here
            // ...List.generate(tasks.length, (index) => TodoItem(task: tasks[index], globalEditMode: globalEditMode,),),
            ...List.generate(taskList.length, (index) => TodoItem(task: taskList[index], globalEditMode: globalEditMode,),)
          ],
        ),
      ),
    );
  }
}

class TodoItem extends StatefulWidget {
  const TodoItem({super.key, required this.task, required this.globalEditMode});
  
  final Task task;
  final bool globalEditMode;
  @override
  State<TodoItem> createState() => _TodoItemState();
}

class _TodoItemState extends State<TodoItem> {

  void openAddWidget(){
    showModalBottomSheet(context: context, 
    isScrollControlled: false, builder: (context) => AddItemSheet(editedTask: widget.task,),);
  }

  bool editMode = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onLongPress: () {
        setState(() {
          editMode = !editMode;
        });
      }, 
      child: Padding(
        padding: const EdgeInsets.only(top: 14.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 12.0,
              height: 2.0,
              margin: EdgeInsets.only(top: 12, left: 12),
              color: Colors.black87,
            ),
            SizedBox(width: 8,),
            Expanded(
              child: Text(widget.task.description, style: TextStyle(fontSize: 16, color: editMode || widget.globalEditMode ? Colors.black26 : Colors.black87, fontWeight: FontWeight.w500),),
            ),
            editMode || widget.globalEditMode ? IconButton(onPressed: () {
              setState(() {
                openAddWidget();
                editMode = false;
              });
            }, icon: Icon(Icons.edit, color: Colors.black45, size: 20.0,)) : SizedBox.shrink(),

            editMode || widget.globalEditMode ? IconButton(onPressed: () {
              context.read<TaskManager>().removeTask(widget.task);
            }, icon: Icon(Icons.delete, color: Colors.black45, size: 20.0,)) : SizedBox.shrink(),

          ],),
      ),
    );
  }
}

class AddItemSheet extends StatefulWidget {
  const AddItemSheet({super.key, this.editedTask});

  final Task? editedTask;
  @override
  State<AddItemSheet> createState() => _AddItemSheetState();
}

class _AddItemSheetState extends State<AddItemSheet> {

  late TextEditingController controller;

  @override
  void initState() {
    super.initState();
    controller = TextEditingController(
      text: widget.editedTask?.description ?? '',
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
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
              controller: controller,
              decoration: InputDecoration(border: OutlineInputBorder(), hintText: widget.editedTask == null ? 'New Task' : 'Task'),
              onChanged: (value) => setState(() {
                
              }),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                widget.editedTask == null ?  ElevatedButton.icon(onPressed: () {
                  if (controller.text.isNotEmpty){
                    // tasks.add(Task(description: controller.text));
                    context.read<TaskManager>().addTask(Task(description: controller.text));
                    Navigator.pop(context);
                  }  
                }, label: Text('Add'), icon: Icon(Icons.stars),)
                : ElevatedButton.icon(onPressed: () {
                  if (controller.text.isNotEmpty){
                    // context edit
                  context.read<TaskManager>().editDescription(widget.editedTask!, controller.text);
                  Navigator.pop(context);
                  }
                }, label: Text('Change'), icon: Icon(Icons.stars),)
              ],
            ),
            Lottie.asset('assets/lotties/itemAddVisual.json')
          ],
        ),
      ),
    );
  }
}