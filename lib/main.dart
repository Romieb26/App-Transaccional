import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'core/theme/app_theme.dart';

import 'features/auth/presentation/providers/auth_provider.dart';
import 'features/auth/presentation/pages/login_page.dart';

import 'features/expenses/data/datasource/expense_remote_datasource.dart';
import 'features/expenses/data/repositories/expense_repository_impl.dart';
import 'features/expenses/domain/usecases/get_expenses_usecase.dart';
import 'features/expenses/domain/usecases/create_expense_usecase.dart';
import 'features/expenses/domain/usecases/update_expense_usecase.dart';
import 'features/expenses/domain/usecases/delete_expense_usecase.dart';
import 'features/expenses/presentation/providers/expense_provider.dart';

import 'features/roommates/data/datasource/roommate_remote_datasource.dart';
import 'features/roommates/data/repositories/roommate_repository_impl.dart';
import 'features/roommates/domain/usecases/get_roommates_usecase.dart';
import 'features/roommates/domain/usecases/create_roommate_usecase.dart';
import 'features/roommates/domain/usecases/delete_roommate_usecase.dart';
import 'features/roommates/presentation/providers/roommate_provider.dart';

import 'features/balances/presentation/providers/balance_provider.dart';

import 'features/posts/data/datasources/post_remote_datasource.dart';
import 'features/posts/data/repositories/post_repository_impl.dart';
import 'features/posts/domain/usecases/get_posts_usecase.dart';
import 'features/posts/domain/usecases/create_post_usecase.dart';
import 'features/posts/domain/usecases/update_post_usecase.dart';
import 'features/posts/domain/usecases/delete_post_usecase.dart';
import 'features/posts/presentation/providers/post_provider.dart';

void main() {
  // Expenses: datasource -> repository -> usecases
  final expenseDatasource = ExpenseRemoteDatasource();
  final expenseRepository = ExpenseRepositoryImpl(expenseDatasource);

  // Roommates: datasource -> repository -> usecases
  final roommateDatasource = RoommateRemoteDatasource();
  final roommateRepository = RoommateRepositoryImpl(roommateDatasource);

  // Posts (JSONPlaceholder): datasource -> repository -> usecases
  final postDatasource = PostRemoteDatasource();
  final postRepository = PostRepositoryImpl(postDatasource);

  runApp(
    MyApp(
      expenseRepository: expenseRepository,
      roommateRepository: roommateRepository,
      postRepository: postRepository,
    ),
  );
}

class MyApp extends StatelessWidget {
  final ExpenseRepositoryImpl expenseRepository;
  final RoommateRepositoryImpl roommateRepository;
  final PostRepositoryImpl postRepository;

  const MyApp({
    super.key,
    required this.expenseRepository,
    required this.roommateRepository,
    required this.postRepository,
  });

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => ExpenseProvider(
            getExpensesUsecase: GetExpensesUsecase(expenseRepository),
            createExpenseUsecase: CreateExpenseUsecase(expenseRepository),
            updateExpenseUsecase: UpdateExpenseUsecase(expenseRepository),
            deleteExpenseUsecase: DeleteExpenseUsecase(expenseRepository),
          ),
        ),

        ChangeNotifierProvider(
          create: (_) => RoommateProvider(
            getRoommatesUsecase: GetRoommatesUsecase(roommateRepository),
            createRoommateUsecase: CreateRoommateUsecase(roommateRepository),
            deleteRoommateUsecase: DeleteRoommateUsecase(roommateRepository),
          ),
        ),

        ChangeNotifierProvider(
          create: (_) => BalanceProvider(),
        ),

        ChangeNotifierProvider(
          create: (_) => PostProvider(
            getPostsUsecase: GetPostsUsecase(postRepository),
            createPostUsecase: CreatePostUsecase(postRepository),
            updatePostUsecase: UpdatePostUsecase(postRepository),
            deletePostUsecase: DeletePostUsecase(postRepository),
          ),
        ),

        ChangeNotifierProvider(
          create: (_) => AuthProvider(),
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'RoomieSplit',
        theme: AppTheme.lightTheme,

        // Pantalla inicial
        home: const LoginPage(),
      ),
    );
  }
}
