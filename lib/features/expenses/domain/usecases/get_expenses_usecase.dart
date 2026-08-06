import '../entities/expense_entity.dart';

import '../repositories/expense_repository.dart';

class GetExpensesUsecase {

  final ExpenseRepository repository;

  GetExpensesUsecase(
      this.repository,
      );

  Future<List<ExpenseEntity>>
  call() async {

    return await repository
        .getExpenses();
  }
}