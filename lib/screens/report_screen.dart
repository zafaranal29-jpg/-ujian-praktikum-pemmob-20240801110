import 'package:flutter/material.dart';

import '../config/app_config.dart';
import '../l10n/app_localizations.dart';
import '../state/app_scopes.dart';
import '../state/expense_controller.dart';
import '../utils/formatters.dart';

/// Halaman 5: laporan/statistik, bahasa ID/EN, tema, dan profil mahasiswa.
class ReportScreen extends StatelessWidget {
  const ReportScreen({super.key});

  static const String routeName = '/report';

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final expenses = ExpenseScope.of(context);
    final settings = SettingsScope.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          AppConfig.appBarTitle(l10n.reportTitle),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: theme.appBarTheme.titleTextStyle?.copyWith(
            fontSize: 14.5,
            height: 1.2,
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
        children: <Widget>[
          Text(
            l10n.statistics,
            style: theme.textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: <Widget>[
              Expanded(
                child: _StatTile(
                  icon: Icons.receipt_long_outlined,
                  label: l10n.totalTransactions,
                  value: '${expenses.count}',
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _StatTile(
                  icon: Icons.payments_outlined,
                  label: l10n.averageExpense,
                  value: formatRupiah(
                    ExpenseController.averageOf(expenses.items).round(),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Card(
            child: ListTile(
              leading: Icon(Icons.savings_outlined, color: scheme.primary),
              title: Text(l10n.totalExpense),
              trailing: Text(
                formatRupiah(expenses.total),
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                  color: scheme.primary,
                ),
              ),
            ),
          ),
          const SizedBox(height: 18),
          Text(
            l10n.language,
            style: theme.textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 8),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                children: <Widget>[
                  Icon(Icons.translate, color: scheme.primary),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      l10n.language,
                      style: theme.textTheme.bodyMedium,
                    ),
                  ),
                  SegmentedButton<String>(
                    showSelectedIcon: false,
                    segments: <ButtonSegment<String>>[
                      ButtonSegment<String>(
                        value: 'id',
                        label: Text(l10n.indonesian),
                      ),
                      ButtonSegment<String>(
                        value: 'en',
                        label: Text(l10n.english),
                      ),
                    ],
                    selected: <String>{settings.locale.languageCode},
                    onSelectionChanged: (Set<String> selection) {
                      settings.setLanguage(selection.first);
                    },
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            child: SwitchListTile(
              secondary: Icon(Icons.dark_mode_outlined, color: scheme.primary),
              title: Text(l10n.darkMode),
              subtitle: Text(settings.isDark ? l10n.darkMode : l10n.lightMode),
              value: settings.isDark,
              onChanged: settings.setDark,
            ),
          ),
          const SizedBox(height: 18),
          Text(
            l10n.studentProfile,
            style: theme.textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 8),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                children: <Widget>[
                  Row(
                    children: <Widget>[
                      CircleAvatar(
                        radius: 22,
                        backgroundColor: scheme.primaryContainer,
                        child: Text(
                          AppConfig.studentName.isEmpty
                              ? '?'
                              : AppConfig.studentName
                                  .split(' ')
                                  .where((String part) => part.isNotEmpty)
                                  .take(2)
                                  .map((String part) => part[0].toUpperCase())
                                  .join(),
                          style: theme.textTheme.titleMedium?.copyWith(
                            color: scheme.onPrimaryContainer,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Text(
                              AppConfig.studentName,
                              style: theme.textTheme.titleSmall?.copyWith(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            Text(
                              '${l10n.kelas} ${AppConfig.kelas}',
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: scheme.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const Divider(height: 24),
                  _ProfileRow(label: l10n.nim, value: AppConfig.nim),
                  _ProfileRow(label: l10n.kelas, value: AppConfig.kelas),
                  _ProfileRow(
                    label: l10n.categoryNim,
                    value: AppConfig.isGenap ? l10n.genap : l10n.ganjil,
                  ),
                  _ProfileRow(label: l10n.paketSoal, value: AppConfig.paket),
                  _ProfileRow(
                    label: l10n.storageLocal,
                    value: expenses.source == DataSource.api
                        ? l10n.storageApi
                        : l10n.storageLocal,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _StatTile extends StatelessWidget {
  const _StatTile({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Icon(icon, size: 18, color: theme.colorScheme.primary),
            const SizedBox(height: 8),
            Text(
              value,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.labelSmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ProfileRow extends StatelessWidget {
  const _ProfileRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          SizedBox(
            width: 110,
            child: Text(
              label,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: theme.textTheme.bodySmall?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
