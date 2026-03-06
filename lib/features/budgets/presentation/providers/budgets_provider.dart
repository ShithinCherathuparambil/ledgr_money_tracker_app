import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../../core/providers/isar_provider.dart';
import '../../data/repositories/budget_repository_impl.dart';
import '../../domain/repositories/budget_repository.dart';
import '../../data/models/budget_entity.dart';
import '../../../transactions/presentation/providers/transactions_provider.dart';

part 'budgets_provider.g.dart';

@Riverpod(keepAlive: true)
BudgetRepository budgetRepository(BudgetRepositoryRef ref) {
  final isar = ref.watch(isarProvider).requireValue;
  return BudgetRepositoryImpl(isar);
}

@riverpod
class Budgets extends _$Budgets {
  @override
  Future<List<BudgetEntity>> build() async {
    final repo = ref.watch(budgetRepositoryProvider);
    return repo.getBudgets();
  }

  Future<void> addBudget(BudgetEntity budget) async {
    final repo = ref.read(budgetRepositoryProvider);
    await repo.addBudget(budget);
    ref.invalidateSelf();
  }

  Future<void> deleteBudget(int id) async {
    final repo = ref.read(budgetRepositoryProvider);
    await repo.deleteBudget(id);
    ref.invalidateSelf();
  }
}

@riverpod
Future<Map<String, double>> budgetSpending(BudgetSpendingRef ref) async {
  final transactions = await ref.watch(transactionsProvider.future);

  // Calculate spending per category for the current month
  final now = DateTime.now();
  final currentMonthSpending = <String, double>{};

  for (final tx in transactions) {
    if (tx.date.month == now.month &&
        tx.date.year == now.year &&
        tx.type == 'expense') {
      currentMonthSpending[tx.categoryName] =
          (currentMonthSpending[tx.categoryName] ?? 0) + tx.amount;
      currentMonthSpending['Total'] =
          (currentMonthSpending['Total'] ?? 0) + tx.amount;
    }
  }

  return currentMonthSpending;
}
