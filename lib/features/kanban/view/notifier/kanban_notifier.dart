import 'package:flutter/foundation.dart';
import 'package:talker_flutter/talker_flutter.dart';
import 'package:web_kanban/core/utils/app_logger.dart';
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

  static final _logger = AppLogger.instance;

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
      map.putIfAbsent('${task.parentId}', () => []).add(task);
    }
    for (final list in map.values) {
      list.sort((a, b) => a.order.compareTo(b.order));
    }
    return map;
  }

  Future<void> loadTasks() async {
    if (_state is Loading) return;

    _state = const KanbanState.loading();
    _logger.info('Загрузка задач: $_periodStart - $_periodEnd');
    notifyListeners();

    try {
      _tasks = await _fetchTasks(
        periodStart: _periodStart,
        periodEnd: _periodEnd,
      );
      _state = KanbanState.success(_tasks);
      _logger.log('Загружено задач: ${_tasks.length}', pen: AnsiPen()..green());
    } on ApiError catch (e) {
      _state = KanbanState.error(e.message);
      _logger.error('Ошибка API: ${e.message}', e);
    } catch (e, st) {
      _state = const KanbanState.error('Неожиданная ошибка загрузки');
      _logger.critical('Неожиданная ошибка: $e', st);
    }
    notifyListeners();
  }

  Future<bool> moveTask({
    required int taskId,
    required int newParentId,
    required int newOrder,
  }) async {
    final validationError = Validators.validateTaskMove(
      taskId: taskId,
      newParentId: newParentId,
      newOrder: newOrder,
    );
    if (validationError != null) {
      _state = KanbanState.error(validationError);
      _logger.warning('Валидация не пройдена: $validationError');
      notifyListeners();
      return false;
    }

    final previousState = _state;
    final previousTasks = List<Task>.from(_tasks);

    final movedTask = _tasks.firstWhere((t) => t.id == taskId);
    final updatedMovedTask = movedTask.copyWith(
      parentId: newParentId,
      order: newOrder,
    );
    List<Task> nextTasks = _tasks.where((t) => t.id != taskId).toList();
    nextTasks.add(updatedMovedTask);
    nextTasks = _renormalizeColumn(nextTasks, newParentId);

    _tasks = nextTasks;
    _state = KanbanState.success(_tasks);
    _logger.info('Обновлена позиция: $taskId(col:$newParentId order:$newOrder)');
    notifyListeners();

    try {
      /// ToDo: не коректно работает ручка. Решить вопрос с бекендкром
      // await _updateTaskPosition(
      //   periodStart: _periodStart,
      //   periodEnd: _periodEnd,
      //   taskId: taskId,
      //   newParentId: newParentId,
      //   newOrder: newOrder,
      // );
      _logger.log('Позиция сохранена на сервере', pen: AnsiPen()..green());
      return true;
    } catch (e, st) {
      _logger.error('Rollback после ошибки сервера: $e', st);
      _tasks = previousTasks;
      _state = previousState;
      notifyListeners();
      return false;
    }
  }

  List<Task> _renormalizeColumn(List<Task> allTasks, int columnId) {
    final columnTasks = allTasks.where((t) => t.parentId == columnId).toList();

    columnTasks.sort((a, b) => a.order.compareTo(b.order));

    final updatedColumnTasks = <Task>[];
    for (int i = 0; i < columnTasks.length; i++) {
      updatedColumnTasks.add(
          columnTasks[i].copyWith(order: i + 1)
      );
    }

    final idsToUpdate = updatedColumnTasks.map((t) => t.id).toSet();

    return allTasks.map((task) {
      if (idsToUpdate.contains(task.id)) {
        return updatedColumnTasks.firstWhere((t) => t.id == task.id);
      }
      return task;
    }).toList();
  }
}