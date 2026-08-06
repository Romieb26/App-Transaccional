import '../entities/expense_entity.dart';

abstract class ExpenseRepository {

  Future<List<ExpenseEntity>>
  getExpenses();

  Future<void> createExpense(
      ExpenseEntity expense,
      );

  Future<void> updateExpense(
      String id,
      ExpenseEntity expense,
      );

  Future<void> deleteExpense(
      String id,
      );
}