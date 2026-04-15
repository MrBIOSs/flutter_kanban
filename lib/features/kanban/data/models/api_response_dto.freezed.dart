// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'api_response_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ApiResponseDto {

@JsonKey(name: 'MESSAGES') MessagesDto get messages;@JsonKey(name: 'DATA') DataDto get data;@JsonKey(name: 'STATUS') String get status;
/// Create a copy of ApiResponseDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ApiResponseDtoCopyWith<ApiResponseDto> get copyWith => _$ApiResponseDtoCopyWithImpl<ApiResponseDto>(this as ApiResponseDto, _$identity);

  /// Serializes this ApiResponseDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ApiResponseDto&&(identical(other.messages, messages) || other.messages == messages)&&(identical(other.data, data) || other.data == data)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,messages,data,status);

@override
String toString() {
  return 'ApiResponseDto(messages: $messages, data: $data, status: $status)';
}


}

/// @nodoc
abstract mixin class $ApiResponseDtoCopyWith<$Res>  {
  factory $ApiResponseDtoCopyWith(ApiResponseDto value, $Res Function(ApiResponseDto) _then) = _$ApiResponseDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'MESSAGES') MessagesDto messages,@JsonKey(name: 'DATA') DataDto data,@JsonKey(name: 'STATUS') String status
});


$MessagesDtoCopyWith<$Res> get messages;$DataDtoCopyWith<$Res> get data;

}
/// @nodoc
class _$ApiResponseDtoCopyWithImpl<$Res>
    implements $ApiResponseDtoCopyWith<$Res> {
  _$ApiResponseDtoCopyWithImpl(this._self, this._then);

  final ApiResponseDto _self;
  final $Res Function(ApiResponseDto) _then;

/// Create a copy of ApiResponseDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? messages = null,Object? data = null,Object? status = null,}) {
  return _then(_self.copyWith(
messages: null == messages ? _self.messages : messages // ignore: cast_nullable_to_non_nullable
as MessagesDto,data: null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as DataDto,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,
  ));
}
/// Create a copy of ApiResponseDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MessagesDtoCopyWith<$Res> get messages {
  
  return $MessagesDtoCopyWith<$Res>(_self.messages, (value) {
    return _then(_self.copyWith(messages: value));
  });
}/// Create a copy of ApiResponseDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DataDtoCopyWith<$Res> get data {
  
  return $DataDtoCopyWith<$Res>(_self.data, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}


/// Adds pattern-matching-related methods to [ApiResponseDto].
extension ApiResponseDtoPatterns on ApiResponseDto {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ApiResponseDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ApiResponseDto() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ApiResponseDto value)  $default,){
final _that = this;
switch (_that) {
case _ApiResponseDto():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ApiResponseDto value)?  $default,){
final _that = this;
switch (_that) {
case _ApiResponseDto() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'MESSAGES')  MessagesDto messages, @JsonKey(name: 'DATA')  DataDto data, @JsonKey(name: 'STATUS')  String status)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ApiResponseDto() when $default != null:
return $default(_that.messages,_that.data,_that.status);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'MESSAGES')  MessagesDto messages, @JsonKey(name: 'DATA')  DataDto data, @JsonKey(name: 'STATUS')  String status)  $default,) {final _that = this;
switch (_that) {
case _ApiResponseDto():
return $default(_that.messages,_that.data,_that.status);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'MESSAGES')  MessagesDto messages, @JsonKey(name: 'DATA')  DataDto data, @JsonKey(name: 'STATUS')  String status)?  $default,) {final _that = this;
switch (_that) {
case _ApiResponseDto() when $default != null:
return $default(_that.messages,_that.data,_that.status);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ApiResponseDto implements ApiResponseDto {
  const _ApiResponseDto({@JsonKey(name: 'MESSAGES') required this.messages, @JsonKey(name: 'DATA') required this.data, @JsonKey(name: 'STATUS') required this.status});
  factory _ApiResponseDto.fromJson(Map<String, dynamic> json) => _$ApiResponseDtoFromJson(json);

@override@JsonKey(name: 'MESSAGES') final  MessagesDto messages;
@override@JsonKey(name: 'DATA') final  DataDto data;
@override@JsonKey(name: 'STATUS') final  String status;

/// Create a copy of ApiResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ApiResponseDtoCopyWith<_ApiResponseDto> get copyWith => __$ApiResponseDtoCopyWithImpl<_ApiResponseDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ApiResponseDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ApiResponseDto&&(identical(other.messages, messages) || other.messages == messages)&&(identical(other.data, data) || other.data == data)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,messages,data,status);

@override
String toString() {
  return 'ApiResponseDto(messages: $messages, data: $data, status: $status)';
}


}

/// @nodoc
abstract mixin class _$ApiResponseDtoCopyWith<$Res> implements $ApiResponseDtoCopyWith<$Res> {
  factory _$ApiResponseDtoCopyWith(_ApiResponseDto value, $Res Function(_ApiResponseDto) _then) = __$ApiResponseDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'MESSAGES') MessagesDto messages,@JsonKey(name: 'DATA') DataDto data,@JsonKey(name: 'STATUS') String status
});


@override $MessagesDtoCopyWith<$Res> get messages;@override $DataDtoCopyWith<$Res> get data;

}
/// @nodoc
class __$ApiResponseDtoCopyWithImpl<$Res>
    implements _$ApiResponseDtoCopyWith<$Res> {
  __$ApiResponseDtoCopyWithImpl(this._self, this._then);

  final _ApiResponseDto _self;
  final $Res Function(_ApiResponseDto) _then;

/// Create a copy of ApiResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? messages = null,Object? data = null,Object? status = null,}) {
  return _then(_ApiResponseDto(
messages: null == messages ? _self.messages : messages // ignore: cast_nullable_to_non_nullable
as MessagesDto,data: null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as DataDto,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

/// Create a copy of ApiResponseDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MessagesDtoCopyWith<$Res> get messages {
  
  return $MessagesDtoCopyWith<$Res>(_self.messages, (value) {
    return _then(_self.copyWith(messages: value));
  });
}/// Create a copy of ApiResponseDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DataDtoCopyWith<$Res> get data {
  
  return $DataDtoCopyWith<$Res>(_self.data, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}


/// @nodoc
mixin _$MessagesDto {

@JsonKey(name: 'error') String? get error;@JsonKey(name: 'warning') String? get warning;@JsonKey(name: 'info') String? get info;
/// Create a copy of MessagesDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MessagesDtoCopyWith<MessagesDto> get copyWith => _$MessagesDtoCopyWithImpl<MessagesDto>(this as MessagesDto, _$identity);

  /// Serializes this MessagesDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MessagesDto&&(identical(other.error, error) || other.error == error)&&(identical(other.warning, warning) || other.warning == warning)&&(identical(other.info, info) || other.info == info));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,error,warning,info);

@override
String toString() {
  return 'MessagesDto(error: $error, warning: $warning, info: $info)';
}


}

/// @nodoc
abstract mixin class $MessagesDtoCopyWith<$Res>  {
  factory $MessagesDtoCopyWith(MessagesDto value, $Res Function(MessagesDto) _then) = _$MessagesDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'error') String? error,@JsonKey(name: 'warning') String? warning,@JsonKey(name: 'info') String? info
});




}
/// @nodoc
class _$MessagesDtoCopyWithImpl<$Res>
    implements $MessagesDtoCopyWith<$Res> {
  _$MessagesDtoCopyWithImpl(this._self, this._then);

  final MessagesDto _self;
  final $Res Function(MessagesDto) _then;

/// Create a copy of MessagesDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? error = freezed,Object? warning = freezed,Object? info = freezed,}) {
  return _then(_self.copyWith(
error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,warning: freezed == warning ? _self.warning : warning // ignore: cast_nullable_to_non_nullable
as String?,info: freezed == info ? _self.info : info // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [MessagesDto].
extension MessagesDtoPatterns on MessagesDto {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MessagesDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MessagesDto() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MessagesDto value)  $default,){
final _that = this;
switch (_that) {
case _MessagesDto():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MessagesDto value)?  $default,){
final _that = this;
switch (_that) {
case _MessagesDto() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'error')  String? error, @JsonKey(name: 'warning')  String? warning, @JsonKey(name: 'info')  String? info)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MessagesDto() when $default != null:
return $default(_that.error,_that.warning,_that.info);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'error')  String? error, @JsonKey(name: 'warning')  String? warning, @JsonKey(name: 'info')  String? info)  $default,) {final _that = this;
switch (_that) {
case _MessagesDto():
return $default(_that.error,_that.warning,_that.info);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'error')  String? error, @JsonKey(name: 'warning')  String? warning, @JsonKey(name: 'info')  String? info)?  $default,) {final _that = this;
switch (_that) {
case _MessagesDto() when $default != null:
return $default(_that.error,_that.warning,_that.info);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MessagesDto implements MessagesDto {
  const _MessagesDto({@JsonKey(name: 'error') this.error, @JsonKey(name: 'warning') this.warning, @JsonKey(name: 'info') this.info});
  factory _MessagesDto.fromJson(Map<String, dynamic> json) => _$MessagesDtoFromJson(json);

@override@JsonKey(name: 'error') final  String? error;
@override@JsonKey(name: 'warning') final  String? warning;
@override@JsonKey(name: 'info') final  String? info;

/// Create a copy of MessagesDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MessagesDtoCopyWith<_MessagesDto> get copyWith => __$MessagesDtoCopyWithImpl<_MessagesDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MessagesDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MessagesDto&&(identical(other.error, error) || other.error == error)&&(identical(other.warning, warning) || other.warning == warning)&&(identical(other.info, info) || other.info == info));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,error,warning,info);

@override
String toString() {
  return 'MessagesDto(error: $error, warning: $warning, info: $info)';
}


}

/// @nodoc
abstract mixin class _$MessagesDtoCopyWith<$Res> implements $MessagesDtoCopyWith<$Res> {
  factory _$MessagesDtoCopyWith(_MessagesDto value, $Res Function(_MessagesDto) _then) = __$MessagesDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'error') String? error,@JsonKey(name: 'warning') String? warning,@JsonKey(name: 'info') String? info
});




}
/// @nodoc
class __$MessagesDtoCopyWithImpl<$Res>
    implements _$MessagesDtoCopyWith<$Res> {
  __$MessagesDtoCopyWithImpl(this._self, this._then);

  final _MessagesDto _self;
  final $Res Function(_MessagesDto) _then;

/// Create a copy of MessagesDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? error = freezed,Object? warning = freezed,Object? info = freezed,}) {
  return _then(_MessagesDto(
error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,warning: freezed == warning ? _self.warning : warning // ignore: cast_nullable_to_non_nullable
as String?,info: freezed == info ? _self.info : info // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$DataDto {

@JsonKey(name: 'page') int get page;@JsonKey(name: 'pages_count') int get pagesCount;@JsonKey(name: 'rows_count') int get rowsCount;@JsonKey(name: 'rows_total_count') int get rowsTotalCount;@JsonKey(name: 'rows') List<TaskDto> get rows;
/// Create a copy of DataDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DataDtoCopyWith<DataDto> get copyWith => _$DataDtoCopyWithImpl<DataDto>(this as DataDto, _$identity);

  /// Serializes this DataDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DataDto&&(identical(other.page, page) || other.page == page)&&(identical(other.pagesCount, pagesCount) || other.pagesCount == pagesCount)&&(identical(other.rowsCount, rowsCount) || other.rowsCount == rowsCount)&&(identical(other.rowsTotalCount, rowsTotalCount) || other.rowsTotalCount == rowsTotalCount)&&const DeepCollectionEquality().equals(other.rows, rows));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,page,pagesCount,rowsCount,rowsTotalCount,const DeepCollectionEquality().hash(rows));

@override
String toString() {
  return 'DataDto(page: $page, pagesCount: $pagesCount, rowsCount: $rowsCount, rowsTotalCount: $rowsTotalCount, rows: $rows)';
}


}

/// @nodoc
abstract mixin class $DataDtoCopyWith<$Res>  {
  factory $DataDtoCopyWith(DataDto value, $Res Function(DataDto) _then) = _$DataDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'page') int page,@JsonKey(name: 'pages_count') int pagesCount,@JsonKey(name: 'rows_count') int rowsCount,@JsonKey(name: 'rows_total_count') int rowsTotalCount,@JsonKey(name: 'rows') List<TaskDto> rows
});




}
/// @nodoc
class _$DataDtoCopyWithImpl<$Res>
    implements $DataDtoCopyWith<$Res> {
  _$DataDtoCopyWithImpl(this._self, this._then);

  final DataDto _self;
  final $Res Function(DataDto) _then;

/// Create a copy of DataDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? page = null,Object? pagesCount = null,Object? rowsCount = null,Object? rowsTotalCount = null,Object? rows = null,}) {
  return _then(_self.copyWith(
page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,pagesCount: null == pagesCount ? _self.pagesCount : pagesCount // ignore: cast_nullable_to_non_nullable
as int,rowsCount: null == rowsCount ? _self.rowsCount : rowsCount // ignore: cast_nullable_to_non_nullable
as int,rowsTotalCount: null == rowsTotalCount ? _self.rowsTotalCount : rowsTotalCount // ignore: cast_nullable_to_non_nullable
as int,rows: null == rows ? _self.rows : rows // ignore: cast_nullable_to_non_nullable
as List<TaskDto>,
  ));
}

}


/// Adds pattern-matching-related methods to [DataDto].
extension DataDtoPatterns on DataDto {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DataDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DataDto() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DataDto value)  $default,){
final _that = this;
switch (_that) {
case _DataDto():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DataDto value)?  $default,){
final _that = this;
switch (_that) {
case _DataDto() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'page')  int page, @JsonKey(name: 'pages_count')  int pagesCount, @JsonKey(name: 'rows_count')  int rowsCount, @JsonKey(name: 'rows_total_count')  int rowsTotalCount, @JsonKey(name: 'rows')  List<TaskDto> rows)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DataDto() when $default != null:
return $default(_that.page,_that.pagesCount,_that.rowsCount,_that.rowsTotalCount,_that.rows);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'page')  int page, @JsonKey(name: 'pages_count')  int pagesCount, @JsonKey(name: 'rows_count')  int rowsCount, @JsonKey(name: 'rows_total_count')  int rowsTotalCount, @JsonKey(name: 'rows')  List<TaskDto> rows)  $default,) {final _that = this;
switch (_that) {
case _DataDto():
return $default(_that.page,_that.pagesCount,_that.rowsCount,_that.rowsTotalCount,_that.rows);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'page')  int page, @JsonKey(name: 'pages_count')  int pagesCount, @JsonKey(name: 'rows_count')  int rowsCount, @JsonKey(name: 'rows_total_count')  int rowsTotalCount, @JsonKey(name: 'rows')  List<TaskDto> rows)?  $default,) {final _that = this;
switch (_that) {
case _DataDto() when $default != null:
return $default(_that.page,_that.pagesCount,_that.rowsCount,_that.rowsTotalCount,_that.rows);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DataDto implements DataDto {
  const _DataDto({@JsonKey(name: 'page') required this.page, @JsonKey(name: 'pages_count') required this.pagesCount, @JsonKey(name: 'rows_count') required this.rowsCount, @JsonKey(name: 'rows_total_count') required this.rowsTotalCount, @JsonKey(name: 'rows') required final  List<TaskDto> rows}): _rows = rows;
  factory _DataDto.fromJson(Map<String, dynamic> json) => _$DataDtoFromJson(json);

@override@JsonKey(name: 'page') final  int page;
@override@JsonKey(name: 'pages_count') final  int pagesCount;
@override@JsonKey(name: 'rows_count') final  int rowsCount;
@override@JsonKey(name: 'rows_total_count') final  int rowsTotalCount;
 final  List<TaskDto> _rows;
@override@JsonKey(name: 'rows') List<TaskDto> get rows {
  if (_rows is EqualUnmodifiableListView) return _rows;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_rows);
}


/// Create a copy of DataDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DataDtoCopyWith<_DataDto> get copyWith => __$DataDtoCopyWithImpl<_DataDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DataDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DataDto&&(identical(other.page, page) || other.page == page)&&(identical(other.pagesCount, pagesCount) || other.pagesCount == pagesCount)&&(identical(other.rowsCount, rowsCount) || other.rowsCount == rowsCount)&&(identical(other.rowsTotalCount, rowsTotalCount) || other.rowsTotalCount == rowsTotalCount)&&const DeepCollectionEquality().equals(other._rows, _rows));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,page,pagesCount,rowsCount,rowsTotalCount,const DeepCollectionEquality().hash(_rows));

@override
String toString() {
  return 'DataDto(page: $page, pagesCount: $pagesCount, rowsCount: $rowsCount, rowsTotalCount: $rowsTotalCount, rows: $rows)';
}


}

/// @nodoc
abstract mixin class _$DataDtoCopyWith<$Res> implements $DataDtoCopyWith<$Res> {
  factory _$DataDtoCopyWith(_DataDto value, $Res Function(_DataDto) _then) = __$DataDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'page') int page,@JsonKey(name: 'pages_count') int pagesCount,@JsonKey(name: 'rows_count') int rowsCount,@JsonKey(name: 'rows_total_count') int rowsTotalCount,@JsonKey(name: 'rows') List<TaskDto> rows
});




}
/// @nodoc
class __$DataDtoCopyWithImpl<$Res>
    implements _$DataDtoCopyWith<$Res> {
  __$DataDtoCopyWithImpl(this._self, this._then);

  final _DataDto _self;
  final $Res Function(_DataDto) _then;

/// Create a copy of DataDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? page = null,Object? pagesCount = null,Object? rowsCount = null,Object? rowsTotalCount = null,Object? rows = null,}) {
  return _then(_DataDto(
page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,pagesCount: null == pagesCount ? _self.pagesCount : pagesCount // ignore: cast_nullable_to_non_nullable
as int,rowsCount: null == rowsCount ? _self.rowsCount : rowsCount // ignore: cast_nullable_to_non_nullable
as int,rowsTotalCount: null == rowsTotalCount ? _self.rowsTotalCount : rowsTotalCount // ignore: cast_nullable_to_non_nullable
as int,rows: null == rows ? _self._rows : rows // ignore: cast_nullable_to_non_nullable
as List<TaskDto>,
  ));
}


}

// dart format on
