import 'package:isar/isar.dart';
import 'package:path_provider/path_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../features/transactions/data/models/transaction_entity.dart';
import '../../features/transactions/data/models/category_entity.dart';
import '../../features/budgets/data/models/budget_entity.dart';

part 'isar_provider.g.dart';

@Riverpod(keepAlive: true)
Future<Isar> isar(IsarRef ref) async {
  final dir = await getApplicationDocumentsDirectory();
  return Isar.open([
    TransactionEntitySchema,
    CategoryEntitySchema,
    BudgetEntitySchema,
  ], directory: dir.path);
}
