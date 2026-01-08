import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todo_list_app/tasks_provider.dart';
import 'package:todo_list_app/todo_list_screen.dart';

void main() {
  runApp(
      ChangeNotifierProvider(
          create: (_)=> TaskProvider(),
      child: const MyApp(),
      ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blueAccent),
      ),
      home: const MyTodoTaskScreen(),
    );
  }
}
