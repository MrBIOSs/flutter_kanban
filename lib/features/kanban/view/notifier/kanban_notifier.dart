import 'package:flutter/foundation.dart';
import 'package:web_kanban/features/kanban/logic/entities/task.dart';
import 'package:web_kanban/features/kanban/logic/usecases/usecases.dart';
import 'package:web_kanban/core/network/api_error.dart';
import 'package:web_kanban/core/utils/validators.dart';

part 'kanban_state.dart';

class KanbanNotifier extends ChangeNotifier {
  KanbanNotifier({
    required FetchTasksCase fetchTasksCase,
    required UpdateTaskPositionCase updateTaskPositionCase,
  })  : _fetchTasks = fetchTasksCase,
        _updateTaskPosition = updateTaskPositionCase {
    loadTasks();
  }

  final FetchTasksCase _fetchTasks;
  final UpdateTaskPositionCase _updateTaskPosition;

  final DateTime _periodStart = DateTime(2026, 4);
  final DateTime _periodEnd = DateTime(2026, 4, 30);

  KanbanState _state = const KanbanState.initial();
  List<Task> _tasks = [];

  KanbanState get state => _state;
  List<Task> get tasks => _tasks;

  Map<String, List<Task>> get columns {
    final map = <String, List<Task>>{};
    for (final task in _tasks) {
      map.putIfAbsent(task.parentId, () => []).add(task);
    }
    for (final list in map.values) {
      list.sort((a, b) => a.order.compareTo(b.order));
    }
    return map;
  }

  Future<void> loadTasks() async {
    if (_state is _Loading) return;

    _state = const KanbanState.loading();
    notifyListeners();

    try {
      _tasks = await _fetchTasks(
        periodStart: _periodStart,
        periodEnd: _periodEnd,
      );
      _state = KanbanState.success(_tasks);
    } on ApiError catch (e) {
      _state = KanbanState.error(e.message);
    } catch (e) {
      _state = const KanbanState.error('Неожиданная ошибка загрузки');
    }
    notifyListeners();
  }

  Future<bool> moveTask({
    required String taskId,
    required String newParentId,
    required int newOrder,
  }) async {
    final validationError = Validators.validateTaskMove(
      taskId: taskId,
      newParentId: newParentId,
      newOrder: newOrder,
    );
    if (validationError != null) {
      _state = KanbanState.error(validationError);
      notifyListeners();
      return false;
    }

    final previousState = _state;
    final previousTasks = List<Task>.from(_tasks);

    _tasks = _tasks.map((t) {
      return t.id == taskId
          ? t.copyWith(parentId: newParentId, order: newOrder)
          : t;
    }).toList();
    _state = KanbanState.success(_tasks);
    notifyListeners();

    try {
      await _updateTaskPosition(
        periodStart: _periodStart,
        periodEnd: _periodEnd,
        taskId: taskId,
        newParentId: newParentId,
        newOrder: newOrder,
      );
      return true;
    } catch (e) {
      _tasks = previousTasks;
      _state = previousState;
      notifyListeners();
      return false;
    }
  }
}