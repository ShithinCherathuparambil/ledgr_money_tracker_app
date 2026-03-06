import 'package:isar/isar.dart';

part 'transaction_entity.g.dart';

@collection
class TransactionEntity {
  Id id = Isar.autoIncrement;

  late String title;

  late double amount;

  late DateTime date;

  late String categoryName;

  late String type; // 'income' or 'expense'

  String? merchant;

  String? note;
}
