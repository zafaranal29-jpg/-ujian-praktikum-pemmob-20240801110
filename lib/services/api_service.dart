import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;

import '../config/app_config.dart';
import '../models/expense.dart';

class ApiException implements Exception {
  ApiException(this.message);

  final String message;

  @override
  String toString() => message;
}

/// Integrasi REST API jsonplaceholder (GET / POST / DELETE).
class ApiService {
  ApiService({
    http.Client? client,
    this.timeout = const Duration(seconds: 15),
  }) : _client = client ?? http.Client();

  static const String baseUrl = 'https://jsonplaceholder.typicode.com';
  static const String postsEndpoint = '$baseUrl/posts';

  final http.Client _client;
  final Duration timeout;

  /// GET 5 pengeluaran awal.
  Future<List<Expense>> fetchExpenses({int limit = 5}) async {
    final uri = Uri.parse('$postsEndpoint?_limit=$limit');
    final http.Response response;
    try {
      response = await _client.get(uri).timeout(timeout);
    } catch (error) {
      throw ApiException('GET $uri gagal: $error');
    }
    if (response.statusCode != 200) {
      throw ApiException('GET ${response.statusCode} dari $uri');
    }

    final Object? decoded = jsonDecode(response.body);
    if (decoded is! List) {
      throw ApiException('Format respons API tidak valid');
    }

    return decoded
        .whereType<Map<dynamic, dynamic>>()
        .map((item) => Expense.fromJson(<String, dynamic>{
              ...Map<String, dynamic>.from(item),
              // Penanda data simulasi (nominal dari API tidak tersedia).
              'isSample': true,
            }))
        .toList(growable: false);
  }

  /// Payload POST: NIM Genap -> NIM disisipkan pada judul,
  /// NIM Ganjil -> NIM disisipkan pada catatan (note).
  Map<String, dynamic> buildPayload({
    required String title,
    required int amount,
    required double latitude,
    required double longitude,
  }) {
    final payload = <String, dynamic>{
      'title': AppConfig.isGenap ? '$title [NIM ${AppConfig.nim}]' : title,
      'amount': amount,
      'latitude': latitude,
      'longitude': longitude,
      'userId': 1,
    };
    if (AppConfig.isGanjil) {
      payload['note'] = 'Dicatat oleh ${AppConfig.nim}';
    }
    return payload;
  }

  /// POST pengeluaran baru, mengembalikan objek dengan id dari server.
  Future<Expense> createExpense(Expense draft) async {
    final payload = buildPayload(
      title: draft.title,
      amount: draft.amount,
      latitude: draft.latitude,
      longitude: draft.longitude,
    );

    final http.Response response;
    try {
      response = await _client
          .post(
            Uri.parse(postsEndpoint),
            headers: const <String, String>{
              'Content-Type': 'application/json; charset=UTF-8',
            },
            body: jsonEncode(payload),
          )
          .timeout(timeout);
    } catch (error) {
      throw ApiException('POST gagal: $error');
    }

    if (response.statusCode != 201 && response.statusCode != 200) {
      throw ApiException('POST ${response.statusCode} dari $postsEndpoint');
    }

    final Object? decoded = jsonDecode(response.body);
    final body = decoded is Map
        ? Map<String, dynamic>.from(decoded)
        : <String, dynamic>{};

    return draft.copyWith(
      id: int.tryParse('${body['id']}') ?? draft.id,
      title: draft.title,
      latitude: draft.latitude,
      longitude: draft.longitude,
      isSample: false,
    );
  }

  /// DELETE pengeluaran berdasarkan id.
  Future<void> deleteExpense(int id) async {
    final uri = Uri.parse('$postsEndpoint/$id');
    final http.Response response;
    try {
      response = await _client.delete(uri).timeout(timeout);
    } catch (error) {
      throw ApiException('DELETE gagal: $error');
    }
    if (response.statusCode != 200 && response.statusCode != 204) {
      throw ApiException('DELETE ${response.statusCode} dari $uri');
    }
  }
}
