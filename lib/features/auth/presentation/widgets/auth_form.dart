import 'package:flutter/material.dart';

class AuthForm extends StatelessWidget {

  final TextEditingController
  emailController;

  final TextEditingController
  passwordController;

  final String buttonText;

  final VoidCallback onSubmit;

  final bool showNameField;

  final TextEditingController?
  nameController;

  const AuthForm({
    super.key,

    required this.emailController,

    required this.passwordController,

    required this.buttonText,

    required this.onSubmit,

    this.showNameField = false,

    this.nameController,
  });

  @override
  Widget build(BuildContext context) {

    return Column(

      children: [

        if (showNameField) ...[

          TextField(

            controller: nameController,

            decoration:
            const InputDecoration(
              labelText: 'Name',
            ),
          ),

          const SizedBox(height: 16),
        ],

        TextField(

          controller: emailController,

          decoration:
          const InputDecoration(
            labelText: 'Email',
          ),
        ),

        const SizedBox(height: 16),

        TextField(

          controller: passwordController,

          obscureText: true,

          decoration:
          const InputDecoration(
            labelText: 'Password',
          ),
        ),

        const SizedBox(height: 24),

        SizedBox(

          width: double.infinity,

          child: FilledButton(

            onPressed: onSubmit,

            child: Text(buttonText),
          ),
        ),
      ],
    );
  }
}