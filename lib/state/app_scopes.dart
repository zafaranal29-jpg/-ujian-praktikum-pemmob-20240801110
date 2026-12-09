import 'package:flutter/widgets.dart';

import 'expense_controller.dart';
import 'settings_controller.dart';

/// Menyediakan [ExpenseController] ke seluruh widget tree.
class ExpenseScope extends InheritedNotifier<ExpenseController> {
  const ExpenseScope({
    super.key,
    required ExpenseController controller,
    required super.child,
  }) : super(notifier: controller);

  static ExpenseController of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<ExpenseScope>();
    assert(scope != null, 'ExpenseScope tidak ditemukan di atas widget ini.');
    return scope!.notifier!;
  }
}

/// Menyediakan [SettingsController] (tema & bahasa) ke seluruh widget tree.
class SettingsScope extends InheritedNotifier<SettingsController> {
  const SettingsScope({
    super.key,
    required SettingsController controller,
    required super.child,
  }) : super(notifier: controller);

  static SettingsController of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<SettingsScope>();
    assert(scope != null, 'SettingsScope tidak ditemukan di atas widget ini.');
    return scope!.notifier!;
  }
}
