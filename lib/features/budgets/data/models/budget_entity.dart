import 'package:isar/isar.dart';

part 'budget_entity.g.dart';

@collection
class BudgetEntity {
  Id id = Isar.autoIncrement;

  @Index(unique: true)
  late String categoryName; // 'Total' for overall budget or specific category name

  late double amountLimit;

  late DateTime startDate;

  late String period; // 'monthly', 'weekly', etc.

  String? colorHex;
}
