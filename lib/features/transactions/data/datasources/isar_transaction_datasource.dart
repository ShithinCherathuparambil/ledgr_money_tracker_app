import 'package:isar/isar.dart';
import '../models/transaction_entity.dart';

class IsarTransactionDataSource {
  final Isar isar;

  IsarTransactionDataSource(this.isar);

  Future<List<TransactionEntity>> getAllTransactions() async {
    return await isar.transactionEntitys.where().sortByDateDesc().findAll();
  }

  Future<List<TransactionEntity>> getRecentTransactions({int limit = 5}) async {
    return await isar.transactionEntitys
        .where()
        .sortByDateDesc()
        .limit(limit)
        .findAll();
  }

  Future<void> addTransaction(TransactionEntity transaction) async {
    await isar.writeTxn(() async {
      await isar.transactionEntitys.put(transaction);
    });
  }

  Future<void> deleteTransaction(int id) async {
    await isar.writeTxn(() async {
      await isar.transactionEntitys.delete(id);
    });
  }

  Stream<List<TransactionEntity>> watchTransactions() {
    return isar.transactionEntitys.where().sortByDateDesc().watch(
      fireImmediately: true,
    );
  }
}
