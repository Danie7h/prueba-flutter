import 'package:flutter/material.dart';

class MyTitle extends StatelessWidget {
  final String title;

  const MyTitle(this.title, {super.key});
  @override
  Widget build(BuildContext context) => Text(
    title,
    style: TextStyle(fontSize: 25, color: Theme.of(context).primaryColor),
  );
}
