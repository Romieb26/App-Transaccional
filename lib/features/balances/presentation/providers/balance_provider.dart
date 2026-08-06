import 'package:flutter/material.dart';

import '../../domain/entities/balance_entity.dart';
import '../../../expenses/domain/entities/expense_entity.dart';
import '../../../roommates/domain/entities/roommate_entity.dart';

/// Calcula, a partir de los gastos y roomies reales (ya traídos por sus
/// propios Providers), cuánto le corresponde pagar a cada quien y cuánto
/// lleva pagado, dividiendo el total en partes iguales.
class BalanceProvider extends ChangeNotifier {
  List<BalanceEntity> calculate(
    List<ExpenseEntity> expenses,
    List<RoommateEntity> roommates,
  ) {
    if (roommates.isEmpty) return [];

    final total = expenses.fold<double>(0, (sum, e) => sum + e.amount);
    final share = total / roommates.length;

    return roommates.map((r) {
      final paid = expenses
          .where((e) => e.paidBy == r.name)
          .fold<double>(0, (sum, e) => sum + e.amount);

      return BalanceEntity(user: r.name, amount: paid - share);
    }).toList();
  }
}
