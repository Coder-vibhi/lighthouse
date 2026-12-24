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

abstract class TtsAudioResponse
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  TtsAudioResponse._({
    this.audioBase64,
    this.mimeType,
    bool? available,
    this.errorMessage,
  }) : available = available ?? false;

  factory TtsAudioResponse({
    String? audioBase64,
    String? mimeType,
    bool? available,
    String? errorMessage,
  }) = _TtsAudioResponseImpl;

  factory TtsAudioResponse.fromJson(Map<String, dynamic> jsonSerialization) {
    return TtsAudioResponse(
      audioBase64: jsonSerialization['audioBase64'] as String?,
      mimeType: jsonSerialization['mimeType'] as String?,
      available: jsonSerialization['available'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['available']),
      errorMessage: jsonSerialization['errorMessage'] as String?,
    );
  }

  String? audioBase64;

  String? mimeType;

  bool available;

  String? errorMessage;

  /// Returns a shallow copy of this [TtsAudioResponse]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  TtsAudioResponse copyWith({
    String? audioBase64,
    String? mimeType,
    bool? available,
    String? errorMessage,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'TtsAudioResponse',
      if (audioBase64 != null) 'audioBase64': audioBase64,
      if (mimeType != null) 'mimeType': mimeType,
      'available': available,
      if (errorMessage != null) 'errorMessage': errorMessage,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'TtsAudioResponse',
      if (audioBase64 != null) 'audioBase64': audioBase64,
      if (mimeType != null) 'mimeType': mimeType,
      'available': available,
      if (errorMessage != null) 'errorMessage': errorMessage,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _TtsAudioResponseImpl extends TtsAudioResponse {
  _TtsAudioResponseImpl({
    String? audioBase64,
    String? mimeType,
    bool? available,
    String? errorMessage,
  }) : super._(
         audioBase64: audioBase64,
         mimeType: mimeType,
         available: available,
         errorMessage: errorMessage,
       );

  /// Returns a shallow copy of this [TtsAudioResponse]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  TtsAudioResponse copyWith({
    Object? audioBase64 = _Undefined,
    Object? mimeType = _Undefined,
    bool? available,
    Object? errorMessage = _Undefined,
  }) {
    return TtsAudioResponse(
      audioBase64: audioBase64 is String? ? audioBase64 : this.audioBase64,
      mimeType: mimeType is String? ? mimeType : this.mimeType,
      available: available ?? this.available,
      errorMessage: errorMessage is String? ? errorMessage : this.errorMessage,
    );
  }
}
