import 'package:flutter/material.dart';
import 'task_model.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Task> tasks = [];
  final TextEditingController _controller = TextEditingController();

  void _addTask(String title) {
    if (title.isEmpty) return;
    setState(() {
      tasks.add(
        Task(id: DateTime.now().toString(), title: title, time: DateTime.now()),
      );
    });
  }

  void _updateTask(String newTitle, int index) {
    if (newTitle.isEmpty) return;

    setState(() {
      tasks[index].title = newTitle;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Todo App"), backgroundColor: Colors.amber),
      body: ListView.builder(
        itemCount: tasks.length,
        itemBuilder: (context, index) {
          return ListTile(
            title: Text(tasks[index].title),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  onPressed: () {
                    _controller.text = tasks[index].title;
                    showDialog(
                      context: context,
                      builder: (context) {
                        return AlertDialog(
                          title: Text("Edit Task"),
                          content: TextField(controller: _controller),
                          actions: [
                            ElevatedButton(
                              onPressed: () {
                                _updateTask(_controller.text, index);
                                Navigator.pop(context);
                                _controller.clear();
                              },
                              child: Text("update"),
                            ),
                          ],
                        );
                      },
                    );
                  },
                  icon: Icon(Icons.edit),
                ),
                IconButton(
                  onPressed: () {
                    setState(() {
                      tasks.removeAt(index);
                    });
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
          showDialog(
            context: context,
            builder: (context) {
              return AlertDialog(
                title: Text("Add Task"),
                content: TextField(controller: _controller),
                actions: [
                  ElevatedButton(
                    onPressed: () {
                      _addTask(_controller.text);
                      Navigator.pop(context); // dialog close
                      _controller.clear();
                    },
                    child: Text("Add Task"),
                  ),
                ],
              );
            },
          );
        },
        child: Icon(Icons.add),
        backgroundColor: Colors.amber,
      ),
    );
  }
}
