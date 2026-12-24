import 'dart:async';

import 'package:lifelens_client/lifelens_client.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';
import 'package:serverpod_flutter/serverpod_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _serverUrlOverrideKey = 'server_url_override';

final serverUrl = getServerUrl();

late Client client;
String _activeServerUrl = 'http://localhost:8080/';

String get currentServerUrl => _activeServerUrl;

Future<void> initializeClient() async {
  String resolved = await serverUrl;
  try {
    final prefs = await SharedPreferences.getInstance();
    final override = prefs.getString(_serverUrlOverrideKey)?.trim();
    if (override != null && override.isNotEmpty) {
      resolved = override;
    }
  } catch (_) {}

  await _setupClient(resolved);
}

Future<void> reinitializeClient(String? overrideUrl) async {
  final trimmed = overrideUrl?.trim() ?? '';
  try {
    final prefs = await SharedPreferences.getInstance();
    if (trimmed.isEmpty) {
      await prefs.remove(_serverUrlOverrideKey);
    } else {
      await prefs.setString(_serverUrlOverrideKey, trimmed);
    }
  } catch (_) {}

  final resolved = trimmed.isNotEmpty ? trimmed : await serverUrl;
  await _setupClient(resolved);
}

Future<void> _setupClient(String url) async {
  final normalized = url.endsWith('/') ? url : '$url/';
  _activeServerUrl = normalized;
  client = Client(normalized)
    ..connectivityMonitor = FlutterConnectivityMonitor()
    ..authSessionManager = FlutterAuthSessionManager();
  unawaited(client.auth.initialize());
}
