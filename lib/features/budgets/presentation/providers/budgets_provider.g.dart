// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'budgets_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$budgetRepositoryHash() => r'e39509a6668b349962c3ff7a168fc222cef778e6';

/// See also [budgetRepository].
@ProviderFor(budgetRepository)
final budgetRepositoryProvider = Provider<BudgetRepository>.internal(
  budgetRepository,
  name: r'budgetRepositoryProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$budgetRepositoryHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef BudgetRepositoryRef = ProviderRef<BudgetRepository>;
String _$budgetSpendingHash() => r'33533fefa36d805dff8bc042ad531260614f213c';

/// See also [budgetSpending].
@ProviderFor(budgetSpending)
final budgetSpendingProvider =
    AutoDisposeFutureProvider<Map<String, double>>.internal(
  budgetSpending,
  name: r'budgetSpendingProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$budgetSpendingHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef BudgetSpendingRef = AutoDisposeFutureProviderRef<Map<String, double>>;
String _$budgetsHash() => r'fb98b4fa6d908ab3f883daeabf77dd4dfff4de48';

/// See also [Budgets].
@ProviderFor(Budgets)
final budgetsProvider =
    AutoDisposeAsyncNotifierProvider<Budgets, List<BudgetEntity>>.internal(
  Budgets.new,
  name: r'budgetsProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$budgetsHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$Budgets = AutoDisposeAsyncNotifier<List<BudgetEntity>>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
