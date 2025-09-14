import 'package:flutter/material.dart';
import 'package:to_do_list_w/listtile.dart';
import 'package:to_do_list_w/task_model.dart';

class ToDoList extends StatefulWidget {
  final List<AddTask> tasks;
  const ToDoList({super.key,required this.tasks});
                                                                                                                                                                                                                                              
  @override
  State<ToDoList> createState() => _ToDoListState();
}

class _ToDoListState extends State<ToDoList> {
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: widget.tasks.length,
      itemBuilder: (context, index) {
        return Task(
          isChange: widget.tasks[index].isDone,
          taskTitle: widget.tasks[index].name,
          checkBoxChange: (state_) {
            setState(() {
              widget.tasks[index].doneChange();
            });
          },
        );
      },
    );
    // return ListView(
    //   children: [
    //     Task(taskTitle: tasks[0].name, isChange: tasks[0].isDone),
    //     Task(taskTitle: tasks[1].name, isChange: tasks[1].isDone),
    //     Task(taskTitle: tasks[2].name, isChange: tasks[2].isDone),
    //     Task(taskTitle: tasks[3].name, isChange: tasks[3].isDone),
    //   ],
    // );
  }
}
