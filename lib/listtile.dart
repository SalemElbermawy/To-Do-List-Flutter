import 'package:flutter/material.dart';

class Task extends StatelessWidget {
  final bool isChange;
  final String taskTitle;
  final void Function(bool?) checkBoxChange;
  Task({required this.isChange,required this.taskTitle,required this.checkBoxChange});
  
  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(
        taskTitle,
        style: TextStyle(
          decoration: isChange ? TextDecoration.lineThrough : null,
        ),
      ),
      trailing: Checkbox(
        activeColor: Colors.purple,
        value: isChange,
        onChanged: checkBoxChange,
      ),
    );
  }
}





