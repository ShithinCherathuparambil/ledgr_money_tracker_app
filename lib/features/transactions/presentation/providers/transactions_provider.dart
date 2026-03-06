import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../../core/providers/isar_provider.dart';
import '../../data/datasources/isar_transaction_datasource.dart';
import '../../data/models/transaction_entity.dart';
import '../../data/repositories/transaction_repository_impl.dart';
import '../../domain/repositories/transaction_repository.dart';

part 'transactions_provider.g.dart';

@riverpod
TransactionRepository transactionRepository(TransactionRepositoryRef ref) {
  final isar = ref.watch(isarProvider).value!;
  final dataSource = IsarTransactionDataSource(isar);
  return TransactionRepositoryImpl(dataSource);
}

@riverpod
Stream<List<TransactionEntity>> recentTransactions(RecentTransactionsRef ref) {
  return ref.watch(transactionRepositoryProvider).watchTransactions();
}

@riverpod
class TransactionStats extends _$TransactionStats {
  @override
  Future<Map<String, double>> build() async {
    final transactions = await ref
        .watch(transactionRepositoryProvider)
        .getAllTransactions();

    double income = 0;
    double expense = 0;

    for (var tx in transactions) {
      if (tx.type == 'income') {
        income += tx.amount;
      } else {
        expense += tx.amount;
      }
    }

    return {'income': income, 'expense': expense, 'balance': income - expense};
  }
}

@riverpod
Future<List<TransactionEntity>> transactions(TransactionsRef ref) {
  return ref.watch(transactionRepositoryProvider).getAllTransactions();
}
