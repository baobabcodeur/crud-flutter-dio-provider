import 'package:flutter/material.dart';
import 'package:mobile_app/models/task.dart';
import 'package:mobile_app/providers/task.dart';
import 'package:provider/provider.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  void initState() {
    super.initState();
    final taskProvider = Provider.of<TaskProvider>(context, listen: false);
    taskProvider.fetchTasks();
  }

  @override
  Widget build(BuildContext context) {
    final taskProvider = Provider.of<TaskProvider>(context);
    TextEditingController _controller = TextEditingController();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,

        title: Text(widget.title),
      ),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.all(20),
            child: TextField(
              controller: _controller,
              decoration: InputDecoration(
                hintText: "ajouter nouveau text",
                border: OutlineInputBorder(),
                suffixIcon: IconButton(
                  onPressed: () {
                    TaskModel task = TaskModel(
                      task: _controller.text,
                      done: false,
                      created_at: "",
                    );
                    taskProvider.addTask(task);
                  },
                  icon: Icon(Icons.add),
                ),
              ),
            ),
          ),
          const Divider(),
          Expanded(
            child: Consumer<TaskProvider>(
              builder: (context, provider, child) {
                if (provider.tasks.isEmpty) {
                  return Center(child: CircularProgressIndicator());
                } else {
                  return ListView.builder(
                    itemCount: provider.tasks.length,
                    itemBuilder: (context, index) {
                      final task = provider.tasks[index];
                      return ListTile(
                        onLongPress: () {
                          provider.deleteTask(task);
                        },
                        title: Text(task.task),
                        trailing: Checkbox(
                          value: task.done,
                          onChanged: (value) {
                            task.done = !task.done;
                            provider.updateTask(task);
                          },
                        ),
                      );
                    },
                  );
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}
