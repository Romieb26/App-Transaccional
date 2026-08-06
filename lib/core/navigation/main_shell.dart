import 'package:flutter/material.dart';

import '../../features/expenses/presentation/pages/home_page.dart';
import '../../features/roommates/presentation/pages/roommates_page.dart';
import '../../features/balances/presentation/pages/balances_page.dart';
import '../../features/posts/presentation/pages/posts_page.dart';

/// Contenedor con navegación inferior que le da acceso real, dentro de
/// la app, a las 4 secciones: antes Roomies y Balances existían como
/// pantallas pero no había forma de llegar a ellas navegando.
class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _index = 0;

  final _pages = const [
    HomePage(),
    RoommatesPage(),
    BalancesPage(),
    PostsPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: _index, children: _pages),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (i) => setState(() => _index = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.receipt_long_outlined), selectedIcon: Icon(Icons.receipt_long), label: 'Gastos'),
          NavigationDestination(icon: Icon(Icons.people_outline), selectedIcon: Icon(Icons.people), label: 'Roomies'),
          NavigationDestination(icon: Icon(Icons.pie_chart_outline), selectedIcon: Icon(Icons.pie_chart), label: 'Balances'),
          NavigationDestination(icon: Icon(Icons.article_outlined), selectedIcon: Icon(Icons.article), label: 'Posts'),
        ],
      ),
    );
  }
}
