import 'package:flutter/material.dart';

class Section extends StatelessWidget {
  final Widget body;

  const Section({super.key, required this.body});
  @override
  Widget build(BuildContext context) => Column(
    spacing: 16,
    children: <Widget>[
      const Expanded(
        child: Padding(
          padding: EdgeInsets.only(top: 46),
          child: Text('section'),
        ),
      ),
      Padding(padding: const EdgeInsets.symmetric(horizontal: 16), child: body),
    ],
  );
}
