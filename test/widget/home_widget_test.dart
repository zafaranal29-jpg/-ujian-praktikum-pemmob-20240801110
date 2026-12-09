import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ujian_praktikum/config/app_config.dart';
import 'package:ujian_praktikum/main.dart';
import 'package:ujian_praktikum/models/expense.dart';
import 'package:ujian_praktikum/state/expense_controller.dart';

void main() {
  testWidgets('Splash menampilkan identitas NIM mahasiswa', (tester) async {
    final controller = ExpenseController(
      initialItems: const <Expense>[
        Expense(id: 1, title: 'Makan siang', amount: 25000),
      ],
    );

    await tester.pumpWidget(ExpenseApp(expenses: controller));
    await tester.pumpAndSettle();

    expect(find.text(AppConfig.nim), findsOneWidget);
    expect(find.text(AppConfig.studentName), findsOneWidget);
    expect(find.text('Mulai Mencatat'), findsOneWidget);
  });

  testWidgets('Halaman utama menampilkan AppBar berisi NIM & Total Pengeluaran',
      (tester) async {
    final controller = ExpenseController(
      initialItems: const <Expense>[
        Expense(id: 1, title: 'Makan siang', amount: 25000),
        Expense(id: 2, title: 'Transport', amount: 15000),
      ],
    );

    await tester.pumpWidget(ExpenseApp(expenses: controller));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Mulai Mencatat'));
    await tester.pumpAndSettle();

    // Judul AppBar wajib memuat NIM.
    expect(find.textContaining(AppConfig.nim), findsWidgets);
    // Label ringkasan wajib ada.
    expect(find.text('Total Pengeluaran'), findsOneWidget);
    expect(find.text('2 Jumlah Transaksi'), findsOneWidget);
    expect(find.textContaining('40.000'), findsWidgets);
    // Tombol tambah pengeluaran tersedia.
    expect(
      find.widgetWithText(FloatingActionButton, 'Tambah Pengeluaran'),
      findsOneWidget,
    );
  });

  testWidgets('Tombol tambah membuka form dengan validasi kosong',
      (tester) async {
    final controller = ExpenseController(
      initialItems: const <Expense>[
        Expense(id: 1, title: 'Makan siang', amount: 25000),
      ],
    );

    await tester.pumpWidget(ExpenseApp(expenses: controller));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Mulai Mencatat'));
    await tester.pumpAndSettle();

    await tester.tap(find.byType(FloatingActionButton));
    await tester.pumpAndSettle();

    expect(find.text('Nama Pengeluaran'), findsOneWidget);
    expect(find.text('Nominal'), findsOneWidget);

    // Simpan tanpa mengisi -> validasi muncul, data tidak bertambah.
    await tester.tap(find.widgetWithText(FilledButton, 'Simpan'));
    await tester.pumpAndSettle();

    expect(find.text('Wajib diisi'), findsWidgets);
    expect(controller.count, 1);
  });
}
