import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:web_kanban/features/kanban/data/models/task_dto.dart';

part 'api_response_dto.freezed.dart';
part 'api_response_dto.g.dart';

@freezed
abstract class ApiResponseDto with _$ApiResponseDto {
  const factory ApiResponseDto({
    @JsonKey(name: 'MESSAGES')
    required MessagesDto messages,

    @JsonKey(name: 'DATA')
    required DataDto data,

    @JsonKey(name: 'STATUS')
    required String status,
  }) = _ApiResponseDto;

  factory ApiResponseDto.fromJson(Map<String, dynamic> json) => _$ApiResponseDtoFromJson(json);
}

@freezed
abstract class MessagesDto with _$MessagesDto {
  const factory MessagesDto({
    @JsonKey(name: 'error')
    String? error,

    @JsonKey(name: 'warning')
    String? warning,

    @JsonKey(name: 'info')
    String? info,
  }) = _MessagesDto;

  factory MessagesDto.fromJson(Map<String, dynamic> json) => _$MessagesDtoFromJson(json);
}

@freezed
abstract class DataDto with _$DataDto {
  const factory DataDto({
    @JsonKey(name: 'page')
    required int page,

    @JsonKey(name: 'pages_count')
    required int pagesCount,

    @JsonKey(name: 'rows_count')
    required int rowsCount,

    @JsonKey(name: 'rows_total_count')
    required int rowsTotalCount,

    @JsonKey(name: 'rows')
    required List<TaskDto> rows,
  }) = _DataDto;

  factory DataDto.fromJson(Map<String, dynamic> json) => _$DataDtoFromJson(json);
}