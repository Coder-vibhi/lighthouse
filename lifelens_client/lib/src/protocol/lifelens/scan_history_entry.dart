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

abstract class ScanHistoryEntry
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ScanHistoryEntry._({
    this.id,
    required this.mode,
    required this.text,
    required this.languageCode,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory ScanHistoryEntry({
    int? id,
    required String mode,
    required String text,
    required String languageCode,
    DateTime? createdAt,
  }) = _ScanHistoryEntryImpl;

  factory ScanHistoryEntry.fromJson(Map<String, dynamic> jsonSerialization) {
    return ScanHistoryEntry(
      id: jsonSerialization['id'] as int?,
      mode: jsonSerialization['mode'] as String,
      text: jsonSerialization['text'] as String,
      languageCode: jsonSerialization['languageCode'] as String,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String mode;

  String text;

  String languageCode;

  DateTime createdAt;

  /// Returns a shallow copy of this [ScanHistoryEntry]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ScanHistoryEntry copyWith({
    int? id,
    String? mode,
    String? text,
    String? languageCode,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ScanHistoryEntry',
      if (id != null) 'id': id,
      'mode': mode,
      'text': text,
      'languageCode': languageCode,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ScanHistoryEntry',
      if (id != null) 'id': id,
      'mode': mode,
      'text': text,
      'languageCode': languageCode,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ScanHistoryEntryImpl extends ScanHistoryEntry {
  _ScanHistoryEntryImpl({
    int? id,
    required String mode,
    required String text,
    required String languageCode,
    DateTime? createdAt,
  }) : super._(
         id: id,
         mode: mode,
         text: text,
         languageCode: languageCode,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [ScanHistoryEntry]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ScanHistoryEntry copyWith({
    Object? id = _Undefined,
    String? mode,
    String? text,
    String? languageCode,
    DateTime? createdAt,
  }) {
    return ScanHistoryEntry(
      id: id is int? ? id : this.id,
      mode: mode ?? this.mode,
      text: text ?? this.text,
      languageCode: languageCode ?? this.languageCode,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
