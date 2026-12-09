import 'package:flutter_test/flutter_test.dart';
import 'package:ujian_praktikum/config/app_config.dart';
import 'package:ujian_praktikum/models/expense.dart';
import 'package:ujian_praktikum/services/api_service.dart';

void main() {
  group('Expense.fromJson', () {
    test('memetakan data API jsonplaceholder & menerapkan nominal simulasi',
        () {
      final expense = Expense.fromJson(<String, dynamic>{
        'userId': 1,
        'id': 3,
        'title': 'Makan siang di kantin',
        'body': 'contoh deskripsi dari API',
      });

      expect(expense.id, 3);
      expect(expense.title, 'Makan siang di kantin');
      // API tidak punya nominal -> simulasi amount = id * 10000.
      expect(expense.amount, 30000);
      // Koordinat default sesuai ketentuan soal.
      expect(expense.latitude, 0.0);
      expect(expense.longitude, 0.0);
    });

    test('memakai amount, latitude, dan longitude bila tersedia', () {
      final expense = Expense.fromJson(<String, dynamic>{
        'id': 7,
        'title': 'Bensin',
        'amount': 50000,
        'latitude': -6.1754,
        'longitude': 106.8272,
      });

      expect(expense.amount, 50000);
      expect(expense.latitude, -6.1754);
      expect(expense.longitude, 106.8272);
      expect(expense.hasLocation, isTrue);
    });

    test('aman terhadap field kosong / tipe string', () {
      final expense = Expense.fromJson(<String, dynamic>{
        'id': '9',
        'title': '  Parkir  ',
        'amount': '12000',
        'latitude': '-6.2',
        'longitude': '106.8',
      });

      expect(expense.id, 9);
      expect(expense.title, 'Parkir');
      expect(expense.amount, 12000);
      expect(expense.latitude, -6.2);
      expect(expense.longitude, 106.8);
    });

    test('toJson -> fromJson konsisten (round trip)', () {
      const original = Expense(
        id: 4,
        title: 'Kopi',
        amount: 18000,
        latitude: -6.2226,
        longitude: 106.989,
        isSample: true,
      );

      final restored = Expense.fromJson(original.toJson());

      expect(restored.id, original.id);
      expect(restored.title, original.title);
      expect(restored.amount, original.amount);
      expect(restored.latitude, original.latitude);
      expect(restored.longitude, original.longitude);
      expect(restored.isSample, isTrue);
    });
  });

  group('ApiService.buildPayload', () {
    test('NIM Genap: NIM disertakan pada judul data POST', () {
      final payload = ApiService().buildPayload(
        title: 'Makan siang',
        amount: 25000,
        latitude: -6.1754,
        longitude: 106.8272,
      );

      expect(AppConfig.isGenap, isTrue,
          reason: 'NIM $AppConfig.nim berakhiran genap');
      expect(payload['title'], contains(AppConfig.nim));
      expect(payload['amount'], 25000);
      expect(payload['latitude'], -6.1754);
      expect(payload['longitude'], 106.8272);
      expect(payload['userId'], 1);
    });

    test('format judul AppBar mengikuti kategori NIM', () {
      final title = AppConfig.appBarTitle('Pelacak Pengeluaran Pribadi');
      if (AppConfig.isGenap) {
        expect(title, endsWith(' - ${AppConfig.nim}'));
      } else {
        expect(title, startsWith('${AppConfig.nim} - '));
      }
    });
  });
}
