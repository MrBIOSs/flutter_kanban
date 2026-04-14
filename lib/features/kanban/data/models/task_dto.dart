import 'package:freezed_annotation/freezed_annotation.dart';

part 'task_dto.freezed.dart';
part 'task_dto.g.dart';

@freezed
abstract class TaskDto with _$TaskDto {
  const factory TaskDto({
    @JsonKey(name: 'indicator_to_mo_id')
    required String indicatorToMoId,

    @JsonKey(name: 'parent_id')
    required String parentId,
    required String name,
    required int order,
  }) = _TaskDto;

  factory TaskDto.fromJson(Map<String, dynamic> json) => _$TaskDtoFromJson(json);
}