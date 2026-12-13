// CashWise AI v2 — international localization.
//
// Custom localization system with no extra packages. Every user-facing
// string is translated into each locale's own script only: no mixed
// language strings, no Roman Urdu, no Roman English.
//
// Expense categories are stored internally as English keys
// ('Food', 'Transport', ...) and only DISPLAYED in the current locale.

/// One supported language profile.
class AppLocale {
  final String code;
  final String nativeName;
  final String currencySymbol;
  final double defaultBudget;
  final bool isRtl;
  final Map<String, String> strings;
  final Map<String, String> categoryNames;

  const AppLocale({
    required this.code,
    required this.nativeName,
    required this.currencySymbol,
    required this.defaultBudget,
    required this.isRtl,
    required this.strings,
    required this.categoryNames,
  });

  String _get(String key) => strings[key] ?? key;

  String get spentThisMonth => _get('spentThisMonth');
  String get budget => _get('budget');
  String get remaining => _get('remaining');
  String get overspendAlert => _get('overspendAlert');
  String get warningAlert => _get('warningAlert');
  String get noExpenses => _get('noExpenses');
  String get tapToAdd => _get('tapToAdd');
  String get addExpense => _get('addExpense');
  String get whatDidYouSpend => _get('whatDidYouSpend');
  String get amount => _get('amount');
  String get category => _get('category');
  String get saveExpense => _get('saveExpense');
  String get editMonthlyBudget => _get('editMonthlyBudget');
  String get monthlyBudget => _get('monthlyBudget');
  String get saveBudget => _get('saveBudget');
  String get enterTitleValidAmount => _get('enterTitleValidAmount');
  String get enterValidBudget => _get('enterValidBudget');
  String get language => _get('language');
  String get spendingByCategory => _get('spendingByCategory');
  String get cashFlowPrediction => _get('cashFlowPrediction');
  String get projectedMonthEnd => _get('projectedMonthEnd');
  String get dailyAverage => _get('dailyAverage');
  String get budgetRunsOut => _get('budgetRunsOut');
  String get onTrack => _get('onTrack');
  String get willRunOut => _get('willRunOut');
  String get noExpensesPrediction => _get('noExpensesPrediction');
  String get editExpense => _get('editExpense');
  String get searchExpenses => _get('searchExpenses');
  String get searchHint => _get('searchHint');
  String get allCategories => _get('allCategories');
  String get updateExpense => _get('updateExpense');
  String get noMatchingExpenses => _get('noMatchingExpenses');
  String showingExpenses(int shown, int total) => _get('showingExpenses')
      .replaceAll('{shown}', '$shown')
      .replaceAll('{total}', '$total');
  String get shareFilteredList => _get('shareFilteredList');
  String get topCategory => _get('topCategory');
  String get home => _get('home');
  String get darkMode => _get('darkMode');
  String get about => _get('about');
  String get aboutText => _get('aboutText');
  String get sortBy => _get('sortBy');
  String get newestFirst => _get('newestFirst');
  String get oldestFirst => _get('oldestFirst');
  String get highestAmount => _get('highestAmount');
  String get lowestAmount => _get('lowestAmount');
  String get clearAllData => _get('clearAllData');
  String get clearAllConfirm => _get('clearAllConfirm');
  String get cancel => _get('cancel');
  String get delete => _get('delete');
  String get login => _get('login');
  String get register => _get('register');
  String get emailAddress => _get('emailAddress');
  String get password => _get('password');
  String get fullName => _get('fullName');
  String get createAccount => _get('createAccount');
  String get alreadyHaveAccount => _get('alreadyHaveAccount');
  String get dontHaveAccount => _get('dontHaveAccount');
  String get invalidCredentials => _get('invalidCredentials');
  String get fillAllFields => _get('fillAllFields');
  String get logout => _get('logout');
  String get passwordRequirements => _get('passwordRequirements');
  String get invalidEmail => _get('invalidEmail');

  /// "The provider 'l.com' is not a recognised provider."
  String unknownProvider(String domain) =>
      _get('unknownProvider').replaceFirst('{d}', domain);

  String get addReceivable => _get('addReceivable');
  String get addPayable => _get('addPayable');
  String get passwordTooShort => _get('passwordTooShort');
  String get passwordNeedsUppercase => _get('passwordNeedsUppercase');
  String get passwordNeedsNumber => _get('passwordNeedsNumber');
  String get passwordNeedsSpecial => _get('passwordNeedsSpecial');
  String get passwordNeedsLowercase => _get('passwordNeedsLowercase');
  String get confirmPassword => _get('confirmPassword');
  String get confirmPasswordRequired => _get('confirmPasswordRequired');
  String get passwordsDoNotMatch => _get('passwordsDoNotMatch');
  String get deleteExpenseConfirm => _get('deleteExpenseConfirm');
  String get statistics => _get('statistics');
  String get welcomeTitle => _get('welcomeTitle');
  String get welcomeSubtitle => _get('welcomeSubtitle');
  String get viewDetails => _get('viewDetails');
  String get emailMissingProvider => _get('emailMissingProvider');
  String get chooseBudget => _get('chooseBudget');
  String get customAmount => _get('customAmount');
  String get setMonthlyBudget => _get('setMonthlyBudget');
  String get expenses => _get('expenses');
  String get aiPredictor => _get('aiPredictor');
  String get summary => _get('summary');
  String get udhar => _get('udhar');
  String get lent => _get('lent');
  String get borrowed => _get('borrowed');
  String get personName => _get('personName');
  String get youLent => _get('youLent');
  String get youBorrowed => _get('youBorrowed');
  String get addUdhar => _get('addUdhar');
  String get settled => _get('settled');
  String get noUdharEntries => _get('noUdharEntries');
  String get note => _get('note');
  String get moneyLent => _get('moneyLent');
  String get moneyBorrowed => _get('moneyBorrowed');
  String get pending => _get('pending');
  String get markSettled => _get('markSettled');
  String get markPending => _get('markPending');
  String get selectDate => _get('selectDate');
  String get date => _get('date');
  String get quickActions => _get('quickActions');
  String get light => _get('light');
  String get dark => _get('dark');
  String get details => _get('details');
  String get budgets => _get('budgets');
  String get theme => _get('theme');
  String get setBudgetFirst => _get('setBudgetFirst');
  String get budgetRequired => _get('budgetRequired');
  String get categories => _get('categories');
  String get netBalance => _get('netBalance');
  String get perPerson => _get('perPerson');

  /// e.g. "Welcome, Malik Ali Raza" — the comma lives inside the
  /// translation, so Urdu gets its own comma (،) in the right
  /// place for RTL (v5.4).
  String get dueDate => _get('dueDate');
  String get dueTime => _get('dueTime');
  String get noDueDate => _get('noDueDate');
  String get setDueDate => _get('setDueDate');
  String get setDueTime => _get('setDueTime');
  String get addPayment => _get('addPayment');
  String get paymentAmount => _get('paymentAmount');
  String get paidSoFar => _get('paidSoFar');
  String get remainingAmount => _get('remainingAmount');
  String get overdue => _get('overdue');
  String get dueToday => _get('dueToday');
  String get dueTomorrow => _get('dueTomorrow');
  String get reminders => _get('reminders');
  String get paymentHistory => _get('paymentHistory');
  String get editDue => _get('editDue');
  String get removeDueDate => _get('removeDueDate');
  String get editName => _get('editName');
  String get save => _get('save');
  String get nextDue => _get('nextDue');
  String get totalAmount => _get('totalAmount');
  String get noPaymentsYet => _get('noPaymentsYet');
  String get oneDayLeft => _get('oneDayLeft');
  String get noReminders => _get('noReminders');
  String get dueSoon => _get('dueSoon');
  String get viewAllReminders => _get('viewAllReminders');
  String get nameInEnglish => _get('nameInEnglish');
  String get nameInUrdu => _get('nameInUrdu');
  String get features => _get('features');
  String get aboutDescription => _get('aboutDescription');
  String get aboutFeatures => _get('aboutFeatures');
  String get aboutPrivacy => _get('aboutPrivacy');
  String get aboutDeveloper => _get('aboutDeveloper');
  String get aboutDeveloperTitle => _get('aboutDeveloperTitle');
  String get whatsNew => _get('whatsNew');
  String get whatsNewText => _get('whatsNewText');
  String get paymentTime => _get('paymentTime');
  String get history => _get('history');
  String get editBudget => _get('editBudget');
  String get addAnotherBudget => _get('addAnotherBudget');
  String get yourBudgets => _get('yourBudgets');
  String get active => _get('active');
  String get people => _get('people');
  // Rollover (v7.11): carry the unspent balance of the active
  // budget into a new budget.
  String get carryOverUnspent => _get('carryOverUnspent');
  String carryOverFrom(String name, String amount) => _get('carryOverFrom')
      .replaceAll('{name}', name)
      .replaceAll('{amount}', amount);
  String carryOverPreview(String total, String carried) =>
      _get('carryOverPreview')
          .replaceAll('{total}', total)
          .replaceAll('{carried}', carried);
  String get carriedOver => _get('carriedOver');
  String budgetNowActive(String name) =>
      _get('budgetNowActive').replaceAll('{name}', name);
  String get enterPersonName => _get('enterPersonName');
  String get reminderAdded => _get('reminderAdded');
  String get saveReminder => _get('saveReminder');
  String get reminderMustBeFuture => _get('reminderMustBeFuture');
  String get setReminder => _get('setReminder');
  String get upcomingReminders => _get('upcomingReminders');
  String get dueReminders => _get('dueReminders');
  String get budgetName => _get('budgetName');
  String get budgetNameHint => _get('budgetNameHint');
  String get renameBudget => _get('renameBudget');
  String get useThisBudget => _get('useThisBudget');
  String get addReminder => _get('addReminder');
  String get customReminders => _get('customReminders');
  String get budgetReminder => _get('budgetReminder');
  String get loanReminder => _get('loanReminder');
  String get remindWhenRemaining => _get('remindWhenRemaining');
  String get dueMustBeFuture => _get('dueMustBeFuture');
  String get bin => _get('bin');
  String daysLeftInBin(int n) =>
      _get('daysLeftInBin').replaceAll('{n}', '$n');
  String get binAutoRemove => _get('binAutoRemove');
  String get paymentDetails => _get('paymentDetails');
  String get remainingAfterPayment => _get('remainingAfterPayment');
  String get thisPayment => _get('thisPayment');
  String get budgetHistory => _get('budgetHistory');
  String get loanHistory => _get('loanHistory');
  String get deletedItems => _get('deletedItems');
  String get restore => _get('restore');
  String get noDeletedItems => _get('noDeletedItems');
  String get today => _get('today');
  String get ok => _get('ok');
  String get warning80 => _get('warning80');
  String get warning100 => _get('warning100');
  String get edit => _get('edit');
  String dueInDays(int n) => _get('dueInDays').replaceAll('{n}', '$n');
  String dueReminderOverdue(String person, String amount) =>
      _get('dueReminderOverdue')
          .replaceAll('{person}', person)
          .replaceAll('{amount}', amount);
  String dueReminderTomorrow(String person, String amount) =>
      _get('dueReminderTomorrow')
          .replaceAll('{person}', person)
          .replaceAll('{amount}', amount);

  String welcomeName(String name) =>
      _get('welcomeName').replaceAll('{name}', name);
  String get continueWithGoogle => _get('continueWithGoogle');
  String get googleSignInError => _get('googleSignInError');
  String get punchLine => _get('punchLine');
  String get captcha => _get('captcha');
  String get enterCaptcha => _get('enterCaptcha');
  String get captchaWrong => _get('captchaWrong');
  String get refreshCaptcha => _get('refreshCaptcha');
  String get lentWhen => _get('lentWhen');
  String get borrowedWhen => _get('borrowedWhen');
  String get lentOn => _get('lentOn');
  String get lentAt => _get('lentAt');
  String get borrowedOn => _get('borrowedOn');
  String get borrowedAt => _get('borrowedAt');
  String get reminderSection => _get('reminderSection');
  String get reminderDate => _get('reminderDate');
  String get reminderTime => _get('reminderTime');
  String get spent => _get('spent');
  String get noBudgetsYet => _get('noBudgetsYet');
  String get time => _get('time');
  String get recurring => _get('recurring');
  String get recurringExpenses => _get('recurringExpenses');
  String get addRecurring => _get('addRecurring');
  String get editRecurring => _get('editRecurring');
  String get recurringName => _get('recurringName');
  String get dayOfMonth => _get('dayOfMonth');
  String recurringDayLabel(int d) =>
      _get('recurringDayLabel').replaceAll('{d}', '$d');
  String recurringPostedToday(int n) =>
      _get('recurringPostedToday').replaceAll('{n}', '$n');
  String get noRecurring => _get('noRecurring');
  String get deleteRecurringConfirm => _get('deleteRecurringConfirm');
  String get pause => _get('pause');
  String get resume => _get('resume');
  String get paused => _get('paused');
  String nextPostDate(String date) =>
      _get('nextPostDate').replaceAll('{date}', date);
  String get backupExport => _get('backupExport');
  String get exportBackup => _get('exportBackup');
  String get exportExpensesCsv => _get('exportExpensesCsv');
  String get importBackup => _get('importBackup');
  String get importBackupConfirm => _get('importBackupConfirm');
  String get importSuccess => _get('importSuccess');
  String get importFailed => _get('importFailed');
  String get backupInfo => _get('backupInfo');
  // CSV expense import (v7.15): the matching half of the
  // CSV export — bring expenses back from a spreadsheet or
  // an earlier export, with a preview of skipped rows.
  String get importCsv => _get('importCsv');
  String get csvImportTitle => _get('csvImportTitle');
  String get chooseCsvFile => _get('chooseCsvFile');
  String get csvImportInfo => _get('csvImportInfo');
  String csvReadyToImport(int count) =>
        _get('csvReadyToImport').replaceAll('{count}', count.toString());
  String csvSkippedRows(int count) =>
      _get('csvSkippedRows').replaceAll('{count}', count.toString());
  String csvImportButton(int count) =>
      _get('csvImportButton').replaceAll('{count}', count.toString());
  String csvImported(int count) =>
      _get('csvImported').replaceAll('{count}', count.toString());
  String get csvNotACsv => _get('csvNotACsv');
  String get csvCouldNotRead => _get('csvCouldNotRead');
  String get csvChooseDifferent => _get('csvChooseDifferent');
  String get csvNoRows => _get('csvNoRows');
  String get csvSkipWrongColumns => _get('csvSkipWrongColumns');
  String get csvSkipEmptyTitle => _get('csvSkipEmptyTitle');
  String get csvSkipBadDate => _get('csvSkipBadDate');
  String get csvSkipBadAmount => _get('csvSkipBadAmount');
  String get csvSkipUnknownCategory => _get('csvSkipUnknownCategory');
  String get csvSkipAlreadyImported => _get('csvSkipAlreadyImported');
  String get savingsGoals => _get('savingsGoals');
  String get addGoal => _get('addGoal');
  String get editGoal => _get('editGoal');
  String get goalName => _get('goalName');
  String get goalNameHint => _get('goalNameHint');
  String get targetAmount => _get('targetAmount');
  String get savedAmount => _get('savedAmount');
  String get deadline => _get('deadline');
  String get noDeadline => _get('noDeadline');
  String get addMoney => _get('addMoney');
  String get noGoals => _get('noGoals');
  String get goalReached => _get('goalReached');
  String get deleteGoalConfirm => _get('deleteGoalConfirm');
  String get enterGoalName => _get('enterGoalName');
  String get goalNeedsBudget => _get('goalNeedsBudget');
  String get monthlyReport => _get('monthlyReport');
  String get shareReport => _get('shareReport');
  String get totalSpent => _get('totalSpent');
  String get budgetVsActual => _get('budgetVsActual');
  String get loanMovement => _get('loanMovement');
  String get received => _get('received');
  String get paid => _get('paid');
  String get share => _get('share');
  String get enterValidAmount => _get('enterValidAmount');
  String get copiedToClipboard => _get('copiedToClipboard');
  String get pinLock => _get('pinLock');
  String get setPin => _get('setPin');
  String get enterPin => _get('enterPin');
  String get confirmPin => _get('confirmPin');
  String get pinWrong => _get('pinWrong');
  String get pinMismatch => _get('pinMismatch');
  String get pinMustBe4Digits => _get('pinMustBe4Digits');
  String get unlock => _get('unlock');
  String get unlockApp => _get('unlockApp');
  String get monthlyTrend => _get('monthlyTrend');
  String get monthComparison => _get('monthComparison');
  String get thisMonth => _get('thisMonth');
  String get lastMonth => _get('lastMonth');
  String moreThanLastMonth(String amount, String percent) =>
      _get('moreThanLastMonth')
          .replaceAll('{amount}', amount)
          .replaceAll('{percent}', percent);
  String lessThanLastMonth(String amount, String percent) =>
      _get('lessThanLastMonth')
          .replaceAll('{amount}', amount)
          .replaceAll('{percent}', percent);
  String get sameAsLastMonth => _get('sameAsLastMonth');
  String get noSpendingLastMonth => _get('noSpendingLastMonth');
  String get biggestIncrease => _get('biggestIncrease');
  String get noIncrease => _get('noIncrease');
  String get dailySpending => _get('dailySpending');
  String get busiestDay => _get('busiestDay');
  String get capsThisMonth => _get('capsThisMonth');
  String get yearlyOverview => _get('yearlyOverview');
  String get yearTotal => _get('yearTotal');
  String get averagePerMonth => _get('averagePerMonth');
  String get highestMonth => _get('highestMonth');
  String get lowestMonth => _get('lowestMonth');
  String get noSpendingThisYear => _get('noSpendingThisYear');
  String monthsWithSpending(int n) =>
      _get('monthsWithSpending').replaceAll('{n}', n.toString());
  String get duplicate => _get('duplicate');
  String get expenseDuplicated => _get('expenseDuplicated');
  String get noteLabel => _get('noteLabel');
  String get noteHint => _get('noteHint');
  String get monthlyCap => _get('monthlyCap');
  String get setCategoryCap => _get('setCategoryCap');
  String get editCategoryCap => _get('editCategoryCap');
  String get removeCap => _get('removeCap');
  String get noCapSet => _get('noCapSet');
  String overCapBy(String amount) =>
      _get('overCapBy').replaceAll('{amount}', amount);
  String get manageCategories => _get('manageCategories');
  String get addCategory => _get('addCategory');
  String get enterCategoryName => _get('enterCategoryName');
  String get newCategoryHint => _get('newCategoryHint');
  String get categoryAlreadyExists => _get('categoryAlreadyExists');
  String get categoryInUse => _get('categoryInUse');
  String get renameCategory => _get('renameCategory');
  String get deleteCategory => _get('deleteCategory');
  String get noCustomCategories => _get('noCustomCategories');
  String get builtInCategories => _get('builtInCategories');
  String get yourCategories => _get('yourCategories');
  // Zakat Calculator (v7.17): user-entered gold/silver rates,
  // gold or silver nisab basis, 2.5% when at/above nisab.
  String get zakatCalculator => _get('zakatCalculator');
  String get zakatIntro => _get('zakatIntro');
  String get zakatCash => _get('zakatCash');
  String get zakatGoldWeight => _get('zakatGoldWeight');
  String get zakatGoldRate => _get('zakatGoldRate');
  String get zakatSilverWeight => _get('zakatSilverWeight');
  String get zakatSilverRate => _get('zakatSilverRate');
  String get zakatTradeGoods => _get('zakatTradeGoods');
  String get zakatReceivables => _get('zakatReceivables');
  String get zakatDebts => _get('zakatDebts');
  String get zakatNisabBasis => _get('zakatNisabBasis');
  String get zakatGoldNisab => _get('zakatGoldNisab');
  String get zakatSilverNisab => _get('zakatSilverNisab');
  String get zakatWealth => _get('zakatWealth');
  String get zakatNisabThreshold => _get('zakatNisabThreshold');
  String get zakatDue => _get('zakatDue');
  String get zakatBelowNisab => _get('zakatBelowNisab');
  String get zakatAmount => _get('zakatAmount');
  String get zakatEnterGoldRate => _get('zakatEnterGoldRate');
  String get zakatEnterSilverRate => _get('zakatEnterSilverRate');
  String get zakatInvalidNumber => _get('zakatInvalidNumber');
  String get zakatDisclaimer => _get('zakatDisclaimer');

  /// e.g. "Monthly budget updated to $500." — {amount} is replaced with
  /// the already-formatted amount, so no language mixing is introduced.
  String budgetUpdated(String amount) =>
      _get('budgetUpdated').replaceAll('{amount}', amount);

  /// Translated display name for an internally-stored English category key.
  String categoryName(String key) => categoryNames[key] ?? key;

  /// Label for an amount field — no currency code shown (v4.8).
  String get amountLabel => amount;

  /// Label for a budget field — no currency code shown (v4.8).
  String get monthlyBudgetLabel => monthlyBudget;
}

const List<AppLocale> appLocales = [
  AppLocale(
    code: 'en',
    nativeName: 'English',
    currencySymbol: 'Rs. ',
    defaultBudget: 50000,
    isRtl: false,
    strings: {
      'spentThisMonth': 'Spent this month',
      'budget': 'Budget',
      'remaining': 'Remaining',
      'overspendAlert': 'Overspend alert! Your budget is finished.',
      'warningAlert': 'Warning: 80% of your budget has been used.',
      'noExpenses': 'No expenses yet.',
      'tapToAdd': 'Add your first expense from the home page.',
      'addExpense': 'Add expense',
      'whatDidYouSpend': 'What did you spend on?',
      'amount': 'Amount',
      'category': 'Category',
      'saveExpense': 'Save expense',
      'editMonthlyBudget': 'Edit monthly budget',
      'monthlyBudget': 'Monthly budget',
      'saveBudget': 'Save budget',
      'budgetUpdated': 'Monthly budget updated to {amount}.',
      'enterTitleValidAmount': 'Enter a title and a valid amount.',
      'enterValidBudget': 'Enter a valid budget above 0.',
      'language': 'Language',
      'spendingByCategory': 'Spending by category',
      'topCategory': 'Top category',
      'home': 'Home',
      'darkMode': 'Dark mode',
      'about': 'About',
      'aboutText': 'Your money, beautifully organized \u2014 budgets, expenses, loans and reminders, all in one place, fully offline.',
      'sortBy': 'Sort by',
      'newestFirst': 'Newest first',
      'oldestFirst': 'Oldest first',
      'highestAmount': 'Highest amount',
      'lowestAmount': 'Lowest amount',
      'clearAllData': 'Clear all data',
      'clearAllConfirm': 'This will delete all your expenses. This cannot be undone.',
      'cancel': 'Cancel',
      'delete': 'Delete',
      'login': 'Log in',
      'register': 'Register',
      'emailAddress': 'Email address',
      'password': 'Password',
      'fullName': 'Full name',
      'createAccount': 'Create account',
      'alreadyHaveAccount': 'Already have an account? Sign in',
      'dontHaveAccount': "Don't have an account? Create account",
      'invalidCredentials': 'Wrong email or password.',
      'fillAllFields': 'Please fill in all fields.',
      'logout': 'Log out',
      'passwordRequirements': 'Password must be 8+ characters with 1 uppercase letter, 1 number and 1 special character.',
      'invalidEmail': 'Invalid email address.',
      'unknownProvider':
          "The provider '{d}' is not a recognised provider.",
      'addReceivable': 'Add receivable',
      'addPayable': 'Add payable',
      'passwordTooShort': 'Password must be at least 8 characters.',
      'passwordNeedsUppercase': 'Password must contain 1 uppercase letter.',
      'passwordNeedsNumber': 'Password must contain 1 number.',
      'passwordNeedsSpecial': 'Password must contain 1 special character.',
      'passwordNeedsLowercase': 'Password must contain 1 lowercase letter.',
      'confirmPassword': 'Confirm password',
      'confirmPasswordRequired': 'Please re-enter your password to confirm.',
      'passwordsDoNotMatch': 'Passwords do not match.',
      'deleteExpenseConfirm': 'Are you sure you want to delete this expense?',
      'statistics': 'Statistics',
      'welcomeTitle': 'Welcome to Hisaab Kitaab',
      'welcomeSubtitle':
          'Your money, beautifully organized — every budget and every loan, always in your hands.',
      'viewDetails': 'View details',
      'emailMissingProvider': 'Add the provider before .com (like gmail).',
      'chooseBudget': 'Choose your monthly budget',
      'customAmount': 'Custom amount',
      'setMonthlyBudget': 'Set monthly budget',
      'expenses': 'Expenses',
      'aiPredictor': 'AI Predictor',
      'summary': 'Summary',
      'udhar': 'Loan Ledger',
      'lent': 'Lent',
      'borrowed': 'Borrowed',
      'personName': 'Person name',
      'youLent': 'You lent',
      'youBorrowed': 'You borrowed',
      'addUdhar': 'Add udhar',
      'settled': 'Settled',
      'noUdharEntries': 'No entries yet.',
      'note': 'Note',
      'moneyLent': 'Receivables',
      'moneyBorrowed': 'Payables',
      'pending': 'Pending',
      'markSettled': 'Mark settled',
      'markPending': 'Mark pending',
      'selectDate': 'Select date',
      'date': 'Date',
      'quickActions': 'Quick actions',
      'light': 'Light',
      'dark': 'Dark',
      'details': 'Details',
      'budgets': 'Budgets',
      'theme': 'Theme',
      'setBudgetFirst': 'Set your monthly budget first',
      'budgetRequired':
          'Add a budget before adding expenses — your budget keeps '
          'spending in check.',
      'categories': 'Categories',
      'netBalance': 'Net balance',
      'perPerson': 'Per person',
      'welcomeName': 'Welcome, {name}',
      'dueDate': 'Due date',
      'dueTime': 'Due time',
      'noDueDate': 'No due date',
      'setDueDate': 'Set due date',
      'setDueTime': 'Set time',
      'addPayment': 'Payable',
      'paymentAmount': 'Payment amount',
      'paidSoFar': 'Paid so far',
      'remainingAmount': 'Remaining',
      'overdue': 'Overdue',
      'dueToday': 'Due today',
      'dueTomorrow': 'Due tomorrow',
      'reminders': 'Reminders',
      'paymentHistory': 'Payment history',
      'editDue': 'Change due date & time',
      'removeDueDate': 'Remove due date',
      'editName': 'Edit name',
      'save': 'Save',
      'nextDue': 'Next due',
      'totalAmount': 'Total amount',
      'noPaymentsYet': 'No payments yet',
      'oneDayLeft': '1 day left',
      'noReminders': 'No reminders',
      'dueSoon': 'Due soon',
      'viewAllReminders': 'View all reminders',
      'nameInEnglish': 'Name in English',
      'nameInUrdu': 'Name in Urdu',
      'features': 'Features',
      'aboutDescription':
          'Hisaab Kitaab is a personal finance companion built for everyday money in Pakistan. Set monthly budgets \u2014 one or several \u2014 track every expense by category, lend and borrow with due dates, times and partial payments in the Loan Ledger, and set your own reminders for any payment — the app only ever reminds you when you asked it to. A local cash-flow predictor shows when your budget will run out, before it happens. Everything works offline, in English or Urdu, with your data staying on your device.',
      'aboutFeatures':
          '\u2022 Monthly budgets \u2014 named by you, each with its own screen, expenses and alerts\n\u2022 Expenses \u2014 categories, search, filters and a pie chart of where the money goes\n\u2022 Loan Ledger \u2014 Receivables and Payables, due dates and times, partial payments, full history\n\u2022 Reminders \u2014 only the ones you set yourself, for any payment or budget, always in the future — plus a Bin that keeps deleted items for 30 days\n\u2022 AI cash-flow predictor \u2014 daily average, projected month-end spend and run-out date\n\u2022 English and Urdu \u2014 full translation, Urdu script throughout, right-to-left layout\n\u2022 Warm cream-and-bronze Interim theme in light and dark — flat blended cards with a thin warm border, no glow, serif headings — and a wallet welcome every time the app opens\n\u2022 Recurring expenses \u2014 monthly bills post themselves on the day you choose, once a month, never twice\n\u2022 Backup & Export \u2014 the whole app as one JSON backup, expenses as a CSV, and import to restore it\n\u2022 Savings goals \u2014 a target, a progress ring, and Add money that really moves the money out of your budget\n\u2022 Monthly report \u2014 this month\u2019s spending, top category, budget vs actual and loan movement, shareable as text\n\u2022 PIN lock \u2014 an optional 4-digit PIN on app start (only its hash is stored, never the PIN itself)\n\u2022 Continue with Google \u2014 sign in with your Google account, no password to remember\n\u2022 Works fully offline \u2014 no account, no server, no internet needed\n\u2022 Monthly spending trend \u2014 a bar chart of the last 6 months, and a month-over-month comparison\n\u2022 Per-category monthly caps \u2014 a monthly limit per category, with a warning when you pass it\n\u2022 Yearly overview \u2014 this year at a glance: total, average per active month, highest and lowest months\n\u2022 Duplicate expense \u2014 copy any expense as a new one dated today\n\u2022 Find expenses fast \u2014 search by title or category, filter by category and sort by date or amount, on a budget\u2019s own screen, and share just the filtered list as a CSV\n\u2022 Custom expense categories \u2014 add your own categories, rename or delete them, and use them in expenses, recurring bills, filters and caps\n\u2022 Pause or resume recurring bills \u2014 pause a bill so it never posts while paused, and see the next posting date on every rule\n\u2022 Expense notes \u2014 an optional note on any expense, shown on its detail page, searchable, and included in the CSV export\n\u2022 Zakat Calculator \u2014 cash, gold, silver, trade goods, receivables and debts against the gold (87.48 g) or silver (612.36 g) nisab, with metal rates you enter yourself',
      'aboutDeveloperTitle': 'About the developer',
      'aboutDeveloper':
          'Hisaab Kitaab is built by Malik Ali Raza — a Flutter & Web Developer and Software Engineering student at Riphah International University, Sahiwal. He builds real apps people actually use, with clean architecture, and is open to internships and freelance work.',
      'aboutPrivacy':
          'Privacy: your budgets, expenses and loans are stored only on this device. Hisaab Kitaab never uploads your financial data anywhere.',
      'whatsNew': "What's new in v7.17",
      'whatsNewText':
          '• Zakat Calculator — cash, gold, silver, trade goods, receivables and debts, with gold or silver nisab and your own metal rates, saved on your device',
      'paymentTime': 'Payment time',
      'history': 'History',
      'editBudget': 'Edit budget',
      'addAnotherBudget': 'Add another budget',
      'carryOverUnspent': 'Carry over unspent balance',
      'carryOverFrom': 'Carry over {amount} unspent from {name}',
      'carryOverPreview':
          'New budget total {total} — includes {carried} carried over',
      'carriedOver': 'Carried over',
      'yourBudgets': 'Your budgets',
      'active': 'Active',
      'people': 'people',
      'budgetNowActive': '{name} is now the active budget.',
      'enterPersonName': "Enter the person's name.",
      'reminderAdded': 'Reminder added.',
      'saveReminder': 'Save reminder',
      'reminderMustBeFuture':
          'The reminder must be in the future — not in the past or right now.',
      'setReminder': 'Set reminder',
      'upcomingReminders': 'Upcoming',
      'dueReminders': 'Due now',
      'budgetName': 'Budget name',
      'budgetNameHint': 'e.g. Home, Ramzan, Business',
      'renameBudget': 'Rename budget',
      'useThisBudget': 'Use this budget',
      'addReminder': 'Add reminder',
      'customReminders': 'Your reminders',
      'budgetReminder': 'Budget reminder',
      'loanReminder': 'Loan reminder',
      'remindWhenRemaining': 'Remind me when the remaining amount falls to',
      'dueMustBeFuture': 'The due date and time must be in the future.',
      'bin': 'Bin',
      'daysLeftInBin': '{n} days left in bin',
      'binAutoRemove':
          'Deleted items stay in the Bin for 30 days, then are removed automatically.',
      'paymentDetails': 'Payment details',
      'remainingAfterPayment': 'Remaining after this payment',
      'thisPayment': 'This payment',
      'budgetHistory': 'Budget history',
      'loanHistory': 'Loan history',
      'deletedItems': 'Deleted items',
      'restore': 'Restore',
      'noDeletedItems': 'Nothing deleted yet.',
      'today': 'Today',
      'ok': 'OK',
      'warning80': 'Warning: 80% of your budget has been used.',
      'warning100': 'Budget used up: 100% spent.',
      'edit': 'Edit',
      'dueInDays': 'Due in {n} days',
      'dueReminderOverdue': 'Overdue: {person} — {amount}',
      'dueReminderTomorrow': 'Due tomorrow: {person} — {amount}',
      'continueWithGoogle': 'Continue with Google',
      'googleSignInError':
          'Google sign-in did not complete. Try again.',
      'punchLine': 'Your money, beautifully organized.',
      'captcha': 'Captcha',
      'enterCaptcha': 'Enter the captcha',
      'captchaWrong': 'The captcha does not match. Try again.',
      'refreshCaptcha': 'New captcha',
      'lentWhen': 'When was it lent?',
      'borrowedWhen': 'When was it borrowed?',
      'lentOn': 'Lent on',
      'lentAt': 'Lent at',
      'borrowedOn': 'Borrowed on',
      'borrowedAt': 'Borrowed at',
      'reminderSection': 'Reminder (optional)',
      'reminderDate': 'Reminder date',
      'reminderTime': 'Reminder time',
      'spent': 'Spent',
      'noBudgetsYet': 'No budgets yet',
      'time': 'Time',
      'recurring': 'Recurring',
      'recurringExpenses': 'Recurring expenses',
      'addRecurring': 'Add recurring expense',
      'editRecurring': 'Edit recurring expense',
      'recurringName': 'Name',
      'dayOfMonth': 'Day of month',
      'recurringDayLabel': 'Day {d} of every month',
      'recurringPostedToday': '{n} recurring expense posted today',
      'noRecurring': 'No recurring expenses yet.',
      'deleteRecurringConfirm':
          'Delete this recurring expense? It will not be posted in future months.',
      'pause': 'Pause',
      'resume': 'Resume',
      'paused': 'Paused',
      'nextPostDate': 'Next: {date}',
      'backupExport': 'Backup & Export',
      'exportBackup': 'Export backup (JSON)',
      'exportExpensesCsv': 'Export expenses (CSV)',
      'importBackup': 'Import backup',
      'importBackupConfirm':
          'Importing replaces all your current data with the backup. Continue?',
      'importSuccess': 'Backup imported.',
      'importFailed':
          'Could not import this file. Check that it is a Hisaab Kitaab backup.',
      'backupInfo':
          'The backup holds everything — budgets, expenses, loans, reminders, recurring expenses, savings goals, category caps and your Zakat Calculator inputs. Your password is never included.',
      'importCsv': 'Import expenses (CSV)',
      'csvImportTitle': 'Import CSV',
      'chooseCsvFile': 'Choose CSV file',
      'csvImportInfo':
          'Import expenses from a CSV file exported by Hisaab Kitaab (Date, Title, Category, Budget, Amount, Note). Each row goes to the budget named in the file, or to this budget when the name is blank.',
      'csvReadyToImport': '{count} expenses ready to import',
      'csvSkippedRows': '{count} rows skipped',
      'csvImportButton': 'Import {count} expenses',
      'csvImported': 'Imported {count} expenses',
      'csvNotACsv': 'This file is not a Hisaab Kitaab expenses CSV',
      'csvCouldNotRead': 'Could not read this file',
      'csvChooseDifferent': 'Choose a different file',
      'csvNoRows': 'No expenses found in this file',
      'csvSkipWrongColumns': 'wrong number of columns',
      'csvSkipEmptyTitle': 'empty title',
      'csvSkipBadDate': 'invalid date',
      'csvSkipBadAmount': 'invalid amount',
      'csvSkipUnknownCategory': 'unknown category',
      'csvSkipAlreadyImported': 'already imported',
      'savingsGoals': 'Savings goals',
      'addGoal': 'Add savings goal',
      'editGoal': 'Edit savings goal',
      'goalName': 'Goal name',
      'goalNameHint': 'e.g. Umrah, New bike, Emergency fund',
      'targetAmount': 'Target amount',
      'savedAmount': 'Saved',
      'deadline': 'Deadline (optional)',
      'noDeadline': 'No deadline',
      'addMoney': 'Add money',
      'noGoals': 'No savings goals yet.',
      'goalReached': 'Goal reached!',
      'deleteGoalConfirm':
          'Delete this savings goal? The money already added stays in your expenses.',
      'enterGoalName': 'Enter a goal name.',
      'goalNeedsBudget':
          'Set a budget first — adding money to a goal records it against your budget.',
      'monthlyReport': 'Monthly report',
      'shareReport': 'Share report',
      'totalSpent': 'Total spent',
      'budgetVsActual': 'Budget vs actual',
      'loanMovement': 'Loan movement',
      'received': 'Received',
      'paid': 'Paid',
      'share': 'Share',
      'enterValidAmount': 'Enter a valid amount above 0.',
      'copiedToClipboard': 'Copied to clipboard.',
      'pinLock': 'PIN lock',
      'setPin': 'Set PIN',
      'enterPin': 'Enter your 4-digit PIN',
      'confirmPin': 'Confirm PIN',
      'pinWrong': 'Wrong PIN. Try again.',
      'pinMismatch': 'The PINs do not match.',
      'pinMustBe4Digits': 'The PIN must be exactly 4 digits.',
      'unlock': 'Unlock',
      'unlockApp': 'Unlock the app',
      'monthlyTrend': 'Monthly spending trend',
      'monthComparison': 'This month vs last month',
      'thisMonth': 'This month',
      'lastMonth': 'Last month',
      'moreThanLastMonth':
          '{amount} more than last month ({percent}%)',
      'lessThanLastMonth':
          '{amount} less than last month ({percent}%)',
      'sameAsLastMonth': 'Same as last month',
      'noSpendingLastMonth': 'No spending last month',
      'biggestIncrease': 'Biggest increase',
      'noIncrease': 'No category increased this month',
      'yearlyOverview': 'This year at a glance',
      'yearTotal': 'Total this year',
      'averagePerMonth': 'Average per active month',
      'highestMonth': 'Highest month',
      'lowestMonth': 'Lowest month',
      'noSpendingThisYear': 'No spending recorded this year yet.',
      'monthsWithSpending': 'Spending in {n} of 12 months',
      'dailySpending': 'Spending by day',
      'busiestDay': 'Busiest day',
        'capsThisMonth': 'Caps this month',
      'duplicate': 'Duplicate',
      'expenseDuplicated': 'Expense duplicated for today.',
      'noteLabel': 'Note (optional)',
      'noteHint': 'Add a note, e.g. where you bought it…',
      'monthlyCap': 'Monthly cap',
      'setCategoryCap': 'Set monthly cap',
      'editCategoryCap': 'Edit monthly cap',
      'removeCap': 'Remove cap',
      'noCapSet': 'No monthly cap',
      'overCapBy': 'Over cap by {amount}',
      'manageCategories': 'Manage categories',
      'addCategory': 'Add category',
      'enterCategoryName': 'Enter a category name.',
      'newCategoryHint': 'e.g. Groceries, Petrol, School fees',
      'categoryAlreadyExists':
          'A category with this name already exists.',
      'categoryInUse':
          'This category is still used by an expense or a recurring rule, so it cannot be deleted yet.',
      'renameCategory': 'Rename category',
      'deleteCategory': 'Delete category',
      'noCustomCategories': 'No custom categories yet — add one above.',
      'builtInCategories': 'Built-in',
      'yourCategories': 'Your categories',
      'zakatCalculator': 'Zakat Calculator',
      'zakatIntro':
          'Enter what you own and owe. Gold and silver rates are yours to enter \u2014 check today\u2019s rate and type it in.',
      'zakatCash': 'Cash in hand and bank (Rs.)',
      'zakatGoldWeight': 'Gold weight (grams)',
      'zakatGoldRate': 'Gold rate per gram (Rs.)',
      'zakatSilverWeight': 'Silver weight (grams)',
      'zakatSilverRate': 'Silver rate per gram (Rs.)',
      'zakatTradeGoods': 'Business / trade goods value (Rs.)',
      'zakatReceivables': 'Money owed to you (Rs.)',
      'zakatDebts': 'Debts you owe (Rs.)',
      'zakatNisabBasis': 'Nisab basis',
      'zakatGoldNisab': 'Gold nisab (87.48 g)',
      'zakatSilverNisab': 'Silver nisab (612.36 g)',
      'zakatWealth': 'Total zakatable wealth',
      'zakatNisabThreshold': 'Nisab threshold',
      'zakatDue': 'Zakat is due',
      'zakatBelowNisab': 'Below nisab \u2014 no zakat due',
      'zakatAmount': 'Zakat amount (2.5%)',
      'zakatEnterGoldRate':
          'Enter the gold rate per gram to see your result.',
      'zakatEnterSilverRate':
          'Enter the silver rate per gram to see your result.',
      'zakatInvalidNumber': 'Enter a valid number (0 or more).',
      'zakatDisclaimer':
          'This is an estimate to help you calculate. Please consult a scholar for your exact situation.',
      'cashFlowPrediction': 'Cash-flow prediction',
      'projectedMonthEnd': 'Projected month-end spend',
      'dailyAverage': 'Daily average',
      'budgetRunsOut': 'Budget runs out',
      'onTrack': 'On track — your budget should last the month.',
      'willRunOut': 'At this pace, your budget will run out before the month ends.',
      'noExpensesPrediction': 'Add expenses to see a prediction.',
      'editExpense': 'Edit expense',
      'searchExpenses': 'Search expenses',
      'searchHint': 'Search by title…',
      'allCategories': 'All categories',
      'updateExpense': 'Update expense',
      'noMatchingExpenses': 'No expenses match your search.',
      'showingExpenses': 'Showing {shown} of {total} expenses',
      'shareFilteredList': 'Share filtered list',
    },
    categoryNames: {
      'Food': 'Food',
      'Transport': 'Transport',
      'Bills': 'Bills',
      'Shopping': 'Shopping',
      'Health': 'Health',
      'Education': 'Education',
      'Other': 'Other',
    },
  ),
  AppLocale(
    code: 'ur',
    nativeName: 'اردو',
    currencySymbol: 'روپے ',
    defaultBudget: 50000,
    isRtl: true,
    strings: {
      'spentThisMonth': 'اس مہینے کا خرچ',
      'budget': 'بجٹ',
      'remaining': 'باقی',
      'overspendAlert': 'حد سے زیادہ خرچ کا انتباہ! آپ کا بجٹ ختم ہو گیا ہے۔',
      'warningAlert': 'خبردار: آپ کے بجٹ کا 80٪ استعمال ہو گیا ہے۔',
      'noExpenses': 'ابھی کوئی خرچ نہیں ہے۔',
      'tapToAdd': 'ہوم پیج سے اپنا پہلا خرچ شامل کریں۔',
      'addExpense': 'خرچ شامل کریں',
      'whatDidYouSpend': 'آپ نے کس چیز پر خرچ کیا؟',
      'amount': 'رقم',
      'category': 'زمرہ',
      'saveExpense': 'خرچ محفوظ کریں',
      'editMonthlyBudget': 'ماہانہ بجٹ تبدیل کریں',
      'monthlyBudget': 'ماہانہ بجٹ',
      'saveBudget': 'بجٹ محفوظ کریں',
      'budgetUpdated': 'ماہانہ بجٹ {amount} پر اپ ڈیٹ ہو گیا ہے۔',
      'enterTitleValidAmount': 'عنوان اور درست رقم درج کریں۔',
      'enterValidBudget': '0 سے زیادہ درست بجٹ درج کریں۔',
      'language': 'زبان',
      'spendingByCategory': 'زمرہ کے لحاظ سے خرچ',
      'topCategory': 'سب سے زیادہ خرچ',
      'home': 'ہوم',
      'darkMode': 'ڈارک موڈ',
      'about': 'تعارف',
      'aboutText': 'آپ کا پیسہ، خوبصورتی سے منظم — بجٹ، خرچے، قرض اور یاد دہانیاں، سب ایک جگہ، مکمل طور پر آف لائن۔',
      'sortBy': 'ترتیب',
      'newestFirst': 'نئے پہلے',
      'oldestFirst': 'پرانے پہلے',
      'highestAmount': 'سب سے بڑی رقم',
      'lowestAmount': 'سب سے چھوٹی رقم',
      'clearAllData': 'تمام ڈیٹا صاف کریں',
      'clearAllConfirm': 'اس سے آپ کے تمام خرچے حذف ہو جائیں گے۔ یہ واپس نہیں ہو سکتا۔',
      'cancel': 'منسوخ کریں',
      'delete': 'حذف کریں',
      'login': 'لاگ ان',
      'register': 'رجسٹر کریں',
      'emailAddress': 'ای میل',
      'password': 'پاس ورڈ',
      'fullName': 'پورا نام',
      'createAccount': 'اکاؤنٹ بنائیں',
      'alreadyHaveAccount': 'اکاؤنٹ پہلے سے ہے؟ لاگ ان کریں',
      'dontHaveAccount': 'اکاؤنٹ نہیں ہے؟ اکاؤنٹ بنائیں',
      'invalidCredentials': 'ای میل یا پاس ورڈ غلط ہے۔',
      'fillAllFields': 'براہ کرم تمام خانے پُر کریں۔',
      'logout': 'لاگ آؤٹ',
      'passwordRequirements': 'پاس ورڈ کم از کم 8 حروف کا ہو، جس میں 1 بڑا حرف، 1 عدد اور 1 خاص علامت ہو۔',
      'invalidEmail': 'غلط ای میل۔',
      'unknownProvider': "فراہم کنندہ '{d}' تسلیم شدہ نہیں ہے۔",
      'addReceivable': 'وصولی شامل کریں',
      'addPayable': 'ادائیگی شامل کریں',
      'passwordTooShort': 'پاس ورڈ کم از کم 8 حروف کا ہونا چاہیے۔',
      'passwordNeedsUppercase': 'پاس ورڈ میں 1 بڑا حرف ہونا چاہیے۔',
      'passwordNeedsNumber': 'پاس ورڈ میں 1 عدد ہونا چاہیے۔',
      'passwordNeedsSpecial': 'پاس ورڈ میں 1 خاص علامت ہونی چاہیے۔',
      'passwordNeedsLowercase': 'پاس ورڈ میں 1 چھوٹا حرف ہونا چاہیے۔',
      'confirmPassword': 'پاس ورڈ کی تصدیق کریں',
      'confirmPasswordRequired': 'براہ کرم تصدیق کے لیے پاس ورڈ دوبارہ لکھیں۔',
      'passwordsDoNotMatch': 'پاس ورڈ میل نہیں کھاتے۔',
      'deleteExpenseConfirm': 'کیا آپ واقعی یہ خرچ حذف کرنا چاہتے ہیں؟',
      'statistics': 'اعداد و شمار',
      'welcomeTitle': 'حساب کتاب میں خوش آمدید',
      'welcomeSubtitle':
          'آپ کا پیسہ، خوبصورتی سے منظم — ہر بجٹ اور ہر قرض، ہمیشہ آپ کے ہاتھ میں۔',
      'viewDetails': 'تفصیلات دیکھیں',
      'emailMissingProvider': '۔com سے پہلے فراہم کنندہ لکھیں (جیسے gmail)۔',
      'chooseBudget': 'اپنا ماہانہ بجٹ منتخب کریں',
      'customAmount': 'اپنی رقم',
      'setMonthlyBudget': 'ماہانہ بجٹ طے کریں',
      'expenses': 'اخراجات',
      'aiPredictor': 'اے آئی پیش گوئی',
      'summary': 'خلاصہ',
      'udhar': 'ادھار',
      'lent': 'دیا',
      'borrowed': 'لیا',
      'personName': 'شخص کا نام',
      'youLent': 'آپ نے دیا',
      'youBorrowed': 'آپ نے لیا',
      'addUdhar': 'ادھار شامل کریں',
      'settled': 'طے شدہ',
      'noUdharEntries': 'ابھی کوئی ادھار نہیں۔',
      'note': 'نوٹ',
      'moneyLent': 'وصولیاں',
      'moneyBorrowed': 'ادائیگیاں',
      'pending': 'زیر التوا',
      'markSettled': 'طے شدہ کریں',
      'markPending': 'زیر التوا کریں',
      'selectDate': 'تاریخ منتخب کریں',
      'date': 'تاریخ',
      'quickActions': 'فوری اختیارات',
      'light': 'روشن',
      'dark': 'تاریک',
      'details': 'تفصیلات',
      'budgets': 'بجٹ',
      'theme': 'تھیم',
      'setBudgetFirst': 'پہلے اپنا ماہانہ بجٹ سیٹ کریں',
      'budgetRequired':
          'اخراجات شامل کرنے سے پہلے بجٹ شامل کریں — بجٹ آپ کے '
          'اخراجات پر نظر رکھتا ہے۔',
      'categories': 'زمرہ جات',
      'netBalance': 'خالص بیلنس',
      'perPerson': 'فی شخص',
      'welcomeName': 'خوش آمدید، {name}',
      'dueDate': 'ادائیگی کی تاریخ',
      'dueTime': 'ادائیگی کا وقت',
      'noDueDate': 'کوئی تاریخ مقرر نہیں',
      'setDueDate': 'تاریخ مقرر کریں',
      'setDueTime': 'وقت مقرر کریں',
      'addPayment': 'ادائیگی',
      'paymentAmount': 'ادائیگی کی رقم',
      'paidSoFar': 'اب تک ادا شدہ',
      'remainingAmount': 'باقی رقم',
      'overdue': 'میعاد گزر گئی',
      'dueToday': 'آج ادائیگی ہے',
      'dueTomorrow': 'کل ادائیگی ہے',
      'reminders': 'یاد دہانیاں',
      'paymentHistory': 'ادائیگیوں کی تفصیل',
      'editDue': 'تاریخ و وقت بدلیں',
      'removeDueDate': 'تاریخ ہٹا دیں',
      'editName': 'نام بدلیں',
      'save': 'محفوظ کریں',
      'nextDue': 'اگلی ادائیگی',
      'totalAmount': 'کل رقم',
      'noPaymentsYet': 'ابھی کوئی ادائیگی نہیں',
      'oneDayLeft': 'ایک دن باقی ہے',
      'noReminders': 'کوئی یاد دہانی نہیں',
      'dueSoon': 'جلد واجب الادا',
      'viewAllReminders': 'تمام یاد دہانیاں دیکھیں',
      'nameInEnglish': 'انگریزی میں نام',
      'nameInUrdu': 'اردو میں نام',
      'features': 'خصوصیات',
      'aboutDescription':
          'حساب کتاب پاکستان میں روزمرہ کے پیسوں کے لیے بنایا گیا ذاتی مالی ساتھی ہے۔ ایک یا کئی ماہانہ بجٹ بنائیں، ہر خرچ کو زمرے کے حساب سے ٹریک کریں، ادھار کھاتے میں مقررہ تاریخ، وقت اور جزوی ادائیگیوں کے ساتھ پیسے دیں اور لیں، اور کسی بھی ادائیگی کے لیے اپنی یاد دہانی لگائیں — ایپ صرف تب یاد دلائے گی جب آپ نے کہا ہو۔ مقامی کیش فلو پیش گوئی بتاتی ہے کہ بجٹ کب ختم ہوگا — ختم ہونے سے پہلے۔ سب کچھ آف لائن کام کرتا ہے، انگریزی یا اردو میں، اور آپ کا ڈیٹا آپ کے آلے پر ہی رہتا ہے۔',
      'aboutFeatures':
          '• ماہانہ بجٹ — اپنے نام والے کئی بجٹ، ہر ایک کی اپنی اسکرین، خرچے اور الرٹس\n• خرچے — زمرے، تلاش، فلٹر اور پائی چارٹ جس سے پتا چلے پیسہ کہاں گیا\n• ادھار کھاتہ — وصولیاں اور ادائیگیاں، مقررہ تاریخ و وقت، جزوی ادائیگیاں، مکمل تاریخ\n• یاد دہانیاں — صرف آپ کی لگائی ہوئی یاد دہانیاں، کسی بھی ادائیگی یا بجٹ کے لیے، ہمیشہ مستقبل میں — اور بن جو حذف شدہ اشیاء 30 دن رکھتا ہے\n• اے آئی کیش فلو پیش گوئی — روزانہ اوسط، مہینے کے آخر کا تخمینہ اور بجٹ ختم ہونے کی تاریخ\n• انگریزی اور اردو — مکمل ترجمہ، ہر جگہ اردو رسم الخط، دائیں سے بائیں ترتیب\n• گرم کریم اور کانسی والا تھیم، ہلکا اور گہرا — چپٹے کارڈز جو صفحے میں گھلے ملے، کوئی چمک نہیں، سرخیاں — اور ہر بار ایپ کھلنے پر والٹ خوش آمدید\n• بار بار آنے والے خرچے — ماہانہ بل آپ کی منتخب تاریخ پر خود بخود شامل ہو جاتے ہیں، مہینے میں ایک بار، کبھی دو بار نہیں\n• بیک اپ اور ایکسپورٹ — پوری ایپ ایک JSON بیک اپ میں، خرچے CSV میں، اور بحالی کے لیے بیک اپ درآمد کریں\n• بچت کے اہداف — ہدف، پیش رفت کا دائرہ، اور رقم شامل کرنا جو پیسے کو واقعی آپ کے بجٹ سے نکال دیتا ہے\n• ماہانہ رپورٹ — اس مہینے کا خرچ، سب سے زیادہ خرچ، بجٹ بمقابلہ اصل خرچ اور ادھار کی نقل و حرکت، متن کے طور پر شیئر کریں\n• پن لاک — ایپ کھلنے پر اختیاری 4 ہندسوں کا پن (صرف اس کا ہیش محفوظ ہوتا ہے، پن خود کبھی نہیں)\n• گوگل سے سائن ان — اپنے گوگل اکاؤنٹ سے سائن ان کریں، پاس ورڈ یاد رکھنے کی ضرورت نہیں\n• مکمل طور پر آف لائن — نہ اکاؤنٹ، نہ سرور، نہ انٹرنیٹ کی ضرورت\n• ماہانہ خرچ کا رجحان — پچھلے 6 مہینوں کا بار چارٹ اور مہینے کا موازنہ\n• فی زمرہ ماہانہ حد — ہر زمرے کے لیے ماہانہ حد، حد پار کرنے پر انتباہ کے ساتھ\\n• سال کا جائزہ — اس سال ایک نظر میں: کل خرچ، اوسط فی مہینہ، سب سے زیادہ اور سب سے کم خرچ والے مہینے\\n• خرچہ نقل کریں — کسی بھی خرچے کو آج کی تاریخ کے ساتھ دوبارہ شامل کریں\n• اخراجات تیزی سے تلاش کریں — عنوان یا زمرے کے لحاظ سے تلاش کریں، زمرے کے لحاظ سے فلٹر کریں اور تاریخ یا رقم کے لحاظ سے ترتیب دیں، بجٹ کی اپنی اسکرین پر، اور صرف فلٹر شدہ فہرست CSV کے طور پر شیئر کریں\n• ذاتی خرچ کے زمرے — اپنے زمرے شامل کریں، ان کا نام بدلیں یا حذف کریں، اور انہیں خرچوں، بار بار آنے والے بلوں، فلٹر اور حدود میں استعمال کریں\n• بار بار آنے والے بل روکیں یا دوبارہ شروع کریں — روکا ہوا بل اس وقت تک شامل نہیں ہوگا جب تک آپ اسے دوبارہ شروع نہ کریں، اور ہر بل کی اگلی تاریخ دیکھیں\n• خرچے پر نوٹ — کسی بھی خرچے کے ساتھ اختیاری نوٹ، اس کی تفصیل میں نظر آتا ہے، تلاش کیا جا سکتا ہے، اور CSV میں شامل ہوتا ہے\n• زکوٰۃ کیلکولیٹر — نقد رقم، سونا، چاندی، کاروباری مال، وصولیاں اور قرض، سونے (87.48 گرام) یا چاندی (612.36 گرام) کے نصاب کے مقابلے میں، دھاتوں کی قیمت آپ خود درج کرتے ہیں',
      'aboutDeveloperTitle': 'ڈویلپر کے بارے میں',
      'aboutDeveloper':
          'حساب کتاب ملک علی رضا نے بنائی ہے — ایک Flutter اور Web Developer اور Riphah International University, Sahiwal میں Software Engineering کے طالب علم۔ وہ صاف architecture کے ساتھ حقیقی ایپس بناتے ہیں جو لوگ واقعی استعمال کرتے ہیں، اور انٹرنشپ اور فری لانس کام کے لیے دستیاب ہیں۔',
      'aboutPrivacy':
          'رازداری: آپ کے بجٹ، خرچے اور قرض صرف اس آلے پر محفوظ ہوتے ہیں۔ حساب کتاب آپ کا مالی ڈیٹا کہیں بھی نہیں بھیجتا۔',
      'whatsNew': 'v7.17 میں نیا کیا ہے',
      'whatsNewText':
          '• زکوٰۃ کیلکولیٹر — نقد رقم، سونا، چاندی، کاروباری مال، وصولیاں اور قرض، سونے یا چاندی کے نصاب اور آپ کی اپنی درج کردہ قیمتوں کے ساتھ، آپ کے آلے پر محفوظ',
      'paymentTime': 'ادائیگی کا وقت',
      'history': 'تاریخ',
      'editBudget': 'بجٹ بدلیں',
      'addAnotherBudget': 'ایک اور بجٹ شامل کریں',
      'carryOverUnspent': 'بچا ہوا بیلنس منتقل کریں',
      'carryOverFrom': '{name} سے بچا ہوا {amount} منتقل کریں',
      'carryOverPreview':
          'نیا بجٹ کل {total} — اس میں {carried} پچھلے بجٹ سے شامل ہے',
      'carriedOver': 'منتقل شدہ',
      'yourBudgets': 'آپ کے بجٹ',
      'active': 'فعال',
      'people': 'افراد',
      'budgetNowActive': '{name} اب فعال بجٹ ہے۔',
      'enterPersonName': 'شخص کا نام درج کریں۔',
      'reminderAdded': 'یاد دہانی شامل کر دی گئی۔',
      'saveReminder': 'یاد دہانی محفوظ کریں',
      'reminderMustBeFuture':
          'یاد دہانی مستقبل میں ہونی چاہیے — ماضی یا ابھی نہیں۔',
      'setReminder': 'یاد دہانی لگائیں',
      'upcomingReminders': 'آنے والی',
      'dueReminders': 'اب واجب',
      'budgetName': 'بجٹ کا نام',
      'budgetNameHint': 'مثلاً گھر، رمضان، کاروبار',
      'renameBudget': 'بجٹ کا نام بدلیں',
      'useThisBudget': 'یہ بجٹ استعمال کریں',
      'addReminder': 'یاد دہانی شامل کریں',
      'customReminders': 'آپ کی یاد دہانیاں',
      'budgetReminder': 'بجٹ یاد دہانی',
      'loanReminder': 'ادھار یاد دہانی',
      'remindWhenRemaining': 'جب باقی رقم اس حد تک آ جائے تو یاد دلائیں',
      'dueMustBeFuture': 'واجب الادا تاریخ اور وقت مستقبل میں ہونے چاہئیں۔',
      'bin': 'بن',
      'daysLeftInBin': 'بن میں {n} دن باقی',
      'binAutoRemove':
          'حذف شدہ اشیاء بن میں 30 دن رہتی ہیں، پھر خود بخود ہٹ جاتی ہیں۔',
      'paymentDetails': 'ادائیگی کی تفصیلات',
      'remainingAfterPayment': 'اس ادائیگی کے بعد باقی رقم',
      'thisPayment': 'یہ ادائیگی',
      'budgetHistory': 'بجٹ کی تاریخ',
      'loanHistory': 'ادھار کی تاریخ',
      'deletedItems': 'حذف شدہ اشیاء',
      'restore': 'بحال کریں',
      'noDeletedItems': 'ابھی تک کچھ حذف نہیں ہوا۔',
      'today': 'آج',
      'ok': 'ٹھیک ہے',
      'warning80': 'انتباہ: آپ کے بجٹ کا 80٪ استعمال ہو چکا ہے۔',
      'warning100': 'بجٹ ختم: 100٪ خرچ ہو چکا ہے۔',
      'edit': 'ترمیم کریں',
      'dueInDays': '{n} دن میں ادائیگی ہے',
      'dueReminderOverdue': 'میعاد گزر گئی: {person} — {amount}',
      'dueReminderTomorrow': 'کل ادائیگی: {person} — {amount}',
      'continueWithGoogle': 'گوگل کے ساتھ جاری رکھیں',
      'googleSignInError':
          'گوگل سائن ان مکمل نہیں ہوا۔ دوبارہ کوشش کریں۔',
      'punchLine': 'آپ کا پیسہ، خوبصورتی سے منظم۔',
      'captcha': 'کیپچا',
      'enterCaptcha': 'کیپچا درج کریں',
      'captchaWrong': 'کیپچا میل نہیں کھاتا۔ دوبارہ کوشش کریں۔',
      'refreshCaptcha': 'نیا کیپچا',
      'lentWhen': 'یہ کب دیا تھا؟',
      'borrowedWhen': 'یہ کب لیا تھا؟',
      'lentOn': 'دینے کی تاریخ',
      'lentAt': 'دینے کا وقت',
      'borrowedOn': 'لینے کی تاریخ',
      'borrowedAt': 'لینے کا وقت',
      'reminderSection': 'یاد دہانی (اختیاری)',
      'reminderDate': 'یاد دہانی کی تاریخ',
      'reminderTime': 'یاد دہانی کا وقت',
      'spent': 'خرچ',
      'noBudgetsYet': 'ابھی کوئی بجٹ نہیں ہے',
      'time': 'وقت',
      'recurring': 'بار بار آنے والے',
      'recurringExpenses': 'بار بار آنے والے خرچے',
      'addRecurring': 'بار بار آنے والا خرچ شامل کریں',
      'editRecurring': 'بار بار آنے والا خرچ تبدیل کریں',
      'recurringName': 'نام',
      'dayOfMonth': 'مہینے کی تاریخ',
      'recurringDayLabel': 'ہر مہینے کی {d} تاریخ',
      'recurringPostedToday': 'آج {n} بار بار آنے والا خرچ شامل ہوا',
      'noRecurring': 'ابھی کوئی بار بار آنے والا خرچ نہیں۔',
      'deleteRecurringConfirm':
          'یہ بار بار آنے والا خرچ حذف کریں؟ یہ آنے والے مہینوں میں شامل نہیں ہوگا۔',
      'pause': 'روک دیں',
      'resume': 'دوبارہ شروع کریں',
      'paused': 'روکا ہوا',
      'nextPostDate': 'اگلی تاریخ: {date}',
      'backupExport': 'بیک اپ اور ایکسپورٹ',
      'exportBackup': 'بیک اپ ایکسپورٹ کریں (JSON)',
      'exportExpensesCsv': 'اخراجات ایکسپورٹ کریں (CSV)',
      'importBackup': 'بیک اپ درآمد کریں',
      'importBackupConfirm':
          'درآمد کرنے سے آپ کا موجودہ تمام ڈیٹا بیک اپ سے بدل جائے گا۔ جاری رکھیں؟',
      'importSuccess': 'بیک اپ درآمد ہو گیا۔',
      'importFailed':
          'یہ فائل درآمد نہیں ہو سکی۔ یقین کریں کہ یہ حساب کتاب کا بیک اپ ہے۔',
      'backupInfo':
          'بیک اپ میں سب کچھ ہوتا ہے — بجٹ، خرچے، ادھار، یاد دہانیاں، بار بار آنے والے خرچے، بچت کے اہداف، زمرہ جات کی حدیں اور آپ کے زکوٰۃ کیلکولیٹر کے اعداد۔ آپ کا پاس ورڈ کبھی شامل نہیں ہوتا۔',
      'importCsv': 'اخراجات درآمد کریں (CSV)',
      'csvImportTitle': 'CSV درآمد کریں',
      'chooseCsvFile': 'CSV فائل چنیں',
      'csvImportInfo':
          'حساب کتاب سے ایکسپورٹ کی گئی CSV فائل سے اخراجات درآمد کریں (تاریخ، عنوان، زمرہ، بجٹ، رقم، نوٹ)۔ ہر قطار اس بجٹ میں جائے گی جس کا نام فائل میں ہے، ورنہ اس بجٹ میں۔',
      'csvReadyToImport': '{count} اخراجات درآمد کے لیے تیار ہیں',
      'csvSkippedRows': '{count} قطاریں چھوڑ دی گئیں',
      'csvImportButton': '{count} اخراجات درآمد کریں',
      'csvImported': '{count} اخراجات درآمد ہو گئے',
      'csvNotACsv': 'یہ فائل حساب کتاب کی اخراجات والی CSV نہیں ہے',
      'csvCouldNotRead': 'یہ فائل پڑھی نہیں جا سکی',
      'csvChooseDifferent': 'کوئی اور فائل چنیں',
      'csvNoRows': 'اس فائل میں کوئی خرچ نہیں ملا',
      'csvSkipWrongColumns': 'کالموں کی تعداد غلط ہے',
      'csvSkipEmptyTitle': 'عنوان خالی ہے',
      'csvSkipBadDate': 'تاریخ غلط ہے',
      'csvSkipBadAmount': 'رقم غلط ہے',
      'csvSkipUnknownCategory': 'نامعلوم زمرہ',
      'csvSkipAlreadyImported': 'پہلے سے موجود ہے',
      'savingsGoals': 'بچت کے اہداف',
      'addGoal': 'بچت کا ہدف شامل کریں',
      'editGoal': 'بچت کا ہدف تبدیل کریں',
      'goalName': 'ہدف کا نام',
      'goalNameHint': 'مثلاً عمرہ، نئی بائیک، ہنگامی فنڈ',
      'targetAmount': 'ہدف رقم',
      'savedAmount': 'بچت شدہ',
      'deadline': 'آخری تاریخ (اختیاری)',
      'noDeadline': 'کوئی آخری تاریخ نہیں',
      'addMoney': 'رقم شامل کریں',
      'noGoals': 'ابھی کوئی بچت کا ہدف نہیں۔',
      'goalReached': 'ہدف مکمل!',
      'deleteGoalConfirm':
          'یہ بچت کا ہدف حذف کریں؟ پہلے شامل کی گئی رقم آپ کے اخراجات میں رہے گی۔',
      'enterGoalName': 'ہدف کا نام درج کریں۔',
      'goalNeedsBudget':
          'پہلے بجٹ سیٹ کریں — ہدف میں رقم شامل کرنا آپ کے بجٹ کے خلاف درج ہوتا ہے۔',
      'monthlyReport': 'ماہانہ رپورٹ',
      'shareReport': 'رپورٹ شیئر کریں',
      'totalSpent': 'کل خرچ',
      'budgetVsActual': 'بجٹ بمقابلہ اصل خرچ',
      'loanMovement': 'ادھار کی نقل و حرکت',
      'received': 'موصول',
      'paid': 'ادا شدہ',
      'share': 'شیئر کریں',
      'enterValidAmount': '0 سے زیادہ درست رقم درج کریں۔',
      'copiedToClipboard': 'کلپ بورڈ پر کاپی ہو گیا۔',
      'pinLock': 'پن لاک',
      'setPin': 'پن سیٹ کریں',
      'enterPin': 'اپنا 4 ہندسوں کا پن درج کریں',
      'confirmPin': 'پن کی تصدیق کریں',
      'pinWrong': 'غلط پن۔ دوبارہ کوشش کریں۔',
      'pinMismatch': 'پن میل نہیں کھاتے۔',
      'pinMustBe4Digits': 'پن بالکل 4 ہندسوں کا ہونا چاہیے۔',
      'unlock': 'ان لاک کریں',
      'unlockApp': 'ایپ ان لاک کریں',
      'monthlyTrend': 'ماہانہ خرچ کا رجحان',
      'monthComparison': 'اس مہینے بمقابلہ پچھلا مہینہ',
      'thisMonth': 'اس مہینے',
      'lastMonth': 'پچھلا مہینہ',
      'moreThanLastMonth':
          'پچھلے مہینے سے {amount} زیادہ ({percent}٪)',
      'lessThanLastMonth': 'پچھلے مہینے سے {amount} کم ({percent}٪)',
      'sameAsLastMonth': 'پچھلے مہینے جتنا ہی',
      'noSpendingLastMonth': 'پچھلے مہینے کوئی خرچ نہیں تھا',
      'biggestIncrease': 'سب سے زیادہ اضافہ',
      'noIncrease': 'اس مہینے کسی زمرے میں اضافہ نہیں ہوا',
      'yearlyOverview': 'اس سال ایک نظر میں',
      'yearTotal': 'اس سال کل خرچ',
      'averagePerMonth': 'اوسط فی مہینہ (خرچ والے مہینے)',
      'highestMonth': 'سب سے زیادہ خرچ والا مہینہ',
      'lowestMonth': 'سب سے کم خرچ والا مہینہ',
      'noSpendingThisYear': 'اس سال ابھی کوئی خرچ درج نہیں ہوا۔',
      'monthsWithSpending': '12 میں سے {n} مہینوں میں خرچ ہوا',
      'dailySpending': 'روزانہ خرچ',
      'busiestDay': 'سب سے زیادہ خرچ والا دن',
        'capsThisMonth': 'اس مہینے کی حدود',
      'duplicate': 'نقل بنائیں',
      'expenseDuplicated': 'خرچہ آج کی تاریخ کے ساتھ دوبارہ شامل کر دیا گیا۔',
      'noteLabel': 'نوٹ (اختیاری)',
      'noteHint': 'نوٹ لکھیں، مثلاً کہاں سے خریدا…',
      'monthlyCap': 'ماہانہ حد',
      'setCategoryCap': 'ماہانہ حد مقرر کریں',
      'editCategoryCap': 'ماہانہ حد تبدیل کریں',
      'removeCap': 'حد ہٹا دیں',
      'noCapSet': 'کوئی ماہانہ حد نہیں',
      'overCapBy': 'حد سے {amount} زیادہ',
      'manageCategories': 'زمرے منظم کریں',
      'addCategory': 'زمرہ شامل کریں',
      'enterCategoryName': 'زمرے کا نام درج کریں۔',
      'newCategoryHint': 'مثلاً کریانہ، پٹرول، اسکول کی فیس',
      'categoryAlreadyExists': 'اس نام کا زمرہ پہلے سے موجود ہے۔',
      'categoryInUse':
          'یہ زمرہ ابھی کسی خرچے یا بار بار آنے والے اصول میں استعمال ہو رہا ہے، اس لیے اسے حذف نہیں کیا جا سکتا۔',
      'renameCategory': 'زمرے کا نام بدلیں',
      'deleteCategory': 'زمرہ حذف کریں',
      'noCustomCategories':
          'ابھی کوئی ذاتی زمرہ نہیں — اوپر سے ایک شامل کریں۔',
      'builtInCategories': 'پہلے سے موجود',
      'yourCategories': 'آپ کے زمرے',
      'zakatCalculator': 'زکوٰۃ کیلکولیٹر',
      'zakatIntro':
          'جو کچھ آپ کے پاس ہے اور جو آپ پر واجب ہے، وہ درج کریں۔ سونے اور چاندی کی قیمت آپ خود درج کریں — آج کی قیمت دیکھ کر لکھیں۔',
      'zakatCash': 'نقد رقم اور بینک بیلنس (روپے)',
      'zakatGoldWeight': 'سونے کا وزن (گرام)',
      'zakatGoldRate': 'سونے کی قیمت فی گرام (روپے)',
      'zakatSilverWeight': 'چاندی کا وزن (گرام)',
      'zakatSilverRate': 'چاندی کی قیمت فی گرام (روپے)',
      'zakatTradeGoods': 'کاروباری مال کی قیمت (روپے)',
      'zakatReceivables': 'جو رقم آپ کو ملنی ہے (روپے)',
      'zakatDebts': 'جو قرض آپ نے دینا ہے (روپے)',
      'zakatNisabBasis': 'نصاب کی بنیاد',
      'zakatGoldNisab': 'سونے کا نصاب (87.48 گرام)',
      'zakatSilverNisab': 'چاندی کا نصاب (612.36 گرام)',
      'zakatWealth': 'کل قابلِ زکوٰۃ مال',
      'zakatNisabThreshold': 'نصاب کی حد',
      'zakatDue': 'زکوٰۃ واجب ہے',
      'zakatBelowNisab': 'نصاب سے کم ہے — زکوٰۃ واجب نہیں',
      'zakatAmount': 'زکوٰۃ کی رقم (2.5٪)',
      'zakatEnterGoldRate':
          'نتیجہ دیکھنے کے لیے سونے کی فی گرام قیمت درج کریں۔',
      'zakatEnterSilverRate':
          'نتیجہ دیکھنے کے لیے چاندی کی فی گرام قیمت درج کریں۔',
      'zakatInvalidNumber': 'درست عدد درج کریں (0 یا اس سے زیادہ)۔',
      'zakatDisclaimer':
          'یہ حساب میں مدد کے لیے ایک اندازہ ہے۔ اپنی درست صورتِ حال کے لیے کسی عالم سے مشورہ کریں۔',
      'cashFlowPrediction': 'نقد بہاؤ کی پیش گوئی',
      'projectedMonthEnd': 'مہینے کے آخر تک متوقع خرچ',
      'dailyAverage': 'یومیہ اوسط',
      'budgetRunsOut': 'بجٹ ختم ہو جائے گا',
      'onTrack': 'سب ٹھیک ہے — آپ کا بجٹ مہینہ بھر چلے گا۔',
      'willRunOut': 'اس رفتار سے آپ کا بجٹ مہینے کے اختتام سے پہلے ختم ہو جائے گا۔',
      'noExpensesPrediction': 'پیش گوئی دیکھنے کے لیے خرچ شامل کریں۔',
      'editExpense': 'خرچ تبدیل کریں',
      'searchExpenses': 'خرچ تلاش کریں',
      'searchHint': 'عنوان سے تلاش کریں…',
      'allCategories': 'تمام زمرے',
      'updateExpense': 'خرچ اپ ڈیٹ کریں',
      'noMatchingExpenses': 'تلاش سے کوئی خرچ نہیں ملا۔',
      'showingExpenses': 'کل {total} اخراجات میں سے {shown} دکھائے جا رہے ہیں',
      'shareFilteredList': 'فلٹر شدہ فہرست شیئر کریں',
    },
    categoryNames: {
      'Food': 'کھانا',
      'Transport': 'نقل و حمل',
      'Bills': 'بل',
      'Shopping': 'خریداری',
      'Health': 'صحت',
      'Education': 'تعلیم',
      'Other': 'دیگر',
    },
  ),
];

/// Look up a locale by code; falls back to English for unknown codes.
AppLocale localeByCode(String code) {
  for (final locale in appLocales) {
    if (locale.code == code) return locale;
  }
  return appLocales.first;
}
