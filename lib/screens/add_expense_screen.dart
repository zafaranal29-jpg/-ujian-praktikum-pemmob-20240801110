import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../config/app_config.dart';
import '../l10n/app_localizations.dart';
import '../services/location_service.dart';
import '../state/app_scopes.dart';
import '../utils/formatters.dart';

/// Halaman 3: form tambah pengeluaran + LBS.
class AddExpenseScreen extends StatefulWidget {
  const AddExpenseScreen({super.key, this.locationService});

  static const String routeName = '/add';

  final LocationService? locationService;

  @override
  State<AddExpenseScreen> createState() => _AddExpenseScreenState();
}

class _AddExpenseScreenState extends State<AddExpenseScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _amountController = TextEditingController();

  late final LocationService _locationService =
      widget.locationService ?? const LocationService();

  LocationResult? _location;
  bool _locating = false;
  bool _saving = false;

  @override
  void dispose() {
    _titleController.dispose();
    _amountController.dispose();
    super.dispose();
  }

  Future<void> _pickLocation() async {
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);

    setState(() => _locating = true);
    final result = await _locationService.currentLocation();
    if (!mounted) return;

    setState(() {
      _location = result;
      _locating = false;
    });
    messenger.showSnackBar(
      SnackBar(
        content: Text(result.isFallback ? l10n.locationFallback : l10n.locationReady),
      ),
    );
  }

  Future<void> _save() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    final l10n = AppLocalizations.of(context);
    final controller = ExpenseScope.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final navigator = Navigator.of(context);
    final amount = int.parse(_amountController.text.trim());
    final location = _location;

    setState(() => _saving = true);
    try {
      await controller.add(
        title: _titleController.text,
        amount: amount,
        latitude: location?.latitude ?? 0.0,
        longitude: location?.longitude ?? 0.0,
      );
      if (!mounted) return;
      messenger.showSnackBar(SnackBar(content: Text(l10n.expenseAdded)));
      navigator.pop();
    } catch (error) {
      if (!mounted) return;
      setState(() => _saving = false);
      messenger.showSnackBar(SnackBar(content: Text('$error')));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          AppConfig.appBarTitle(l10n.addExpense),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: theme.appBarTheme.titleTextStyle?.copyWith(
            fontSize: 14.5,
            height: 1.2,
          ),
        ),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
          children: <Widget>[
            Card(
              color: theme.colorScheme.secondaryContainer,
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Icon(
                      Icons.info_outline,
                      size: 18,
                      color: theme.colorScheme.onSecondaryContainer,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        l10n.nimNote(AppConfig.nim),
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.onSecondaryContainer,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _titleController,
              textInputAction: TextInputAction.next,
              textCapitalization: TextCapitalization.sentences,
              decoration: InputDecoration(
                labelText: l10n.expenseName,
                hintText: l10n.enterExpenseName,
                prefixIcon: const Icon(Icons.edit_note_outlined),
              ),
              validator: (String? value) =>
                  (value == null || value.trim().isEmpty)
                      ? l10n.requiredField
                      : null,
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _amountController,
              keyboardType: TextInputType.number,
              inputFormatters: <TextInputFormatter>[
                FilteringTextInputFormatter.digitsOnly,
              ],
              decoration: InputDecoration(
                labelText: l10n.amount,
                hintText: l10n.enterAmount,
                prefixIcon: const Icon(Icons.payments_outlined),
                prefixText: 'Rp ',
              ),
              validator: (String? value) {
                final text = value?.trim() ?? '';
                if (text.isEmpty) return l10n.requiredField;
                final parsed = int.tryParse(text);
                if (parsed == null || parsed <= 0) return l10n.invalidAmount;
                return null;
              },
            ),
            const SizedBox(height: 20),
            Text(
              l10n.location,
              style: theme.textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 8),
            _LocationPanel(
              location: _location,
              isLocating: _locating,
              onPressed: _locating ? null : _pickLocation,
              l10n: l10n,
            ),
            const SizedBox(height: 24),
            FilledButton.icon(
              onPressed: _saving ? null : _save,
              icon: _saving
                  ? const SizedBox(
                      width: 16,
                      height: 16,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.save_outlined),
              label: Text(_saving ? l10n.loading : l10n.save),
            ),
          ],
        ),
      ),
    );
  }
}

class _LocationPanel extends StatelessWidget {
  const _LocationPanel({
    required this.location,
    required this.isLocating,
    required this.onPressed,
    required this.l10n,
  });

  final LocationResult? location;
  final bool isLocating;
  final VoidCallback? onPressed;
  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final hasLocation = location != null;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Row(
              children: <Widget>[
                Icon(Icons.my_location_outlined, color: scheme.primary),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    isLocating
                        ? l10n.locating
                        : hasLocation
                            ? l10n.locationReady
                            : l10n.noLocation,
                    style: theme.textTheme.bodyMedium,
                  ),
                ),
              ],
            ),
            if (hasLocation) ...<Widget>[
              const SizedBox(height: 8),
              Text(
                '${l10n.coordinates}: '
                '${formatCoordinate(location!.latitude)}, '
                '${formatCoordinate(location!.longitude)}',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: scheme.onSurfaceVariant,
                ),
              ),
              if (location!.isFallback) ...<Widget>[
                const SizedBox(height: 4),
                Text(
                  l10n.locationFallback,
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: scheme.error,
                  ),
                ),
              ],
            ],
            const SizedBox(height: 10),
            OutlinedButton.icon(
              onPressed: onPressed,
              icon: isLocating
                  ? const SizedBox(
                      width: 14,
                      height: 14,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.place_outlined, size: 18),
              label: Text(l10n.getLocation),
            ),
          ],
        ),
      ),
    );
  }
}
