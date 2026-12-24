/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod_client/serverpod_client.dart' as _isc;

abstract class VisionAnalysisResponse
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  VisionAnalysisResponse._({
    required this.text,
    bool? isError,
    this.errorCode,
  }) : isError = isError ?? false;

  factory VisionAnalysisResponse({
    required String text,
    bool? isError,
    String? errorCode,
  }) = _VisionAnalysisResponseImpl;

  factory VisionAnalysisResponse.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return VisionAnalysisResponse(
      text: jsonSerialization['text'] as String,
      isError: jsonSerialization['isError'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isError']),
      errorCode: jsonSerialization['errorCode'] as String?,
    );
  }

  String text;

  bool isError;

  String? errorCode;

  /// Returns a shallow copy of this [VisionAnalysisResponse]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  VisionAnalysisResponse copyWith({
    String? text,
    bool? isError,
    String? errorCode,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'VisionAnalysisResponse',
      'text': text,
      'isError': isError,
      if (errorCode != null) 'errorCode': errorCode,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'VisionAnalysisResponse',
      'text': text,
      'isError': isError,
      if (errorCode != null) 'errorCode': errorCode,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _VisionAnalysisResponseImpl extends VisionAnalysisResponse {
  _VisionAnalysisResponseImpl({
    required String text,
    bool? isError,
    String? errorCode,
  }) : super._(
         text: text,
         isError: isError,
         errorCode: errorCode,
       );

  /// Returns a shallow copy of this [VisionAnalysisResponse]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  VisionAnalysisResponse copyWith({
    String? text,
    bool? isError,
    Object? errorCode = _Undefined,
  }) {
    return VisionAnalysisResponse(
      text: text ?? this.text,
      isError: isError ?? this.isError,
      errorCode: errorCode is String? ? errorCode : this.errorCode,
    );
  }
}
