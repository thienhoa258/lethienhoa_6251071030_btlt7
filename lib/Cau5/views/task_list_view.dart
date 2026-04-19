import 'package:flutter/material.dart';
import '../controllers/task_controller.dart';

class TaskListView extends StatefulWidget {
  @override
  _TaskListViewState createState() => _TaskListViewState();
}

class _TaskListViewState extends State<TaskListView> {
  List<int> tasks = List.generate(10, (index) => index + 1);
  final TaskController _controller = TaskController();

  void _deleteTask(int id, int index) async {
    bool success = await _controller.deleteTask(id);
    if (success) {
      setState(() {
        tasks.removeAt(index);
      });
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Task deleted successfully')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Delete Task')),
      body: ListView.builder(
        itemCount: tasks.length,
        itemBuilder: (context, index) {
          return Dismissible(
            key: Key(tasks[index].toString()),
            onDismissed: (direction) => _deleteTask(tasks[index], index),
            background: Container(color: Colors.red),
            child: ListTile(title: Text('Task ${tasks[index]}')),
          );
        },
      ),
    );
  }
}