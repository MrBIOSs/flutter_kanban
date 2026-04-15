part of 'kanban_notifier.dart';

sealed class KanbanState {
  const KanbanState();
  const factory KanbanState.initial() = Initial;
  const factory KanbanState.loading() = Loading;
  const factory KanbanState.success(List<Task> tasks) = Success;
  const factory KanbanState.error(String message) = Error;
}

final class Initial extends KanbanState { const Initial(); }
final class Loading extends KanbanState { const Loading(); }
final class Success extends KanbanState {
  const Success(this.tasks);
  final List<Task> tasks;
}
final class Error extends KanbanState {
  const Error(this.message);
  final String message;
}

extension KanbanStateEx on KanbanState {
  List<Task> get tasks => switch (this) {
    Success(:final tasks) => tasks,
    _ => const [],
  };
}