import '../../domain/entities/expense_entity.dart';
import '../../domain/repositories/expense_repository.dart';
import '../datasource/expense_remote_datasource.dart';

import '../models/expense_model.dart';

class ExpenseRepositoryImpl
    implements ExpenseRepository {

  final ExpenseRemoteDatasource
  datasource;

  ExpenseRepositoryImpl(
      this.datasource,
      );

  @override
  Future<List<ExpenseEntity>>
  getExpenses() async {

    return await datasource
        .getExpenses();
  }

  @override
  Future<void> createExpense(
      ExpenseEntity expense,
      ) async {

    final model = ExpenseModel(

      id: expense.id,

      title: expense.title,

      amount: expense.amount,

      category: expense.category,

      paidBy: expense.paidBy,
    );

    await datasource.createExpense(
      model,
    );
  }

  @override
  Future<void> updateExpense(
      String id,
      ExpenseEntity expense,
      ) async {

    final model = ExpenseModel(

      id: id,

      title: expense.title,

      amount: expense.amount,

      category: expense.category,

      paidBy: expense.paidBy,
    );

    await datasource.updateExpense(
      model,
    );
  }

  @override
  Future<void> deleteExpense(
      String id,
      ) async {

    await datasource.deleteExpense(
      id,
    );
  }
}