import 'package:web_kanban/features/kanban/logic/repositories/task_repository_interface.dart';

class UpdateTaskPositionCase {
  const UpdateTaskPositionCase(this._repository);
  final ITaskRepository _repository;

  Future<void> call({
    required DateTime periodStart,
    required DateTime periodEnd,
    required String taskId,
    required String newParentId,
    required int newOrder,
  }) async {
    await _repository.updateTaskPosition(
      periodStart: periodStart,
      periodEnd: periodEnd,
      taskId: taskId,
      newParentId: newParentId,
      newOrder: newOrder,
    );
  }
}