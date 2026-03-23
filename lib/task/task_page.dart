import 'package:flutter/material.dart';
import 'package:task_app/task/index.dart';

class TaskPage extends StatefulWidget {
  static const String routeName = '/task';

  const TaskPage({super.key});

  @override
  TaskPageState createState() => TaskPageState();
}

class TaskPageState extends State<TaskPage> {
  final _taskBloc = TaskBloc();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Task')),
      body: TaskScreen(taskBloc: _taskBloc),
    );
  }
}
