// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'api_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ApiResponseDto _$ApiResponseDtoFromJson(Map<String, dynamic> json) =>
    _ApiResponseDto(
      messages: MessagesDto.fromJson(json['MESSAGES'] as Map<String, dynamic>),
      data: DataDto.fromJson(json['DATA'] as Map<String, dynamic>),
      status: json['STATUS'] as String,
    );

Map<String, dynamic> _$ApiResponseDtoToJson(_ApiResponseDto instance) =>
    <String, dynamic>{
      'MESSAGES': instance.messages,
      'DATA': instance.data,
      'STATUS': instance.status,
    };

_MessagesDto _$MessagesDtoFromJson(Map<String, dynamic> json) => _MessagesDto(
  error: json['error'] as String?,
  warning: json['warning'] as String?,
  info: json['info'] as String?,
);

Map<String, dynamic> _$MessagesDtoToJson(_MessagesDto instance) =>
    <String, dynamic>{
      'error': instance.error,
      'warning': instance.warning,
      'info': instance.info,
    };

_DataDto _$DataDtoFromJson(Map<String, dynamic> json) => _DataDto(
  page: (json['page'] as num).toInt(),
  pagesCount: (json['pages_count'] as num).toInt(),
  rowsCount: (json['rows_count'] as num).toInt(),
  rowsTotalCount: (json['rows_total_count'] as num).toInt(),
  rows: (json['rows'] as List<dynamic>)
      .map((e) => TaskDto.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$DataDtoToJson(_DataDto instance) => <String, dynamic>{
  'page': instance.page,
  'pages_count': instance.pagesCount,
  'rows_count': instance.rowsCount,
  'rows_total_count': instance.rowsTotalCount,
  'rows': instance.rows,
};
