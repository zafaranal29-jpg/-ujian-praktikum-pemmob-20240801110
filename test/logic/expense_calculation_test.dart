import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:ujian_praktikum/models/expense.dart';
import 'package:ujian_praktikum/services/api_service.dart';
import 'package:ujian_praktikum/services/json_file_store.dart';
import 'package:ujian_praktikum/state/expense_controller.dart';

class _MemoryStore extends JsonFileStore {
  _MemoryStore();

  String? content;

  @override
  Future<String?> read() async => content;

  @override
  Future<void> write(String value) async {
    content = value;
  }
}

void main() {
  group('Perhitungan total pengeluaran', () {
    test('totalOf menjumlahkan seluruh nominal', () {
      const items = <Expense>[
        Expense(id: 1, title: 'Makan siang', amount: 25000),
        Expense(id: 2, title: 'Transport', amount: 15000),
        Expense(id: 3, title: 'Kopi', amount: 10000),
      ];

      expect(ExpenseController.totalOf(items), 50000);
      expect(ExpenseController.averageOf(items), 50000 / 3);
      expect(ExpenseController.highestOf(items), 25000);
    });

    test('total & rata-rata bernilai 0 untuk daftar kosong', () {
      expect(ExpenseController.totalOf(const <Expense>[]), 0);
      expect(ExpenseController.averageOf(const <Expense>[]), 0.0);
      expect(ExpenseController.highestOf(const <Expense>[]), 0);
    });

    test('total bertambah saat item ditambah dan berkurang saat dihapus',
        () async {
      final List<String> methods = <String>[];
      final store = _MemoryStore();
      final controller = ExpenseController(
        initialItems: const <Expense>[
          Expense(id: 1, title: 'Makan siang', amount: 25000),
        ],
        store: store,
        api: ApiService(
          client: MockClient((http.Request request) async {
            methods.add(request.method);
            if (request.method == 'POST') {
              return http.Response(
                jsonEncode(<String, dynamic>{'id': 101}),
                201,
                headers: <String, String>{'content-type': 'application/json'},
              );
            }
            return http.Response('{}', 200);
          }),
        ),
      );

      expect(controller.total, 25000);

      await controller.add(title: 'Transport', amount: 15000);
      expect(controller.count, 2);
      expect(controller.total, 40000);
      expect(methods, contains('POST'));
      expect(store.content, contains('Transport'));

      await controller.remove(1);
      expect(controller.count, 1);
      expect(controller.total, 15000);
      expect(methods, contains('DELETE'));
    });

    test('data tersimpan dibaca ulang dari store lokal', () async {
      final store = _MemoryStore();
      store.content = jsonEncode(<Map<String, dynamic>>[
        <String, dynamic>{
          'id': 5,
          'title': 'Buku',
          'amount': 75000,
          'latitude': -6.17,
          'longitude': 106.78,
        },
      ]);

      final controller = ExpenseController(store: store);
      await controller.load();

      expect(controller.items, hasLength(1));
      expect(controller.items.first.title, 'Buku');
      expect(controller.total, 75000);
      expect(controller.source, DataSource.local);
    });
  });
}
