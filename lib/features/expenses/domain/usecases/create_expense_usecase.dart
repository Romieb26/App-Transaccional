import '../entities/expense_entity.dart';

import '../repositories/expense_repository.dart';

class CreateExpenseUsecase {

  final ExpenseRepository repository;

  CreateExpenseUsecase(
      this.repository,
      );

  Future<void> call(
      ExpenseEntity expense,
      ) async {

    await repository.createExpense(
      expense,
    );
  }
}