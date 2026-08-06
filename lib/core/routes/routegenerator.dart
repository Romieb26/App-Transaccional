import 'package:flutter/material.dart';
import '../../features/expenses/presentation/pages/home_page.dart';
import '../../features/expenses/presentation/pages/add_expense_page.dart';
import '../../features/roommates/presentation/pages/roommates_page.dart';
import '../../features/balances/presentation/pages/balances_page.dart';

class RouteGenerator {

  static Route<dynamic> generateRoute(
      RouteSettings settings,
      ) {

    switch (settings.name) {

      case '/':

        return MaterialPageRoute(

          builder: (_) =>
          const HomePage(),
        );

      case '/add-expense':

        return MaterialPageRoute(

          builder: (_) =>
          const AddExpensePage(),
        );

      case '/roommates':

        return MaterialPageRoute(

          builder: (_) =>
          const RoommatesPage(),
        );

      case '/balances':

        return MaterialPageRoute(

          builder: (_) =>
          const BalancesPage(),
        );

      default:

        return MaterialPageRoute(

          builder: (_) => Scaffold(

            body: Center(

              child: Text(
                'Route not found',
              ),
            ),
          ),
        );
    }
  }
}