// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Personal Expense Tracker';

  @override
  String get appSubtitle => 'Mobile Programming Practicum Exam';

  @override
  String get startTracking => 'Start Tracking';

  @override
  String get totalExpense => 'Total Expense';

  @override
  String get addExpense => 'Add Expense';

  @override
  String get expenseName => 'Expense Name';

  @override
  String get amount => 'Amount';

  @override
  String get location => 'Location';

  @override
  String get darkMode => 'Dark Mode';

  @override
  String get enterExpenseName => 'Enter expense name';

  @override
  String get enterAmount => 'Enter amount';

  @override
  String get delete => 'Delete';

  @override
  String get save => 'Save';

  @override
  String get cancel => 'Cancel';

  @override
  String get yes => 'Yes';

  @override
  String get no => 'No';

  @override
  String get expenseList => 'Expense List';

  @override
  String get detailTitle => 'Expense Detail';

  @override
  String get coordinates => 'Coordinates';

  @override
  String get noLocation => 'No location point yet';

  @override
  String get simulationData => 'Simulated data';

  @override
  String get apiTitle => 'Original title from API';

  @override
  String get noData => 'No expenses yet. Tap the add button to record one.';

  @override
  String get retry => 'Retry';

  @override
  String get refresh => 'Refresh';

  @override
  String get loading => 'Loading data...';

  @override
  String get errorLoading => 'Failed to load data';

  @override
  String get getLocation => 'Get My Location';

  @override
  String get locating => 'Getting location...';

  @override
  String get locationFallback =>
      'Location permission denied — using campus coordinates.';

  @override
  String get locationReady => 'Location captured';

  @override
  String get requiredField => 'Required';

  @override
  String get invalidAmount => 'Amount must be a number greater than 0';

  @override
  String get expenseAdded => 'Expense added successfully';

  @override
  String get expenseDeleted => 'Expense deleted';

  @override
  String get confirmDelete => 'Delete this expense?';

  @override
  String get reportTitle => 'Report & Settings';

  @override
  String get statistics => 'Summary';

  @override
  String get totalTransactions => 'Transactions';

  @override
  String get averageExpense => 'Average Expense';

  @override
  String get highestExpense => 'Highest Expense';

  @override
  String get language => 'Language';

  @override
  String get indonesian => 'Indonesian';

  @override
  String get english => 'English';

  @override
  String get theme => 'Theme';

  @override
  String get lightMode => 'Light Mode';

  @override
  String get studentProfile => 'Student Profile';

  @override
  String get studentName => 'Name';

  @override
  String get nim => 'Student ID (NIM)';

  @override
  String get kelas => 'Class';

  @override
  String get paketSoal => 'Exam Package';

  @override
  String get categoryNim => 'NIM Category';

  @override
  String get genap => 'Even';

  @override
  String get ganjil => 'Odd';

  @override
  String get storageLocal => 'Saved locally (expenses.json)';

  @override
  String get storageApi => 'Initial data from REST API';

  @override
  String nimNote(String nim) {
    return 'Following the even-NIM rule, NIM $nim is automatically included in the POST title.';
  }
}
