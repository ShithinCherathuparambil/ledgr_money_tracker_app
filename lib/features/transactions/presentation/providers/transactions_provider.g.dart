// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'transactions_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$transactionRepositoryHash() =>
    r'b258f1b24d711fdc04ad668f7716e9d85e130eb1';

/// See also [transactionRepository].
@ProviderFor(transactionRepository)
final transactionRepositoryProvider =
    AutoDisposeProvider<TransactionRepository>.internal(
  transactionRepository,
  name: r'transactionRepositoryProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$transactionRepositoryHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef TransactionRepositoryRef
    = AutoDisposeProviderRef<TransactionRepository>;
String _$recentTransactionsHash() =>
    r'a50284e4014efb487c1e2dcce8b40d77148622f6';

/// See also [recentTransactions].
@ProviderFor(recentTransactions)
final recentTransactionsProvider =
    AutoDisposeStreamProvider<List<TransactionEntity>>.internal(
  recentTransactions,
  name: r'recentTransactionsProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$recentTransactionsHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef RecentTransactionsRef
    = AutoDisposeStreamProviderRef<List<TransactionEntity>>;
String _$transactionsHash() => r'857d6c4b5277dc64ffe50aea2d921dd4ff59c1e0';

/// See also [transactions].
@ProviderFor(transactions)
final transactionsProvider =
    AutoDisposeFutureProvider<List<TransactionEntity>>.internal(
  transactions,
  name: r'transactionsProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$transactionsHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef TransactionsRef = AutoDisposeFutureProviderRef<List<TransactionEntity>>;
String _$transactionStatsHash() => r'509b09d8454944d3d265fc37bbb535a5d9dfe3af';

/// See also [TransactionStats].
@ProviderFor(TransactionStats)
final transactionStatsProvider = AutoDisposeAsyncNotifierProvider<
    TransactionStats, Map<String, double>>.internal(
  TransactionStats.new,
  name: r'transactionStatsProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$transactionStatsHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$TransactionStats = AutoDisposeAsyncNotifier<Map<String, double>>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
