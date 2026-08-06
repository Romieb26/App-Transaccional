import 'package:flutter/material.dart';
class AuthHeader extends StatelessWidget {
  const AuthHeader({super.key});
  @override
Widget build(BuildContext context) {
    return const Column(
children: [
  Icon(
Icons.home,
size: 80,
color: Colors.indigo,
),
SizedBox(height: 10),
Text(
'RoomieSplit', style: TextStyle(
fontSize: 32,
  fontWeight: FontWeight.bold,
),
),
],
    );
  }
}