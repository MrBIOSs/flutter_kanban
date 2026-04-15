import 'package:web_kanban/features/kanban/logic/entities/task.dart';

abstract class ITaskRepository {
  Future<List<Task>> fetchTasks({
    required DateTime periodStart,
    required DateTime periodEnd,
  });

  Future<void> updateTaskPosition({
    required DateTime periodStart,
    required DateTime periodEnd,
    required int taskId,
    required int newParentId,
    required int newOrder,
  });
}