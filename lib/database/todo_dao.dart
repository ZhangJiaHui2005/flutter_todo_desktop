import 'package:drift/drift.dart';
import 'app_database.dart';

part 'todo_dao.g.dart';

@DriftAccessor(tables: [Todos])
class TodoDao extends DatabaseAccessor<AppDatabase> with _$TodoDaoMixin {
  final AppDatabase db;
  TodoDao(this.db) : super(db);

  Future<List<Todo>> getAllTodos() =>
      (select(todos)..orderBy([(t) => OrderingTerm.desc(t.time)])).get();

  Future<int> insertTodo(String title, DateTime dateTime) {
    return into(todos).insert(
      TodosCompanion.insert(title: title, status: 'pending', time: dateTime),
    );
  }

  Future<int> deleteTodo(int id) =>
      (delete(todos)..where((t) => t.id.equals(id))).go();

  Future<bool> updateTodo(Todo todo) => update(todos).replace(todo);
}
