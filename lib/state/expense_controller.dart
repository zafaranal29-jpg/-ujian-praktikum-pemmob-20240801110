import 'dart:convert';

import 'package:flutter/foundation.dart';

import '../models/expense.dart';
import '../services/api_service.dart';
import '../services/json_file_store.dart';

enum DataSource { none, api, local }

/// Sumber data tunggal untuk daftar pengeluaran.
///
/// Alur sinkronisasi (sesuai soal): saat aplikasi dibuka muat data tersimpan
/// lebih dulu; bila masih kosong ambil 5 data awal dari API lalu simpan.
class ExpenseController extends ChangeNotifier {
  ExpenseController({
    ApiService? api,
    JsonFileStore? store,
    List<Expense>? initialItems,
  })  : _api = api ?? ApiService(),
        _store = store ?? const JsonFileStore(),
        _items = initialItems ?? const <Expense>[],
        _isLoading = initialItems == null;

  final ApiService _api;
  final JsonFileStore _store;

  List<Expense> _items;
  bool _isLoading;
  String? _error;
  DataSource _source = DataSource.none;

  List<Expense> get items => List<Expense>.unmodifiable(_items);
  bool get isLoading => _isLoading;
  String? get error => _error;
  DataSource get source => _source;
  int get count => _items.length;

  int get total => totalOf(_items);

  /// Total seluruh nominal.
  static int totalOf(Iterable<Expense> items) =>
      items.fold<int>(0, (sum, item) => sum + item.amount);

  /// Rata-rata nominal (0 bila daftar kosong).
  static double averageOf(Iterable<Expense> items) {
    final list = items.toList(growable: false);
    if (list.isEmpty) return 0;
    return totalOf(list) / list.length;
  }

  /// Nominal terbesar (0 bila daftar kosong).
  static int highestOf(Iterable<Expense> items) {
    var highest = 0;
    for (final item in items) {
      if (item.amount > highest) highest = item.amount;
    }
    return highest;
  }

  /// Muat dari penyimpanan lokal, atau API bila lokal masih kosong.
  Future<void> load() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final cached = await _readCache();
      if (cached.isNotEmpty) {
        _items = cached;
        _source = DataSource.local;
      } else {
        final remote = await _api.fetchExpenses();
        _items = remote;
        _source = DataSource.api;
        await _persist();
      }
    } catch (error) {
      _error = error.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Tambah pengeluaran: POST ke REST API lalu simpan ke JSON lokal.
  Future<Expense> add({
    required String title,
    required int amount,
    double latitude = 0.0,
    double longitude = 0.0,
  }) async {
    final draft = Expense(
      id: _nextId(),
      title: title.trim(),
      amount: amount,
      latitude: latitude,
      longitude: longitude,
    );

    Expense created = draft;
    try {
      created = await _api.createExpense(draft);
    } catch (_) {
      // Offline / API gagal: data tetap disimpan lokal memakai id sementara.
    }

    _items = <Expense>[..._items, created];
    await _persist();
    notifyListeners();
    return created;
  }

  /// Hapus pengeluaran: hapus lokal + kirim DELETE ke REST API.
  Future<void> remove(int id) async {
    _items = _items.where((item) => item.id != id).toList(growable: false);
    await _persist();
    notifyListeners();

    try {
      await _api.deleteExpense(id);
    } catch (_) {
      // Data lokal sudah terhapus; kegagalan API tidak perlu memblokir UI.
    }
  }

  Future<List<Expense>> _readCache() async {
    final raw = await _store.read();
    if (raw == null || raw.trim().isEmpty) return const <Expense>[];
    try {
      final decoded = jsonDecode(raw);
      if (decoded is! List) return const <Expense>[];
      return decoded
          .whereType<Map<dynamic, dynamic>>()
          .map((item) => Expense.fromJson(Map<String, dynamic>.from(item)))
          .toList(growable: false);
    } catch (_) {
      return const <Expense>[];
    }
  }

  Future<void> _persist() async {
    final payload = jsonEncode(
      _items.map((item) => item.toJson()).toList(growable: false),
    );
    await _store.write(payload);
  }

  int _nextId() {
    var maxId = 0;
    for (final item in _items) {
      if (item.id > maxId) maxId = item.id;
    }
    return maxId + 1;
  }
}
