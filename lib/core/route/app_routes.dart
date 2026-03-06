import 'dart:io';

import 'package:flutter/cupertino.dart';
import '../../features/dashboard/presentation/pages/dashboard_page.dart';
import '../../features/dashboard/presentation/pages/budget_page.dart';
import '../../features/dashboard/presentation/pages/send_page.dart';
import '../../features/transactions/presentation/pages/transactions_history_page.dart';
import 'package:ledgr_money_tracker_app/features/transactions/presentation/pages/add_transaction_page.dart';
import 'slide_right_route.dart';

RouteFactory onAppGenerateRoute() => (settings) {
  Route<dynamic> getRoute(Widget child) {
    if (Platform.isIOS) {
      return CupertinoPageRoute(
        builder: (context) => child,
        settings: settings,
      );
    } else {
      return SlideRightRoute(child, settings.name);
    }
  }

  switch (settings.name) {
    case '/':
    case DashboardPage.route:
      return getRoute(const DashboardPage());
    case AddTransactionPage.route:
      return getRoute(const AddTransactionPage());
    case TransactionsHistoryPage.route:
      return getRoute(const TransactionsHistoryPage());
    case BudgetPage.route:
      return getRoute(const BudgetPage());
    case SendPage.route:
      return getRoute(const SendPage());

    default:
      return null;
  }
};
