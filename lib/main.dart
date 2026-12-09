import 'package:flutter/material.dart';

import 'l10n/app_localizations.dart';
import 'models/expense.dart';
import 'screens/add_expense_screen.dart';
import 'screens/detail_screen.dart';
import 'screens/home_screen.dart';
import 'screens/report_screen.dart';
import 'screens/splash_screen.dart';
import 'state/app_scopes.dart';
import 'state/expense_controller.dart';
import 'state/settings_controller.dart';
import 'theme/app_theme.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const ExpenseApp());
}

/// Ujian Praktikum Pemrograman Mobile - Paket 2 (Personal Expense Tracker).
class ExpenseApp extends StatefulWidget {
  const ExpenseApp({super.key, this.expenses, this.settings});

  final ExpenseController? expenses;
  final SettingsController? settings;

  @override
  State<ExpenseApp> createState() => _ExpenseAppState();
}

class _ExpenseAppState extends State<ExpenseApp> {
  late final ExpenseController _expenses;
  late final SettingsController _settings;

  @override
  void initState() {
    super.initState();
    _expenses = widget.expenses ?? ExpenseController();
    _settings = widget.settings ?? SettingsController();
    if (widget.expenses == null) {
      _expenses.load();
    }
  }

  @override
  void dispose() {
    if (widget.expenses == null) _expenses.dispose();
    if (widget.settings == null) _settings.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _settings,
      builder: (BuildContext context, Widget? child) {
        return ExpenseScope(
          controller: _expenses,
          child: SettingsScope(
            controller: _settings,
            child: MaterialApp(
              debugShowCheckedModeBanner: false,
              onGenerateTitle: (BuildContext context) =>
                  AppLocalizations.of(context).appTitle,
              theme: AppTheme.light(),
              darkTheme: AppTheme.dark(),
              themeMode: _settings.themeMode,
              locale: _settings.locale,
              supportedLocales: AppLocalizations.supportedLocales,
              localizationsDelegates: AppLocalizations.localizationsDelegates,
              initialRoute: SplashScreen.routeName,
              routes: <String, WidgetBuilder>{
                SplashScreen.routeName: (_) => const SplashScreen(),
                HomeScreen.routeName: (_) => const HomeScreen(),
                AddExpenseScreen.routeName: (_) => const AddExpenseScreen(),
                ReportScreen.routeName: (_) => const ReportScreen(),
              },
              onGenerateRoute: (RouteSettings settings) {
                if (settings.name == DetailScreen.routeName) {
                  final Object? arguments = settings.arguments;
                  if (arguments is Expense) {
                    return MaterialPageRoute<void>(
                      builder: (_) => DetailScreen(expense: arguments),
                      settings: settings,
                    );
                  }
                }
                return null;
              },
            ),
          ),
        );
      },
    );
  }
}
