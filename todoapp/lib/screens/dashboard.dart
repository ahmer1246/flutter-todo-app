import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todoapp/models/task_model.dart';
import 'package:todoapp/providers/task_provider.dart';

class Dashboard extends StatefulWidget {
  const Dashboard({super.key});

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
  final TextEditingController _controller = TextEditingController();
  void _showTaskDialog(BuildContext context, {int? index, String? oldTitle}) {
    final provider = Provider.of<TaskProvider>(context, listen: false);

    if (oldTitle != null) _controller.text = oldTitle;

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text((index == null) ? "Add Task" : "Edit Task"),
          content: TextField(controller: _controller),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text("Cancel"),
            ),
            ElevatedButton(
              onPressed: () {
                if (oldTitle == null) {
                  provider.addTask(
                    Task(
                      id: DateTime.now().toString(),
                      title: _controller.text,
                      time: DateTime.now(),
                    ),
                  );
                } else {
                  provider.updateTask(_controller.text, index!);
                }
                Navigator.pop(context);
                _controller.clear();
              },
              child: Text("Add"),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final TextEditingController _controller = TextEditingController();
    final provider = Provider.of<TaskProvider>(context);
    return Scaffold(
      appBar: AppBar(
        title: Text("Smart Task Manager"),
        backgroundColor: Colors.amber,
      ),
      body: provider.tasks.isEmpty
          ? Center(child: Text("No task "))
          : ListView.builder(
              itemCount: provider.tasks.length,
              itemBuilder: (context, index) {
                final task = provider.tasks[index];
                return ListTile(
                  title: Text(task.title),
                  leading: Checkbox(
                    value: task.isCompleted,
                    onChanged: (_) => provider.toggleComplete(index),
                  ),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        onPressed: () {
                          _showTaskDialog(context , index: index , oldTitle: task.title);
                        },
                        icon: Icon(Icons.edit),
                      ),
                      IconButton(
                        onPressed: () {
                          provider.deleteTask(index);
                        },
                        icon: Icon(Icons.delete),
                      ),
                    ],
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          _showTaskDialog(context);
        },
        child: Icon(Icons.add),
      ),
    );
  }
}
