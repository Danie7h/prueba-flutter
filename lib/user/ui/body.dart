import 'package:flutter/material.dart';

class Body extends StatelessWidget {
  final Widget child;

  const Body({super.key, required this.child});

  @override
  Widget build(BuildContext context) => Container(
    padding: EdgeInsets.only(top: 46, left: 16, right: 16),
    child: child,
  );
}
