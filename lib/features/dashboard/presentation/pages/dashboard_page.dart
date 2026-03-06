import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:intl/intl.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../transactions/presentation/providers/transactions_provider.dart';
import '../../../transactions/data/models/transaction_entity.dart';
import '../../../transactions/presentation/pages/add_transaction_page.dart';
import '../pages/budget_page.dart';
import '../pages/send_page.dart';
import '../../../transactions/presentation/pages/transactions_history_page.dart';
import '../widgets/quick_action_item.dart';
import '../../../../core/services/notification_listener_service.dart';

class DashboardPage extends ConsumerWidget {
  static const route = '/dashboard';
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final transactionsAsync = ref.watch(recentTransactionsProvider);
    final statsAsync = ref.watch(transactionStatsProvider);

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          child: CustomScrollView(
            slivers: [
              SliverToBoxAdapter(child: SizedBox(height: 20.h)),
              // Header
              SliverToBoxAdapter(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Welcome back,',
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                        Text(
                          'Shithin',
                          style: Theme.of(
                            context,
                          ).textTheme.titleLarge?.copyWith(fontSize: 24.sp),
                        ),
                      ],
                    ),
                    IconButton(
                      onPressed: () {
                        // For testing: add seed data
                        _seedData(ref);
                      },
                      icon: Container(
                        padding: EdgeInsets.all(12.w),
                        decoration: BoxDecoration(
                          color: AppColors.surface,
                          borderRadius: BorderRadius.circular(16.r),
                          border: Border.all(color: Colors.white10),
                        ),
                        child: const Icon(Icons.notifications_outlined),
                      ),
                    ),
                  ],
                ).animate().fadeIn(duration: 600.ms).slideX(begin: -0.1),
              ),

              SliverToBoxAdapter(child: SizedBox(height: 32.h)),

              // Balance Card
              SliverToBoxAdapter(
                child: statsAsync.when(
                  data: (stats) =>
                      Container(
                        padding: EdgeInsets.all(24.w),
                        decoration: BoxDecoration(
                          gradient: AppColors.primaryGradient,
                          borderRadius: BorderRadius.circular(32.r),
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.primary.withValues(alpha: 0.3),
                              blurRadius: 20,
                              offset: const Offset(0, 10),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Total Balance',
                                  style: TextStyle(
                                    color: Colors.white70,
                                    fontSize: 16.sp,
                                  ),
                                ),
                                const Icon(
                                  Icons.more_horiz,
                                  color: Colors.white,
                                ),
                              ],
                            ),
                            SizedBox(height: 12.h),
                            Text(
                              NumberFormat.currency(
                                symbol: '₹ ',
                                decimalDigits: 2,
                              ).format(stats['balance'] ?? 0),
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 32.sp,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 1,
                              ),
                            ),
                            SizedBox(height: 32.h),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                _buildBalanceInfo(
                                  'Income',
                                  NumberFormat.currency(
                                    symbol: '₹ ',
                                    decimalDigits: 0,
                                  ).format(stats['income'] ?? 0),
                                  Icons.arrow_upward,
                                ),
                                Container(
                                  width: 1,
                                  height: 40,
                                  color: Colors.white24,
                                ),
                                _buildBalanceInfo(
                                  'Expenses',
                                  NumberFormat.currency(
                                    symbol: '₹ ',
                                    decimalDigits: 0,
                                  ).format(stats['expense'] ?? 0),
                                  Icons.arrow_downward,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ).animate().scale(
                        duration: 500.ms,
                        curve: Curves.easeOutBack,
                      ),
                  loading: () =>
                      const Center(child: CircularProgressIndicator()),
                  error: (err, stack) => Center(child: Text('Error: $err')),
                ),
              ),

              SliverToBoxAdapter(child: SizedBox(height: 40.h)),

              SliverToBoxAdapter(child: _buildAutoAddStatus(context)),

              // Quick Actions
              SliverToBoxAdapter(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Quick Actions',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    InkWell(
                      onTap: () {},
                      child: Text(
                        'See All',
                        style: TextStyle(
                          color: AppColors.primary,
                          fontSize: 14.sp,
                        ),
                      ),
                    ),
                  ],
                ).animate().fadeIn(delay: 400.ms),
              ),

              SliverToBoxAdapter(child: SizedBox(height: 16.h)),

              SliverToBoxAdapter(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    QuickActionItem(
                      icon: Icons.add,
                      label: 'Add',
                      color: AppColors.accent,
                      onTap: () => Navigator.pushNamed(
                        context,
                        AddTransactionPage.route,
                      ),
                    ),
                    QuickActionItem(
                      icon: Icons.send_outlined,
                      label: 'Send',
                      color: AppColors.primary,
                      onTap: () => Navigator.pushNamed(context, SendPage.route),
                    ),
                    QuickActionItem(
                      icon: Icons.pie_chart_outline,
                      label: 'Budget',
                      color: Colors.orange,
                      onTap: () =>
                          Navigator.pushNamed(context, BudgetPage.route),
                    ),
                    QuickActionItem(
                      icon: Icons.history,
                      label: 'History',
                      color: Colors.blueGrey,
                      onTap: () => Navigator.pushNamed(
                        context,
                        TransactionsHistoryPage.route,
                      ),
                    ),
                  ],
                ).animate().fadeIn(delay: 500.ms).slideY(begin: 0.1),
              ),

              SliverToBoxAdapter(child: SizedBox(height: 40.h)),

              // Recent Transactions
              SliverToBoxAdapter(
                child: Text(
                  'Recent Transactions',
                  style: Theme.of(context).textTheme.titleLarge,
                ).animate().fadeIn(delay: 600.ms),
              ),

              transactionsAsync.when(
                data: (transactions) {
                  if (transactions.isEmpty) {
                    return SliverToBoxAdapter(
                      child: Padding(
                        padding: EdgeInsets.only(top: 40.h),
                        child: Center(
                          child: Column(
                            children: [
                              Icon(
                                Icons.receipt_long_outlined,
                                size: 64.w,
                                color: Colors.white24,
                              ),
                              SizedBox(height: 16.h),
                              Text(
                                'No transactions yet',
                                style: TextStyle(color: AppColors.textTertiary),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  }
                  return SliverList(
                    delegate: SliverChildBuilderDelegate((context, index) {
                      final tx = transactions[index];
                      return _buildTransactionItem(tx)
                          .animate(delay: (800 + (index * 100)).ms)
                          .fadeIn()
                          .slideX(begin: 0.05);
                    }, childCount: transactions.length),
                  );
                },
                loading: () => const SliverToBoxAdapter(
                  child: Center(child: CircularProgressIndicator()),
                ),
                error: (err, stack) => SliverToBoxAdapter(
                  child: Center(child: Text('Error: $err')),
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar:
          Container(
            padding: EdgeInsets.symmetric(vertical: 20.h),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(32.r),
                topRight: Radius.circular(32.r),
              ),
              border: Border.all(color: Colors.white10),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Icon(Icons.home_filled, color: AppColors.primary, size: 28.w),
                Icon(
                  Icons.bar_chart_rounded,
                  color: AppColors.textTertiary,
                  size: 28.w,
                ),
                InkWell(
                  onTap: () {
                    // TODO: Open Add Transaction Screen
                  },
                  child: Container(
                    padding: EdgeInsets.all(12.w),
                    decoration: const BoxDecoration(
                      color: AppColors.primary,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(Icons.add, color: Colors.white, size: 32.w),
                  ),
                ),
                Icon(
                  Icons.account_balance_wallet_outlined,
                  color: AppColors.textTertiary,
                  size: 28.w,
                ),
                Icon(
                  Icons.person_outline,
                  color: AppColors.textTertiary,
                  size: 28.w,
                ),
              ],
            ),
          ).animate().slideY(
            begin: 1,
            duration: 800.ms,
            curve: Curves.easeOutCubic,
          ),
    );
  }

  Widget _buildBalanceInfo(String label, String amount, IconData icon) {
    return Row(
      children: [
        Container(
          padding: EdgeInsets.all(8.w),
          decoration: BoxDecoration(
            color: Colors.white24,
            borderRadius: BorderRadius.circular(12.r),
          ),
          child: Icon(icon, color: Colors.white, size: 16.w),
        ),
        SizedBox(width: 12.w),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: const TextStyle(color: Colors.white70, fontSize: 12),
            ),
            Text(
              amount,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildTransactionItem(TransactionEntity tx) {
    final isIncome = tx.type == 'income';
    final color = isIncome ? AppColors.success : AppColors.error;

    return Container(
      margin: EdgeInsets.only(top: 16.h),
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(24.r),
        border: Border.all(color: Colors.white10),
      ),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(12.w),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(16.r),
            ),
            child: Icon(
              isIncome ? Icons.arrow_downward : Icons.shopping_bag_outlined,
              color: color,
            ),
          ),
          SizedBox(width: 16.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  tx.title,
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  tx.categoryName,
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: AppColors.textTertiary,
                  ),
                ),
              ],
            ),
          ),
          Text(
            '${isIncome ? '+' : '-'} ₹ ${tx.amount.toStringAsFixed(0)}',
            style: TextStyle(
              fontSize: 16.sp,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
        ],
      ),
    );
  }

  void _seedData(WidgetRef ref) async {
    final repo = ref.read(transactionRepositoryProvider);

    final sampleTransactions = [
      TransactionEntity()
        ..title = 'Salary'
        ..amount = 85000
        ..type = 'income'
        ..categoryName = 'Job'
        ..date = DateTime.now(),
      TransactionEntity()
        ..title = 'Zomato'
        ..amount = 450
        ..type = 'expense'
        ..categoryName = 'Food'
        ..date = DateTime.now().subtract(const Duration(hours: 2)),
      TransactionEntity()
        ..title = 'Netflix'
        ..amount = 199
        ..type = 'expense'
        ..categoryName = 'Subscription'
        ..date = DateTime.now().subtract(const Duration(days: 1)),
    ];

    for (var tx in sampleTransactions) {
      await repo.addTransaction(tx);
    }
  }

  Widget _buildAutoAddStatus(BuildContext context) {
    return FutureBuilder<bool>(
      future: NotificationListenerService.isListenerEnabled(),
      builder: (context, snapshot) {
        final isEnabled = snapshot.data ?? false;

        return Container(
          margin: EdgeInsets.only(top: 24.h),
          padding: EdgeInsets.all(20.w),
          decoration: BoxDecoration(
            color: isEnabled
                ? AppColors.success.withValues(alpha: 0.1)
                : AppColors.accent.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(24.r),
            border: Border.all(
              color: isEnabled
                  ? AppColors.success.withValues(alpha: 0.3)
                  : AppColors.accent.withValues(alpha: 0.3),
            ),
          ),
          child: Row(
            children: [
              Container(
                padding: EdgeInsets.all(12.w),
                decoration: BoxDecoration(
                  color: isEnabled ? AppColors.success : AppColors.accent,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  isEnabled ? Icons.auto_awesome : Icons.auto_awesome_outlined,
                  color: Colors.white,
                  size: 20.w,
                ),
              ),
              SizedBox(width: 16.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      isEnabled ? 'Auto-Add Active' : 'Enable Auto-Add',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 16.sp,
                      ),
                    ),
                    Text(
                      isEnabled
                          ? 'Naturally logging your UPI payments.'
                          : 'Automatically log payments from GPay, PhonePe...',
                      style: TextStyle(
                        color: AppColors.textSecondary,
                        fontSize: 12.sp,
                      ),
                    ),
                  ],
                ),
              ),
              if (!isEnabled)
                TextButton(
                  onPressed: () =>
                      NotificationListenerService.openListenerSettings(),
                  child: const Text('Setup'),
                ),
            ],
          ),
        );
      },
    );
  }
}
