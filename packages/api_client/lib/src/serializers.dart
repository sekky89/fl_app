//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_import

import 'package:one_of_serializer/any_of_serializer.dart';
import 'package:one_of_serializer/one_of_serializer.dart';
import 'package:built_collection/built_collection.dart';
import 'package:built_value/json_object.dart';
import 'package:built_value/serializer.dart';
import 'package:built_value/standard_json_plugin.dart';
import 'package:built_value/iso_8601_date_time_serializer.dart';
import 'package:api_client/src/date_serializer.dart';
import 'package:api_client/src/model/date.dart';

import 'package:api_client/src/model/action_accepted.dart';
import 'package:api_client/src/model/action_definition.dart';
import 'package:api_client/src/model/action_execution_request.dart';
import 'package:api_client/src/model/action_execution_result.dart';
import 'package:api_client/src/model/action_field_definition.dart';
import 'package:api_client/src/model/action_input.dart';
import 'package:api_client/src/model/action_input_value.dart';
import 'package:api_client/src/model/action_item_result.dart';
import 'package:api_client/src/model/action_target.dart';
import 'package:api_client/src/model/current_user.dart';
import 'package:api_client/src/model/display_value.dart';
import 'package:api_client/src/model/error_parameter.dart';
import 'package:api_client/src/model/error_response.dart';
import 'package:api_client/src/model/field_error.dart';
import 'package:api_client/src/model/item_reference.dart';
import 'package:api_client/src/model/list_step_definition.dart';
import 'package:api_client/src/model/localized_text.dart';
import 'package:api_client/src/model/operation_status.dart';
import 'package:api_client/src/model/route_definition.dart';
import 'package:api_client/src/model/session_configuration.dart';
import 'package:api_client/src/model/step1_item.dart';
import 'package:api_client/src/model/step1_item_page.dart';
import 'package:api_client/src/model/step2_item.dart';
import 'package:api_client/src/model/step2_item_page.dart';
import 'package:api_client/src/model/validation_error_response.dart';
import 'package:api_client/src/model/workflow_definition.dart';

part 'serializers.g.dart';

@SerializersFor([
  ActionAccepted,
  ActionDefinition,
  ActionExecutionRequest,
  ActionExecutionResult,
  ActionFieldDefinition,
  ActionInput,
  ActionInputValue,
  ActionItemResult,
  ActionTarget,
  CurrentUser,
  DisplayValue,
  ErrorParameter,
  ErrorResponse,
  FieldError,
  ItemReference,
  ListStepDefinition,
  LocalizedText,
  OperationStatus,
  RouteDefinition,
  SessionConfiguration,
  Step1Item,
  Step1ItemPage,
  Step2Item,
  Step2ItemPage,
  ValidationErrorResponse,
  WorkflowDefinition,
])
Serializers serializers =
    (_$serializers.toBuilder()
          ..addBuilderFactory(
            const FullType(BuiltList, [FullType(ActionDefinition)]),
            () => ListBuilder<ActionDefinition>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, [FullType(ActionFieldDefinition)]),
            () => ListBuilder<ActionFieldDefinition>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltSet, [FullType(WorkflowDefinition)]),
            () => SetBuilder<WorkflowDefinition>(),
          )
          ..addBuilderFactory(const FullType(BuiltSet, [FullType(String)]), () => SetBuilder<String>())
          ..addBuilderFactory(const FullType(BuiltList, [FullType(FieldError)]), () => ListBuilder<FieldError>())
          ..addBuilderFactory(const FullType(BuiltList, [FullType(Step1Item)]), () => ListBuilder<Step1Item>())
          ..addBuilderFactory(const FullType(BuiltList, [FullType(DisplayValue)]), () => ListBuilder<DisplayValue>())
          ..addBuilderFactory(
            const FullType(BuiltList, [FullType(RouteDefinition)]),
            () => ListBuilder<RouteDefinition>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, [FullType(ActionItemResult)]),
            () => ListBuilder<ActionItemResult>(),
          )
          ..addBuilderFactory(const FullType(BuiltList, [FullType(ActionTarget)]), () => ListBuilder<ActionTarget>())
          ..addBuilderFactory(
            const FullType(BuiltList, [FullType(ErrorParameter)]),
            () => ListBuilder<ErrorParameter>(),
          )
          ..addBuilderFactory(const FullType(BuiltList, [FullType(Step2Item)]), () => ListBuilder<Step2Item>())
          ..addBuilderFactory(const FullType(BuiltList, [FullType(ActionInput)]), () => ListBuilder<ActionInput>())
          ..add(const OneOfSerializer())
          ..add(const AnyOfSerializer())
          ..add(const DateSerializer())
          ..add(Iso8601DateTimeSerializer()))
        .build();

Serializers standardSerializers = (serializers.toBuilder()..addPlugin(StandardJsonPlugin())).build();
