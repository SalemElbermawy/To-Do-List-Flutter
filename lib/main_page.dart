import 'package:flutter/material.dart';
import 'package:to_do_list_w/buttom_show.dart';
import 'package:to_do_list_w/task_model.dart';
import 'package:to_do_list_w/todolist.dart';

class ToDo extends StatefulWidget {
  const ToDo({super.key});

  @override
  State<ToDo> createState() => _ToDoState();
}

class _ToDoState extends State<ToDo> {
  List<AddTask> tasks = [

  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(    
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showModalBottomSheet(
            isScrollControlled: true,
            context: context,
            builder: (context) => SingleChildScrollView(
              child: Container(
                padding: EdgeInsets.only(
                  bottom: MediaQuery.of(context).viewInsets.bottom,
                ),
                child: ButtomShowO(
                  addTaskCallback: (newTaskTitle) {
                    setState(() {
                      tasks.add(AddTask(name: newTaskTitle,));
                      Navigator.pop(context);
                    });
                  },
                ),
              ),
            ),
          );
        },
        child: Icon(Icons.add),
        backgroundColor: Colors.indigo[300],
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      backgroundColor: Colors.blue[900],

      body: Container(
        padding: EdgeInsets.only(left: 20, top: 75, right: 20, bottom: 50),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            Row(
              children: [
                Icon(Icons.playlist_add_check, size: 50, color: Colors.white),
                SizedBox(width: 5),
                Text(
                  "To Day Do",
                  style: TextStyle(
                    fontSize: 40,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ],
            ),

            SizedBox(height: 10),

            Padding(
              padding: const EdgeInsets.only(left: 15),
              child: Text(
                "${tasks.length} Tasks",
                style: TextStyle(
                  fontSize: 27,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
            SizedBox(height: 12),

            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: const Color.fromARGB(255, 145, 190, 114),
                  borderRadius: BorderRadius.all(Radius.circular(20)),
                ),
                child: ToDoList(tasks: tasks),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
