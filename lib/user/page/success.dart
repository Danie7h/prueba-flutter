import 'package:flutter/material.dart';

import 'package:register_user/routes/app_pages.dart';
import 'package:register_user/routes/app_routes.dart';
import 'package:register_user/user/ui/button/button.dart';
import 'package:register_user/user/ui/title.dart';

class SuccessPage extends StatelessWidget {
  const SuccessPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Registration Success')),
      body: Center(
        child: Column(
          spacing: 20,
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Icon(
              Icons.check_circle_outline,
              color: Theme.of(context).primaryColor,
              size: 150,
            ),
            const MyTitle('Registration Successful'),
            Button(
              onPressed: () => GotoPage().pop(Routes.signUp),
              text: 'Go Back to Login',
            ),
          ],
        ),
      ),
    );
  }
}
