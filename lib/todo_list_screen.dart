import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todo_list_app/tasks_provider.dart';

class MyTodoTaskScreen extends StatefulWidget {
  const MyTodoTaskScreen({super.key});

  @override
  State<MyTodoTaskScreen> createState() => _MyTodoTaskScreenState();
}

class _MyTodoTaskScreenState extends State<MyTodoTaskScreen> {

  TextEditingController textEditingController = TextEditingController();




  void showAlertDialog(int index) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: Colors.red,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          title: const Text(
            "Confirm Delete",
            style: TextStyle(color: Colors.white),
          ),
          content: const Text(
            "Are you sure to delete the selected task?",
            style: TextStyle(color: Colors.white),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(); // Close dialog
              },
              child: const Text("No", style: TextStyle(color: Colors.white)),
            ),
            TextButton(
              onPressed: () {
                Provider.of<TaskProvider>(context, listen: false).deleteTask(index, context);
                textEditingController.clear();
                Navigator.of(context).pop();
              },
              child: const Text(
                "Yes",
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: const Text(
          "My Todo List",
          style: TextStyle(color: Colors.white, fontSize: 20.0),
        ),
      ),

      body: Column(
        children: [
          const SizedBox(height: 40),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            child: TextField(
              controller: textEditingController,
              keyboardType: TextInputType.emailAddress,
              decoration: InputDecoration(
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: Colors.grey, width: 0.8),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: Colors.blue, width: 0.8),
                ),
                labelText: " Enter Task Here ",
                labelStyle: TextStyle(
                  color: Theme.of(context).colorScheme.secondary,
                ),
              ),
            ),
          ),

          const SizedBox(height: 15),

          ElevatedButton(
            onPressed: () {
              Provider.of<TaskProvider>(context, listen: false).addTask(textEditingController.text, context);
              textEditingController.clear();
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blue, // Button background color
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10), // Corner radius
              ),
            ),
            child: const Text(
              "Add Task",
              style: TextStyle(color: Colors.white, fontSize: 18.0),
            ),
          ),

          const SizedBox(height: 20),

          Expanded(
            child: Consumer<TaskProvider>(
              builder: (context,provider,child) {

                if(provider.tasks.isEmpty)
                  {
                    return Center(
                      child: Text("No Tasks Found",
                      style: TextStyle(
                        color: Colors.grey.shade500,
                        fontSize: 16,
                        fontWeight: FontWeight.bold
                      ),
                      ),
                    );
                  }



                 return ListView.builder(
                itemCount: provider.tasks.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 15,
                      vertical: 5,
                    ),
                    child: Card(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: ListTile(
                        title: Text(provider.tasks[index]),
                        trailing: IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () {
                            FocusManager.instance.primaryFocus?.unfocus();
                            showAlertDialog(index);
                          },
                        ),
                      ),
                    ),
                  );
                },
              );
              },
            ),
          ),
        ],
      ),
    );
  }
}
