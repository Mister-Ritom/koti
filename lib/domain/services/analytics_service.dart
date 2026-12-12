import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/database/app_database.dart';
import '../../providers/transaction_providers.dart';
import '../../providers/currency_provider.dart';

final monthlyAnalyticsProvider = Provider.family<AsyncValue<MonthlyReport>, DateTime>((ref, month) {
  final transactionsAsync = ref.watch(transactionsProvider);
  final currency = ref.watch(currencyProvider);

  return transactionsAsync.whenData((transactions) {
    return AnalyticsService.generateMonthlyReport(transactions, month, currency);
  });
});

class MonthlyReport {
  final DateTime month;
  final double totalIncome;
  final double totalExpense;
  final double netChange;
  final Map<String, double> categoryBreakdown;
  final Map<int, double> dailySpending;
  final List<String> insights;
  final Transaction? largestExpense;
  final int totalTransactions;
  final double averageDailySpend;

  MonthlyReport({
    required this.month,
    required this.totalIncome,
    required this.totalExpense,
    required this.netChange,
    required this.categoryBreakdown,
    required this.dailySpending,
    required this.insights,
    required this.totalTransactions,
    required this.averageDailySpend,
    this.largestExpense,
  });
}

class AnalyticsService {
  static MonthlyReport generateMonthlyReport(
    List<Transaction> allTransactions,
    DateTime month,
    String currency,
  ) {
    final start = DateTime(month.year, month.month, 1);
    final end = DateTime(month.year, month.month + 1, 0, 23, 59, 59);

    final monthTransactions = allTransactions.where((t) =>
      t.date.isAfter(start.subtract(const Duration(seconds: 1))) &&
      t.date.isBefore(end.add(const Duration(seconds: 1)))
    ).toList();

    double income = 0;
    double expense = 0;
    Map<String, double> categories = {};
    Map<int, double> daily = {};
    Transaction? largest;
    int expenseCount = 0;

    for (final t in monthTransactions) {
      if (t.type == 'income') {
        income += t.amount;
      } else {
        expense += t.amount;
        expenseCount++;

        final label = (t.merchant != null && t.merchant!.isNotEmpty) ? t.merchant! : t.description;
        categories[label] = (categories[label] ?? 0) + t.amount;

        final day = t.date.day;
        daily[day] = (daily[day] ?? 0) + t.amount;

        if (largest == null || t.amount > largest.amount) {
          largest = t;
        }
      }
    }

    final sortedCategories = Map.fromEntries(
      categories.entries.toList()..sort((a, b) => b.value.compareTo(a.value)),
    );

    final now = DateTime.now();
    final daysPassed = (month.year == now.year && month.month == now.month)
        ? now.day
        : end.day;
    final avgDaily = daysPassed > 0 ? (expense / daysPassed) : 0.0;

    final List<String> insights = [];

    if (expense > income && income > 0) {
      insights.add("You've spent $currency${(expense - income).toStringAsFixed(2)} more than you brought in this month.");
    } else if (income > expense) {
      insights.add("You are running a surplus of $currency${(income - expense).toStringAsFixed(2)} this month.");
    }

    if (avgDaily > 0) {
      insights.add("You are spending an average of $currency${avgDaily.toStringAsFixed(2)} per day.");
    }

    if (expenseCount > 0) {
      insights.add("You made $expenseCount purchase${expenseCount == 1 ? '' : 's'} this month.");
    }

    if (largest != null) {
      final label = (largest.merchant != null && largest.merchant!.isNotEmpty) ? largest.merchant! : largest.description;
      insights.add("Your largest single expense was $currency${largest.amount.toStringAsFixed(2)} at $label.");
    }

    if (daily.isNotEmpty) {
      final busiestDay = daily.entries.reduce((a, b) => a.value > b.value ? a : b);
      if (busiestDay.value > (avgDaily * 2)) {
        insights.add("Your highest spending day was the ${busiestDay.key}th at $currency${busiestDay.value.toStringAsFixed(2)}.");
      }
    }

    return MonthlyReport(
      month: month,
      totalIncome: income,
      totalExpense: expense,
      netChange: income - expense,
      categoryBreakdown: sortedCategories,
      dailySpending: daily,
      insights: insights,
      totalTransactions: monthTransactions.length,
      averageDailySpend: avgDaily,
      largestExpense: largest,
    );
  }
}
