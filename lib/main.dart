import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

// StatelessWidget
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Todo App',
      home: const TodoPage(),
    );
  }
}

// Modèle de tâche
class Task {
  String title;
  bool isDone;

  Task(this.title, {this.isDone = false});
}

// StatefulWidget
class TodoPage extends StatefulWidget {
  const TodoPage({super.key});

  @override
  State<TodoPage> createState() => _TodoPageState();
}

class _TodoPageState extends State<TodoPage> {
  final TextEditingController controller = TextEditingController();

  List<Task> tasks = [];

  void addTask() {
    if (controller.text.trim().isNotEmpty) {
      setState(() {
        tasks.add(Task(controller.text.trim()));
      });
      controller.clear();
    }
  }

  void deleteTask(int index) {
    setState(() {
      tasks.removeAt(index);
    });
  }

  void toggleTask(int index, bool? value) {
    setState(() {
      tasks[index].isDone = value ?? false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Todo App"),
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Champ de saisie
            TextField(
              controller: controller,
              decoration: const InputDecoration(
                labelText: "Nouvelle tâche",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 10),

            // Bouton Ajouter
            ElevatedButton(
              onPressed: addTask,
              child: const Text("Ajouter"),
            ),

            const SizedBox(height: 20),

            // Liste des tâches
            Expanded(
              child: ListView.builder(
                itemCount: tasks.length,
                itemBuilder: (context, index) {
                  return Card(
                    child: ListTile(
                      leading: Checkbox(
                        value: tasks[index].isDone,
                        onChanged: (value) {
                          toggleTask(index, value);
                        },
                      ),
                      title: Text(
                        tasks[index].title,
                        style: TextStyle(
                          decoration: tasks[index].isDone
                              ? TextDecoration.lineThrough
                              : TextDecoration.none,
                        ),
                      ),
                      trailing: IconButton(
                        icon: const Icon(Icons.delete,
                            color: Colors.red),
                        onPressed: () {
                          deleteTask(index);
                        },
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}