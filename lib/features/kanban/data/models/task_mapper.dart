import 'package:web_kanban/features/kanban/logic/entities/task.dart';
import 'package:web_kanban/features/kanban/data/models/task_dto.dart';

extension TaskDtoMapper on TaskDto {
  Task toEntity() => Task(
    id: indicatorToMoId,
    parentId: parentId,
    name: name.trim(),
    order: order,
  );
}

extension TaskDtoListMapper on List<TaskDto> {
  List<Task> toEntities() => map((dto) => dto.toEntity()).toList();
}