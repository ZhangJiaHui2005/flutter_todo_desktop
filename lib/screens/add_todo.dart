import 'package:flutter/material.dart';
import 'package:forui/forui.dart';
import '../database/app_database.dart';

class AddTodoPage extends StatefulWidget {
  final AppDatabase db;
  const AddTodoPage({super.key, required this.db});

  @override
  State<AddTodoPage> createState() => _AddTodoPageState();
}

class _AddTodoPageState extends State<AddTodoPage> {
  final TextEditingController titleController = TextEditingController();

  Future<void> _saveTodo() async {
    if (titleController.text.isEmpty) return;

    // Select date
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2100),
    );
    if (pickedDate == null) return;

    // Select time
    final TimeOfDay? pickedTime = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    if (pickedTime == null) return;

    // Combine date and time
    final DateTime finalDateTime = DateTime(
      pickedDate.year,
      pickedDate.month,
      pickedDate.day,
      pickedTime.hour,
      pickedTime.minute,
    );

    await widget.db.todoDao.insertTodo(titleController.text, finalDateTime);
    Navigator.pop(context); // Go back to the list page
  }

  @override
  Widget build(BuildContext context) {
    return FScaffold(
      header: FHeader(title: Text('Add Todo')),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            FTextField(controller: titleController, label: Text('Task title')),
            const SizedBox(height: 16),
            FButton(onPress: _saveTodo, child: Text("Add Todos")),
          ],
        ),
      ),
    );
  }
}
