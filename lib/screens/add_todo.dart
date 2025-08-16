import 'package:flutter/material.dart';
import 'package:forui/forui.dart';
import 'package:todo_desktop/service/notification_service.dart';
import '../database/app_database.dart';
// thêm dòng này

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

    // 1. Lưu vào database
    final todoId = await widget.db.todoDao.insertTodo(
      titleController.text,
      finalDateTime,
    );

    // 2. Đặt thông báo
    await NotificationService.scheduleNotification(
      id: todoId, // dùng id trong DB để tránh trùng
      title: "Todo Reminder",
      body: titleController.text,
      scheduledDate: finalDateTime,
    );

    // 3. Quay lại danh sách
    Navigator.pop(context);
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
