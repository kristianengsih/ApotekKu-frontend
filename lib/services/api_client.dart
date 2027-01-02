import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;

import '../config/api_config.dart';
import 'session.dart';

/// Error dari server atau jaringan, dengan pesan yang siap ditampilkan.
class ApiException implements Exception {
  final String message;
  final int? statusCode;

  const ApiException(this.message, {this.statusCode});

  @override
  String toString() => message;
}

/// Pembungkus HTTP: menambahkan token, mengubah JSON, dan menerjemahkan
/// error server (`{"error": {"message": ...}}`) menjadi [ApiException].
class ApiClient {
  ApiClient._();

  static const Duration _timeout = Duration(seconds: 15);

  /// Dipanggil saat token ditolak server (kedaluwarsa); dipasang di main.dart.
  static void Function()? onUnauthorized;

  static Future<dynamic> get(
    String path, {
    Map<String, String>? query,
    bool silent401 = false,
  }) => _send('GET', path, query: query, silent401: silent401);

  static Future<dynamic> post(String path, {Object? body}) =>
      _send('POST', path, body: body);

  static Future<dynamic> put(String path, {Object? body}) =>
      _send('PUT', path, body: body);

  static Future<dynamic> delete(String path, {Object? body}) =>
      _send('DELETE', path, body: body);

  /// Server membungkus hasil dalam {"data": ...}; kategori mengirim langsung.
  static dynamic data(dynamic decoded) {
    if (decoded is Map && decoded.containsKey('data')) return decoded['data'];
    return decoded;
  }

  /// Cek apakah server di [baseUrl] hidup (endpoint /healthz).
  static Future<bool> ping(String baseUrl) async {
    try {
      final res = await http
          .get(Uri.parse('$baseUrl/healthz'))
          .timeout(const Duration(seconds: 8));
      return res.statusCode == 200;
    } catch (_) {
      return false;
    }
  }

  static Future<dynamic> _send(
    String method,
    String path, {
    Map<String, String>? query,
    Object? body,
    bool silent401 = false,
  }) async {
    var uri = Uri.parse('${ApiConfig.baseUrl}$path');
    if (query != null && query.isNotEmpty) {
      uri = uri.replace(queryParameters: query);
    }

    final sentToken = Session.token;
    final headers = <String, String>{'Accept': 'application/json'};
    if (body != null) headers['Content-Type'] = 'application/json';
    if (sentToken != null) headers['Authorization'] = 'Bearer $sentToken';

    final encoded = body == null ? null : jsonEncode(body);

    http.Response res;
    try {
      final Future<http.Response> pending;
      switch (method) {
        case 'POST':
          pending = http.post(uri, headers: headers, body: encoded);
          break;
        case 'PUT':
          pending = http.put(uri, headers: headers, body: encoded);
          break;
        case 'DELETE':
          pending = http.delete(uri, headers: headers, body: encoded);
          break;
        default:
          pending = http.get(uri, headers: headers);
      }
      res = await pending.timeout(_timeout);
    } on TimeoutException {
      throw ApiException(
        'Server tidak merespons. Periksa alamat server (${ApiConfig.baseUrl}).',
      );
    } catch (_) {
      throw ApiException(
        'Tidak dapat terhubung ke server (${ApiConfig.baseUrl}). '
        'Pastikan backend sudah berjalan dan alamatnya benar.',
      );
    }

    dynamic decoded;
    if (res.body.isNotEmpty) {
      try {
        decoded = jsonDecode(utf8.decode(res.bodyBytes));
      } catch (_) {
        decoded = null;
      }
    }

    if (res.statusCode >= 200 && res.statusCode < 300) return decoded;

    var message = 'Terjadi kesalahan (kode ${res.statusCode})';
    if (decoded is Map) {
      final err = decoded['error'];
      if (err is Map && err['message'] is String) {
        message = err['message'] as String;
      }
    }

    // Token kedaluwarsa/ditolak: hapus sesi dan arahkan ke halaman login.
    if (res.statusCode == 401 &&
        sentToken != null &&
        Session.token == sentToken &&
        !silent401) {
      await Session.clear();
      onUnauthorized?.call();
    }

    throw ApiException(message, statusCode: res.statusCode);
  }
}
