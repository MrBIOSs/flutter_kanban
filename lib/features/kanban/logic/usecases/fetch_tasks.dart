import 'package:web_kanban/features/kanban/logic/entities/task.dart';
import 'package:web_kanban/features/kanban/logic/repositories/task_repository_interface.dart';

class FetchTasksCase {
  const FetchTasksCase(this._repository);
  final ITaskRepository _repository;

  Future<List<Task>> call({
    required DateTime periodStart,
    required DateTime periodEnd,
  }) async {
    return await _repository.fetchTasks(
      periodStart: periodStart,
      periodEnd: periodEnd,
    );
  }
}