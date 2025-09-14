import 'package:flutter/material.dart';

class ButtomShowO extends StatelessWidget {
  final Function addTaskCallback;
  const ButtomShowO({required this.addTaskCallback});

  @override
  Widget build(BuildContext context) {
    String? newTaskTitle;
    return Container(
      padding: EdgeInsets.all(30),
      child: Column(
        children: [
          Text(
            "Add Task",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 10),
          TextField(
            autofocus: true,
            textAlign: TextAlign.center,
            onChanged: (newText) {
              newTaskTitle = newText;
            },
            decoration: InputDecoration(
              hintText: "Enter your task",
              filled: true, // لازم تكون true
              fillColor: Colors.grey[200],
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(27),
              ),
            ),
          ),
          SizedBox(height: 10),
          TextButton(
            onPressed: () {
              addTaskCallback(newTaskTitle); 
            },

            style: TextButton.styleFrom(backgroundColor: Colors.purple),
            child: Text("Add", style: TextStyle(color: Colors.black)),
          ),
        ],
      ),
    );
  }
}
