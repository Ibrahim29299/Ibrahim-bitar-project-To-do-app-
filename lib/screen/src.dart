import 'dart:async';
import 'package:flutter/material.dart';
import 'package:todoapp/task/task.dart';

class TodoPage extends StatefulWidget {
  const TodoPage({super.key});

  @override
  State<TodoPage> createState() => TodoPageState();
}

class TodoPageState extends State<TodoPage> {
  List<MyTask> myTasksList = [];
  TextEditingController controller = TextEditingController();
  Timer? timer;

  @override
  void initState() {
    super.initState();

    timer = Timer.periodic(const Duration(seconds: 1), (t) {
      setState(() {
        for (var task in myTasksList) {
          if (!task.isDone && !task.isPaused) {
            task.seconds += 1;
          }
        }
      });
    });
  }

  @override
  void dispose() {
    timer?.cancel();
    controller.dispose();
    super.dispose();
  }

  void addNewTask() {
    String text = controller.text;

    if (text.trim().isEmpty) return;

    setState(() {
      myTasksList.add(MyTask(title: text));
    });

    controller.clear();
  }

  void deleteTask(int index) {
    setState(() {
      myTasksList.removeAt(index);
    });
  }

  void toggleTask(int index) {
    setState(() {
      myTasksList[index].isDone = !myTasksList[index].isDone;
    });

    if (myTasksList[index].isDone) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Task Completed!"),
          backgroundColor: Colors.green,
        ),
      );
    }
  }

  void togglePause(int index) {
    if (myTasksList[index].isDone) return;

    setState(() {
      myTasksList[index].isPaused = !myTasksList[index].isPaused;
    });
  }

  double getProgress() {
    if (myTasksList.isEmpty) return 0;
    int done = myTasksList.where((t) => t.isDone).length;
    return done / myTasksList.length;
  }

  String formatTime(int seconds) {
    int min = seconds ~/ 60;
    int sec = seconds % 60;
    return "$min:${sec.toString().padLeft(2, '0')}";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("My Daily Tasks "), centerTitle: true),
      body: Column(
        children: [
          // 🔹 Progress
          Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              children: [
                const Text("Progress"),
                const SizedBox(height: 5),
                LinearProgressIndicator(value: getProgress(), minHeight: 10),
                const SizedBox(height: 5),
                Text("Total Tasks: ${myTasksList.length}"),
              ],
            ),
          ),

          // 🔹 Input
          Padding(
            padding: const EdgeInsets.all(10),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: controller,
                    decoration: const InputDecoration(
                      hintText: "Enter task...",
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                ElevatedButton(onPressed: addNewTask, child: const Text("Add")),
              ],
            ),
          ),

          Expanded(
            child: ListView.builder(
              itemCount: myTasksList.length,
              itemBuilder: (context, index) {
                final task = myTasksList[index];

                return Card(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 5,
                  ),
                  child: ListTile(
                    leading: Checkbox(
                      value: task.isDone,
                      onChanged: (_) => toggleTask(index),
                    ),
                    title: Text(
                      task.title,
                      style: TextStyle(
                        decoration: task.isDone
                            ? TextDecoration.lineThrough
                            : TextDecoration.none,
                      ),
                    ),
                    subtitle: Text(
                      task.isPaused
                          ? "Paused ⏸️"
                          : "Time: ${formatTime(task.seconds)}",
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: Icon(
                            task.isPaused ? Icons.play_arrow : Icons.pause,
                            color: Colors.orange,
                          ),
                          onPressed: task.isDone
                              ? null
                              : () => togglePause(index),
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () => deleteTask(index),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
