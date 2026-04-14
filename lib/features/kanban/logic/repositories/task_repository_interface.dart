import 'package:web_kanban/features/kanban/logic/entities/task.dart';

abstract class ITaskRepository {
  Future<List<Task>> fetchTasks({
    required DateTime periodStart,
    required DateTime periodEnd,
  });

  Future<void> updateTaskPosition({
    required DateTime periodStart,
    required DateTime periodEnd,
    required String taskId,
    required String newParentId,
    required int newOrder,
  });
}