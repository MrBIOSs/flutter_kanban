import 'package:freezed_annotation/freezed_annotation.dart';

part 'task_dto.freezed.dart';
part 'task_dto.g.dart';

@freezed
abstract class TaskDto with _$TaskDto {
  const factory TaskDto({
    @JsonKey(name: 'name')
    required String name,

    @JsonKey(name: 'indicator_to_mo_id')
    required int indicatorToMoId,

    @JsonKey(name: 'parent_id')
    required int parentId,

    @JsonKey(name: 'order')
    required int order,
  }) = _TaskDto;

  factory TaskDto.fromJson(Map<String, dynamic> json) => _$TaskDtoFromJson(json);
}