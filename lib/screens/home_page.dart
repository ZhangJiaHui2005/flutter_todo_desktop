import 'package:flutter/material.dart';
import 'package:forui/forui.dart';
import 'package:todo_desktop/database/app_database.dart';
import 'package:todo_desktop/screens/add_todo.dart';

class HomePage extends StatefulWidget {
  final AppDatabase db;
  const HomePage({super.key, required this.db});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<Todo> todos = [];

  @override
  void initState() {
    super.initState();
    _loadTodos();
  }

  Future<void> _loadTodos() async {
    todos = await widget.db.todoDao.getAllTodos();
    setState(() {});
  }

  Future<void> _deleteTodo(int id) async {
    await widget.db.todoDao.deleteTodo(id);
    _loadTodos();
  }

  String _formatDate(DateTime date) {
    return "${date.day}/${date.month}/${date.year} ${date.hour}:${date.minute.toString().padLeft(2, '0')}";
  }

  @override
  Widget build(BuildContext context) {
    return FScaffold(
      header: FHeader(title: Text("Today Tasks")),
      footer: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => AddTodoPage(db: widget.db)),
          ).then((_) => _loadTodos()); // Reload todos after returning
        },
        child: Icon(Icons.add),
        tooltip: "Add Todo",
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 16.0, horizontal: 8.0),
        child: todos.isEmpty
            ? Center(
                child: FAlert(
                  title: Text("No tasks found"),
                  subtitle: Text("Fill up the todos with your tasks now"),
                ),
              )
            : ListView.builder(
                itemCount: todos.length,
                itemBuilder: (context, index) {
                  final todo = todos[index];
                  return Padding(
                    padding: const EdgeInsets.symmetric(
                      vertical: 8.0,
                    ), // Add spacing between cards
                    child: FCard(
                      child: Material(
                        color: Colors
                            .transparent, // Make the Material background transparent
                        child: ListTile(
                          title: Text(
                            todo.title,
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          subtitle: Text(
                            _formatDate(todo.time),
                            style: TextStyle(color: Colors.white),
                          ),
                          trailing: IconButton(
                            icon: Icon(Icons.delete, color: Colors.red),
                            onPressed: () => _deleteTodo(todo.id),
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
      ),
    );
  }
}
