part of 'kanban_notifier.dart';

sealed class KanbanState {
  const KanbanState();
  const factory KanbanState.initial() = _Initial;
  const factory KanbanState.loading() = _Loading;
  const factory KanbanState.success(List<Task> tasks) = _Success;
  const factory KanbanState.error(String message) = _Error;
}

final class _Initial extends KanbanState { const _Initial(); }
final class _Loading extends KanbanState { const _Loading(); }
final class _Success extends KanbanState {
  const _Success(this.tasks);
  final List<Task> tasks;
}
final class _Error extends KanbanState {
  const _Error(this.message);
  final String message;
}

extension KanbanStateEx on KanbanState {
  List<Task> get tasks => switch (this) {
    _Success(:final tasks) => tasks,
    _ => const [],
  };
}