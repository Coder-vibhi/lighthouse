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

abstract class UserPreference
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  UserPreference._({
    this.id,
    String? languageCode,
    double? speechRate,
    String? selectedVoiceName,
    bool? cloudConsentGranted,
    bool? historyEnabled,
    bool? respectTalkBack,
    bool? useExpressiveAiVoice,
    String? geminiVoiceName,
    bool? nightVisionEnabled,
    bool? autoNightVision,
    bool? wakeWordEnabled,
    DateTime? updatedAt,
  }) : languageCode = languageCode ?? 'en',
       speechRate = speechRate ?? 0.95,
       selectedVoiceName = selectedVoiceName ?? '',
       cloudConsentGranted = cloudConsentGranted ?? false,
       historyEnabled = historyEnabled ?? false,
       respectTalkBack = respectTalkBack ?? true,
       useExpressiveAiVoice = useExpressiveAiVoice ?? true,
       geminiVoiceName = geminiVoiceName ?? 'Aoede',
       nightVisionEnabled = nightVisionEnabled ?? false,
       autoNightVision = autoNightVision ?? true,
       wakeWordEnabled = wakeWordEnabled ?? true,
       updatedAt = updatedAt ?? DateTime.now();

  factory UserPreference({
    int? id,
    String? languageCode,
    double? speechRate,
    String? selectedVoiceName,
    bool? cloudConsentGranted,
    bool? historyEnabled,
    bool? respectTalkBack,
    bool? useExpressiveAiVoice,
    String? geminiVoiceName,
    bool? nightVisionEnabled,
    bool? autoNightVision,
    bool? wakeWordEnabled,
    DateTime? updatedAt,
  }) = _UserPreferenceImpl;

  factory UserPreference.fromJson(Map<String, dynamic> jsonSerialization) {
    return UserPreference(
      id: jsonSerialization['id'] as int?,
      languageCode: jsonSerialization['languageCode'] as String?,
      speechRate: (jsonSerialization['speechRate'] as num?)?.toDouble(),
      selectedVoiceName: jsonSerialization['selectedVoiceName'] as String?,
      cloudConsentGranted: jsonSerialization['cloudConsentGranted'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(
              jsonSerialization['cloudConsentGranted'],
            ),
      historyEnabled: jsonSerialization['historyEnabled'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(
              jsonSerialization['historyEnabled'],
            ),
      respectTalkBack: jsonSerialization['respectTalkBack'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(
              jsonSerialization['respectTalkBack'],
            ),
      useExpressiveAiVoice: jsonSerialization['useExpressiveAiVoice'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(
              jsonSerialization['useExpressiveAiVoice'],
            ),
      geminiVoiceName: jsonSerialization['geminiVoiceName'] as String?,
      nightVisionEnabled: jsonSerialization['nightVisionEnabled'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(
              jsonSerialization['nightVisionEnabled'],
            ),
      autoNightVision: jsonSerialization['autoNightVision'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(
              jsonSerialization['autoNightVision'],
            ),
      wakeWordEnabled: jsonSerialization['wakeWordEnabled'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(
              jsonSerialization['wakeWordEnabled'],
            ),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String languageCode;

  double speechRate;

  String selectedVoiceName;

  bool cloudConsentGranted;

  bool historyEnabled;

  bool respectTalkBack;

  bool useExpressiveAiVoice;

  String geminiVoiceName;

  bool nightVisionEnabled;

  bool autoNightVision;

  bool wakeWordEnabled;

  DateTime updatedAt;

  /// Returns a shallow copy of this [UserPreference]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  UserPreference copyWith({
    int? id,
    String? languageCode,
    double? speechRate,
    String? selectedVoiceName,
    bool? cloudConsentGranted,
    bool? historyEnabled,
    bool? respectTalkBack,
    bool? useExpressiveAiVoice,
    String? geminiVoiceName,
    bool? nightVisionEnabled,
    bool? autoNightVision,
    bool? wakeWordEnabled,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'UserPreference',
      if (id != null) 'id': id,
      'languageCode': languageCode,
      'speechRate': speechRate,
      'selectedVoiceName': selectedVoiceName,
      'cloudConsentGranted': cloudConsentGranted,
      'historyEnabled': historyEnabled,
      'respectTalkBack': respectTalkBack,
      'useExpressiveAiVoice': useExpressiveAiVoice,
      'geminiVoiceName': geminiVoiceName,
      'nightVisionEnabled': nightVisionEnabled,
      'autoNightVision': autoNightVision,
      'wakeWordEnabled': wakeWordEnabled,
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'UserPreference',
      if (id != null) 'id': id,
      'languageCode': languageCode,
      'speechRate': speechRate,
      'selectedVoiceName': selectedVoiceName,
      'cloudConsentGranted': cloudConsentGranted,
      'historyEnabled': historyEnabled,
      'respectTalkBack': respectTalkBack,
      'useExpressiveAiVoice': useExpressiveAiVoice,
      'geminiVoiceName': geminiVoiceName,
      'nightVisionEnabled': nightVisionEnabled,
      'autoNightVision': autoNightVision,
      'wakeWordEnabled': wakeWordEnabled,
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UserPreferenceImpl extends UserPreference {
  _UserPreferenceImpl({
    int? id,
    String? languageCode,
    double? speechRate,
    String? selectedVoiceName,
    bool? cloudConsentGranted,
    bool? historyEnabled,
    bool? respectTalkBack,
    bool? useExpressiveAiVoice,
    String? geminiVoiceName,
    bool? nightVisionEnabled,
    bool? autoNightVision,
    bool? wakeWordEnabled,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         languageCode: languageCode,
         speechRate: speechRate,
         selectedVoiceName: selectedVoiceName,
         cloudConsentGranted: cloudConsentGranted,
         historyEnabled: historyEnabled,
         respectTalkBack: respectTalkBack,
         useExpressiveAiVoice: useExpressiveAiVoice,
         geminiVoiceName: geminiVoiceName,
         nightVisionEnabled: nightVisionEnabled,
         autoNightVision: autoNightVision,
         wakeWordEnabled: wakeWordEnabled,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [UserPreference]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  UserPreference copyWith({
    Object? id = _Undefined,
    String? languageCode,
    double? speechRate,
    String? selectedVoiceName,
    bool? cloudConsentGranted,
    bool? historyEnabled,
    bool? respectTalkBack,
    bool? useExpressiveAiVoice,
    String? geminiVoiceName,
    bool? nightVisionEnabled,
    bool? autoNightVision,
    bool? wakeWordEnabled,
    DateTime? updatedAt,
  }) {
    return UserPreference(
      id: id is int? ? id : this.id,
      languageCode: languageCode ?? this.languageCode,
      speechRate: speechRate ?? this.speechRate,
      selectedVoiceName: selectedVoiceName ?? this.selectedVoiceName,
      cloudConsentGranted: cloudConsentGranted ?? this.cloudConsentGranted,
      historyEnabled: historyEnabled ?? this.historyEnabled,
      respectTalkBack: respectTalkBack ?? this.respectTalkBack,
      useExpressiveAiVoice: useExpressiveAiVoice ?? this.useExpressiveAiVoice,
      geminiVoiceName: geminiVoiceName ?? this.geminiVoiceName,
      nightVisionEnabled: nightVisionEnabled ?? this.nightVisionEnabled,
      autoNightVision: autoNightVision ?? this.autoNightVision,
      wakeWordEnabled: wakeWordEnabled ?? this.wakeWordEnabled,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
