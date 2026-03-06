import '../../domain/repositories/transaction_repository.dart';
import '../datasources/isar_transaction_datasource.dart';
import '../models/transaction_entity.dart';

class TransactionRepositoryImpl implements TransactionRepository {
  final IsarTransactionDataSource _dataSource;

  TransactionRepositoryImpl(this._dataSource);

  @override
  Future<List<TransactionEntity>> getAllTransactions() {
    return _dataSource.getAllTransactions();
  }

  @override
  Future<List<TransactionEntity>> getRecentTransactions({int limit = 5}) {
    return _dataSource.getRecentTransactions(limit: limit);
  }

  @override
  Future<void> addTransaction(TransactionEntity transaction) {
    return _dataSource.addTransaction(transaction);
  }

  @override
  Future<void> deleteTransaction(int id) {
    return _dataSource.deleteTransaction(id);
  }

  @override
  Stream<List<TransactionEntity>> watchTransactions() {
    return _dataSource.watchTransactions();
  }
}
