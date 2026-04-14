// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'task_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TaskDto _$TaskDtoFromJson(Map<String, dynamic> json) => _TaskDto(
  indicatorToMoId: json['indicator_to_mo_id'] as String,
  parentId: json['parent_id'] as String,
  name: json['name'] as String,
  order: (json['order'] as num).toInt(),
);

Map<String, dynamic> _$TaskDtoToJson(_TaskDto instance) => <String, dynamic>{
  'indicator_to_mo_id': instance.indicatorToMoId,
  'parent_id': instance.parentId,
  'name': instance.name,
  'order': instance.order,
};
