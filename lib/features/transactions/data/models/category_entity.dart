import 'package:isar/isar.dart';

part 'category_entity.g.dart';

@collection
class CategoryEntity {
  Id id = Isar.autoIncrement;

  @Index(unique: true)
  late String name;

  late String icon; // Icon name or SVG path

  late int colorValue; // ARGB int
}
