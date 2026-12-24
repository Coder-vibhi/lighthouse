/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: dead_code, unnecessary_type_check

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:lifelens_client/src/protocol/lifelens/scan_history_entry.dart'
    as _i8qe8egt;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _iacc;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _iaic;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'greetings/greeting.dart' as _izw8z7ou;
import 'lifelens/scan_history_entry.dart' as _ih3p9or0;
import 'lifelens/tts_audio_response.dart' as _i0uac6kc;
import 'lifelens/user_preference.dart' as _izo72qwq;
import 'lifelens/vision_analysis_response.dart' as _i3ujlaz4;
export 'greetings/greeting.dart';
export 'lifelens/scan_history_entry.dart';
export 'lifelens/tts_audio_response.dart';
export 'lifelens/user_preference.dart';
export 'lifelens/vision_analysis_response.dart';
export 'client.dart';

class Protocol extends _isc.SerializationManager
    implements _isc.ProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._().._registerHostProtocols();

  @override
  _isc.ProtocolDeserialization get deserializationMetadata =>
      _isc.ProtocolDeserialization.cached(
        this,
        types: const [
          _isc.getType<_izw8z7ou.Greeting>,
          _isc.getType<_ih3p9or0.ScanHistoryEntry>,
          _isc.getType<_i0uac6kc.TtsAudioResponse>,
          _isc.getType<_izo72qwq.UserPreference>,
          _isc.getType<_i3ujlaz4.VisionAnalysisResponse>,
          _isc.getType<_izw8z7ou.Greeting?>,
          _isc.getType<_ih3p9or0.ScanHistoryEntry?>,
          _isc.getType<_i0uac6kc.TtsAudioResponse?>,
          _isc.getType<_izo72qwq.UserPreference?>,
          _isc.getType<_i3ujlaz4.VisionAnalysisResponse?>,
          _isc.getType<List<_i8qe8egt.ScanHistoryEntry>>,
        ],
        modules: const [
          _iaic.Protocol.new,
          _iacc.Protocol.new,
        ],
        classNames: const [
          'Greeting',
          'ScanHistoryEntry',
          'TtsAudioResponse',
          'UserPreference',
          'VisionAnalysisResponse',
        ],
      );

  static String? getClassNameFromObjectJson(dynamic data) =>
      _isc.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _isc.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _isc.DeserializationClassNameNotFoundException catch (_) {
        // If the className is not recognized (e.g., older client receiving
        // data with a new subtype), fall back to deserializing without the
        // className, using the expected type T.
      }
    }

    if (t == _izw8z7ou.Greeting) {
      return _izw8z7ou.Greeting.fromJson(data) as T;
    }
    if (t == _ih3p9or0.ScanHistoryEntry) {
      return _ih3p9or0.ScanHistoryEntry.fromJson(data) as T;
    }
    if (t == _i0uac6kc.TtsAudioResponse) {
      return _i0uac6kc.TtsAudioResponse.fromJson(data) as T;
    }
    if (t == _izo72qwq.UserPreference) {
      return _izo72qwq.UserPreference.fromJson(data) as T;
    }
    if (t == _i3ujlaz4.VisionAnalysisResponse) {
      return _i3ujlaz4.VisionAnalysisResponse.fromJson(data) as T;
    }
    if (t == _isc.getType<_izw8z7ou.Greeting?>()) {
      return (data != null ? _izw8z7ou.Greeting.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ih3p9or0.ScanHistoryEntry?>()) {
      return (data != null ? _ih3p9or0.ScanHistoryEntry.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i0uac6kc.TtsAudioResponse?>()) {
      return (data != null ? _i0uac6kc.TtsAudioResponse.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_izo72qwq.UserPreference?>()) {
      return (data != null ? _izo72qwq.UserPreference.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i3ujlaz4.VisionAnalysisResponse?>()) {
      return (data != null
              ? _i3ujlaz4.VisionAnalysisResponse.fromJson(data)
              : null)
          as T;
    }
    if (t == List<_i8qe8egt.ScanHistoryEntry>) {
      return (data as List)
              .map((e) => deserialize<_i8qe8egt.ScanHistoryEntry>(e))
              .toList()
          as T;
    }
    final modules = deserializationMetadata.modulesForDeserialization(
      t,
      className: rawDataClassName,
    );
    for (final module in modules) {
      try {
        return module.deserialize<T>(data, t);
      } on _isc.DeserializationTypeNotFoundException catch (_) {}
    }

    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _izw8z7ou.Greeting => 'Greeting',
      _ih3p9or0.ScanHistoryEntry => 'ScanHistoryEntry',
      _i0uac6kc.TtsAudioResponse => 'TtsAudioResponse',
      _izo72qwq.UserPreference => 'UserPreference',
      _i3ujlaz4.VisionAnalysisResponse => 'VisionAnalysisResponse',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst('lifelens.', '');
    }

    switch (data) {
      case _izw8z7ou.Greeting():
        return 'Greeting';
      case _ih3p9or0.ScanHistoryEntry():
        return 'ScanHistoryEntry';
      case _i0uac6kc.TtsAudioResponse():
        return 'TtsAudioResponse';
      case _izo72qwq.UserPreference():
        return 'UserPreference';
      case _i3ujlaz4.VisionAnalysisResponse():
        return 'VisionAnalysisResponse';
    }
    className = _iaic.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_idp.$className';
    }
    className = _iacc.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_core.$className';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'Greeting') {
      return deserialize<_izw8z7ou.Greeting>(data['data']);
    }
    if (dataClassName == 'ScanHistoryEntry') {
      return deserialize<_ih3p9or0.ScanHistoryEntry>(data['data']);
    }
    if (dataClassName == 'TtsAudioResponse') {
      return deserialize<_i0uac6kc.TtsAudioResponse>(data['data']);
    }
    if (dataClassName == 'UserPreference') {
      return deserialize<_izo72qwq.UserPreference>(data['data']);
    }
    if (dataClassName == 'VisionAnalysisResponse') {
      return deserialize<_i3ujlaz4.VisionAnalysisResponse>(data['data']);
    }
    if (dataClassName.startsWith('serverpod_auth_idp.')) {
      return _iaic.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(19),
      });
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      return _iacc.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(20),
      });
    }
    return super.deserializeByClassName(data);
  }

  void _registerHostProtocols() {
    _iaic.Protocol().registerHostProtocol('lifelens', this);
    _iacc.Protocol().registerHostProtocol('lifelens', this);
  }

  @override
  String getModuleName() => 'lifelens';

  /// Maps any `Record`s known to this [Protocol] to their JSON representation
  ///
  /// Throws in case the record type is not known.
  ///
  /// This method will return `null` (only) for `null` inputs.
  Map<String, dynamic>? mapRecordToJson(Record? record) {
    if (record == null) {
      return null;
    }
    try {
      return _iaic.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _iacc.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
