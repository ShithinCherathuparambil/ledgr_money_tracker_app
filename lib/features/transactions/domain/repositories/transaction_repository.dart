import '../../data/models/transaction_entity.dart';

abstract class TransactionRepository {
  Future<List<TransactionEntity>> getAllTransactions();
  Future<List<TransactionEntity>> getRecentTransactions({int limit = 5});
  Future<void> addTransaction(TransactionEntity transaction);
  Future<void> deleteTransaction(int id);
  Stream<List<TransactionEntity>> watchTransactions();
}
