import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'core/services/notification_listener_service.dart';
import 'core/utils/upi_parser.dart';
import 'features/transactions/data/models/transaction_entity.dart';
import 'features/transactions/presentation/providers/transactions_provider.dart';
import 'package:ledgr_money_tracker_app/core/route/app_routes.dart';
import 'core/providers/isar_provider.dart';
import 'core/theme/app_theme.dart';
import 'features/dashboard/presentation/pages/dashboard_page.dart';

void main() {
  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Ledgr',
          theme: AppTheme.darkTheme,
          onGenerateRoute: onAppGenerateRoute(),
          initialRoute: DashboardPage.route,
          builder: (context, navigator) {
            return FutureBuilder(
              future: _initializeIsar(ref),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.done) {
                  // Initialize Auto-Add logic once Isar is ready
                  _setupAutoAdd(ref);
                  return navigator!;
                } else if (snapshot.hasError) {
                  return Scaffold(
                    body: Center(
                      child: Text(
                        'Error initializing database: ${snapshot.error}',
                      ),
                    ),
                  );
                }
                return const Scaffold(
                  body: Center(child: CircularProgressIndicator()),
                );
              },
            );
          },
        );
      },
    );
  }

  Future<void> _initializeIsar(WidgetRef ref) async {
    // This will trigger the isarProvider and wait for initialization
    await ref.read(isarProvider.future);
  }

  void _setupAutoAdd(WidgetRef ref) {
    NotificationListenerService.setNotificationHandler((data) async {
      final text = data['text'] as String?;
      if (text == null) return;

      final parsedData = UpiParser.parse(text);
      if (parsedData != null) {
        try {
          final repo = ref.read(transactionRepositoryProvider);
          final transaction = TransactionEntity()
            ..title = parsedData['title']
            ..amount = parsedData['amount']
            ..type = parsedData['type']
            ..date = DateTime.now()
            ..categoryName = 'Other'
            ..merchant = parsedData['title'];

          await repo.addTransaction(transaction);
          // Refresh stats
          ref.invalidate(transactionStatsProvider);
        } catch (e) {
          debugPrint('Error saving auto-transaction: $e');
        }
      }
    });
  }
}
