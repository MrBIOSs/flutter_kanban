import 'package:web_kanban/core/utils/app_logger.dart';
import 'package:web_kanban/features/kanban/logic/entities/task.dart';
import 'package:web_kanban/features/kanban/logic/repositories/task_repository_interface.dart';
import 'package:web_kanban/features/kanban/data/datasources/api_service.dart';
import 'package:web_kanban/features/kanban/data/models/task_mapper.dart';
import 'package:web_kanban/core/utils/validators.dart';

class TaskRepository implements ITaskRepository {
  TaskRepository(this._api);

  final ApiService _api;

  @override
  Future<List<Task>> fetchTasks({
    required DateTime periodStart,
    required DateTime periodEnd,
  }) async {
    final periodError = Validators.validatePeriod(start: periodStart, end: periodEnd);
    if (periodError != null) {
      throw ArgumentError(periodError);
    }

    final response = await _api.getMoIndicators(
      periodStart: _formatDate(periodStart),
      periodEnd: _formatDate(periodEnd),
      periodKey: 'month',
      requestedMoId: 42,
      behaviourKey: 'task,kpi_task',
      withResult: 'false',
      responseFields: 'name,indicator_to_mo_id,parent_id,order',
      authUserId: 40,
    );

    if (response.status != 'OK') {
      final errorMsg = response.messages.error ?? response.messages.warning ?? 'Неизвестная ошибка';
      AppLogger.instance.warning('API вернул статус "${response.status}": $errorMsg');
      throw Exception(errorMsg);
    }

    return response.data.rows.toEntities();
  }

  @override
  Future<void> updateTaskPosition({
    required DateTime periodStart,
    required DateTime periodEnd,
    required int taskId,
    required int newParentId,
    required int newOrder,
  }) async {
    final periodError = Validators.validatePeriod(start: periodStart, end: periodEnd);
    if (periodError != null) throw ArgumentError(periodError);

    final orderError = Validators.validateOrder(newOrder);
    if (orderError != null) throw ArgumentError(orderError);

    final parentError = Validators.validateId(newParentId, fieldName: 'Parent ID');
    if (parentError != null) throw ArgumentError(parentError);

    await _saveField(
      periodStart: _formatDate(periodStart),
      periodEnd: _formatDate(periodEnd),
      taskId: taskId,
      fieldName: 'parent_id',
      fieldValue: '$newParentId',
    );

    await _saveField(
      periodStart: _formatDate(periodStart),
      periodEnd: _formatDate(periodEnd),
      taskId: taskId,
      fieldName: 'order',
      fieldValue: newOrder.toString(),
    );
  }

  Future<void> _saveField({
    required String periodStart,
    required String periodEnd,
    required int taskId,
    required String fieldName,
    required String fieldValue,
  }) {
    return _api.saveIndicatorField(
      periodStart: periodStart,
      periodEnd: periodEnd,
      periodKey: 'month',
      authUserId: 319198,
      indicatorToMoId: taskId,
      fieldName: fieldName,
      fieldValue: fieldValue,
    );
  }

  String _formatDate(DateTime date) => date.toIso8601String().split('T').first;
}