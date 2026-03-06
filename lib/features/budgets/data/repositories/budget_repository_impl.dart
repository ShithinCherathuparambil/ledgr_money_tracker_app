import 'package:isar/isar.dart';
import '../models/budget_entity.dart';
import '../../domain/repositories/budget_repository.dart';

class BudgetRepositoryImpl implements BudgetRepository {
  final Isar isar;

  BudgetRepositoryImpl(this.isar);

  @override
  Future<List<BudgetEntity>> getBudgets() async {
    return await isar.budgetEntitys.where().findAll();
  }

  @override
  Future<void> addBudget(BudgetEntity budget) async {
    await isar.writeTxn(() async {
      await isar.budgetEntitys.put(budget);
    });
  }

  @override
  Future<void> updateBudget(BudgetEntity budget) async {
    await isar.writeTxn(() async {
      await isar.budgetEntitys.put(budget);
    });
  }

  @override
  Future<void> deleteBudget(int id) async {
    await isar.writeTxn(() async {
      await isar.budgetEntitys.delete(id);
    });
  }
}
