import 'package:flutter/material.dart';

class TaskProvider extends ChangeNotifier{

  final List <String> tasks = [];


  void addTask(String task, BuildContext context) {

    FocusScope.of(context).unfocus();

    String newTask = task.trim().toLowerCase();

    if (newTask.isEmpty) {
      showSnackBar(context, "Please Enter Task", Colors.red);
      return;
    }

    for(String items in tasks)
      {
        if(items.toLowerCase() == newTask)
          {
            showSnackBar(context, "Task Already Exists", Colors.orangeAccent);
            return;
          }
      }

      tasks.add(newTask);
      showSnackBar(context, "Task Added Successfully", Colors.green);
      notifyListeners();
  }

  void deleteTask(int index, BuildContext context) {
    tasks.removeAt(index);
    showSnackBar(context, "Task Deleted Successfully", Colors.green);
    notifyListeners();
  }

  void showSnackBar(BuildContext context, String message, Color backgroundColor ) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message, style: TextStyle(color: Colors.white)),
        backgroundColor: backgroundColor,
        duration: Duration(seconds: 2),
      ),
    );
    notifyListeners();
  }
}