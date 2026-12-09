import 'package:flutter/material.dart';

import '../config/app_config.dart';
import '../l10n/app_localizations.dart';
import '../models/expense.dart';
import '../state/app_scopes.dart';
import '../state/expense_controller.dart';
import '../utils/formatters.dart';
import '../widgets/expense_card.dart';
import 'add_expense_screen.dart';
import 'detail_screen.dart';
import 'report_screen.dart';

/// Halaman 2: daftar pengeluaran + kartu ringkasan total.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const String routeName = '/home';

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final controller = ExpenseScope.of(context);
    final settings = SettingsScope.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          AppConfig.appBarTitle(l10n.appTitle),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: theme.appBarTheme.titleTextStyle?.copyWith(
            fontSize: 14.5,
            height: 1.2,
          ),
        ),
        actions: <Widget>[
          IconButton(
            tooltip: l10n.refresh,
            icon: const Icon(Icons.refresh_rounded),
            onPressed: controller.load,
          ),
          IconButton(
            tooltip: l10n.darkMode,
            icon: Icon(
              settings.isDark ? Icons.light_mode_outlined : Icons.dark_mode_outlined,
            ),
            onPressed: settings.toggleTheme,
          ),
          IconButton(
            tooltip: l10n.reportTitle,
            icon: const Icon(Icons.settings_outlined),
            onPressed: () =>
                Navigator.of(context).pushNamed(ReportScreen.routeName),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () =>
            Navigator.of(context).pushNamed(AddExpenseScreen.routeName),
        icon: const Icon(Icons.add),
        label: Text(l10n.addExpense),
      ),
      body: SafeArea(top: false, child: _buildBody(context, controller, l10n)),
    );
  }

  Widget _buildBody(
    BuildContext context,
    ExpenseController controller,
    AppLocalizations l10n,
  ) {
    final theme = Theme.of(context);

    if (controller.isLoading) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            const CircularProgressIndicator(),
            const SizedBox(height: 16),
            Text(l10n.loading, style: theme.textTheme.bodyMedium),
          ],
        ),
      );
    }

    if (controller.items.isEmpty && controller.error != null) {
      return ListView(
        padding: const EdgeInsets.all(24),
        children: <Widget>[
          const SizedBox(height: 60),
          Icon(Icons.wifi_off_rounded,
              size: 48, color: theme.colorScheme.error),
          const SizedBox(height: 12),
          Text(
            l10n.errorLoading,
            textAlign: TextAlign.center,
            style: theme.textTheme.titleMedium,
          ),
          const SizedBox(height: 6),
          Text(
            controller.error!,
            textAlign: TextAlign.center,
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 16),
          Center(
            child: FilledButton.tonal(
              onPressed: controller.load,
              child: Text(l10n.retry),
            ),
          ),
        ],
      );
    }

    return Column(
      children: <Widget>[
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 10, 16, 2),
          child: _SummaryCard(
            total: controller.total,
            count: controller.count,
            source: controller.source,
            l10n: l10n,
          ),
        ),
        Expanded(
          child: controller.items.isEmpty
              ? _buildEmptyState(context, l10n)
              : (AppConfig.useGrid
                  ? _buildGrid(context, controller)
                  : _buildList(context, controller)),
        ),
      ],
    );
  }

  Widget _buildEmptyState(BuildContext context, AppLocalizations l10n) {
    final theme = Theme.of(context);
    return ListView(
      padding: const EdgeInsets.fromLTRB(24, 40, 24, 120),
      children: <Widget>[
        Icon(Icons.receipt_long_outlined,
            size: 56, color: theme.colorScheme.onSurfaceVariant),
        const SizedBox(height: 12),
        Text(
          l10n.noData,
          textAlign: TextAlign.center,
          style: theme.textTheme.bodyMedium?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }

  Widget _buildGrid(BuildContext context, ExpenseController controller) {
    return GridView.builder(
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 96),
      itemCount: controller.items.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        childAspectRatio: 0.88,
      ),
      itemBuilder: (BuildContext context, int index) {
        final expense = controller.items[index];
        return ExpenseCard(
          expense: expense,
          grid: true,
          onTap: () => _openDetail(context, expense),
          onDelete: () => _confirmDelete(context, controller, expense),
        );
      },
    );
  }

  Widget _buildList(BuildContext context, ExpenseController controller) {
    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 96),
      itemCount: controller.items.length,
      separatorBuilder: (_, _) => const SizedBox(height: 10),
      itemBuilder: (BuildContext context, int index) {
        final expense = controller.items[index];
        return ExpenseCard(
          expense: expense,
          onTap: () => _openDetail(context, expense),
          onDelete: () => _confirmDelete(context, controller, expense),
        );
      },
    );
  }

  void _openDetail(BuildContext context, Expense expense) {
    Navigator.of(context)
        .pushNamed(DetailScreen.routeName, arguments: expense);
  }

  Future<void> _confirmDelete(
    BuildContext context,
    ExpenseController controller,
    Expense expense,
  ) async {
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (BuildContext dialogContext) => AlertDialog(
        title: Text(l10n.confirmDelete),
        content: Text(expense.title),
        actions: <Widget>[
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(l10n.no),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(l10n.yes),
          ),
        ],
      ),
    );

    if (confirmed != true) return;
    await controller.remove(expense.id);
    messenger.showSnackBar(SnackBar(content: Text(l10n.expenseDeleted)));
  }
}

class _SummaryCard extends StatelessWidget {
  const _SummaryCard({
    required this.total,
    required this.count,
    required this.source,
    required this.l10n,
  });

  final int total;
  final int count;
  final DataSource source;
  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final sourceLabel = switch (source) {
      DataSource.api => l10n.storageApi,
      DataSource.local => l10n.storageLocal,
      DataSource.none => '',
    };

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: <Color>[scheme.primary, scheme.tertiary],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            l10n.totalExpense,
            style: theme.textTheme.labelLarge?.copyWith(
              color: scheme.onPrimary.withValues(alpha: 0.85),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            formatRupiah(total),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.headlineMedium?.copyWith(
              color: scheme.onPrimary,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 10),
          Row(
            children: <Widget>[
              Icon(Icons.receipt_long_outlined,
                  size: 15, color: scheme.onPrimary.withValues(alpha: 0.9)),
              const SizedBox(width: 5),
              Text(
                '$count ${l10n.totalTransactions}',
                style: theme.textTheme.labelMedium?.copyWith(
                  color: scheme.onPrimary.withValues(alpha: 0.9),
                ),
              ),
            ],
          ),
          if (sourceLabel.isNotEmpty) ...<Widget>[
            const SizedBox(height: 6),
            Text(
              sourceLabel,
              style: theme.textTheme.labelSmall?.copyWith(
                fontSize: 10,
                color: scheme.onPrimary.withValues(alpha: 0.75),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
