import 'package:dio/dio.dart' hide Headers;
import 'package:retrofit/retrofit.dart';
import 'package:web_kanban/features/kanban/data/models/api_response_dto.dart';

part 'api_service.g.dart';

@RestApi()
abstract class ApiService {
  factory ApiService(Dio dio) = _ApiService;

  @POST('/_api/indicators/get_mo_indicators')
  @FormUrlEncoded()
  @Headers({'Accept': 'application/json'})
  Future<ApiResponseDto> getMoIndicators({
    @Field('period_start')
    required String periodStart,

    @Field('period_end')
    required String periodEnd,

    @Field('period_key')
    required String periodKey,

    @Field('requested_mo_id')
    required int requestedMoId,

    @Field('behaviour_key')
    required String behaviourKey,

    @Field('with_result')
    required String withResult,

    @Field('response_fields')
    required String responseFields,

    @Field('auth_user_id')
    required int authUserId,
  });

  @POST('/_api/indicators/save_indicator_instance_field')
  @FormUrlEncoded()
  @Headers({'Accept': 'application/json'})
  Future<void> saveIndicatorField({
    @Field('period_start')
    required String periodStart,

    @Field('period_end')
    required String periodEnd,

    @Field('period_key')
    required String periodKey,

    @Field('auth_user_id')
    required int authUserId,

    @Field('indicator_to_mo_id')
    required int indicatorToMoId,

    @Field('field_name')
    required String fieldName,

    @Field('field_value')
    required String fieldValue,
  });
}