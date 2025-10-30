import 'package:flutter/material.dart';

class MyScaffold extends StatelessWidget {
  final String? title;
  final List<Widget>? actions;
  final Widget body;

  const MyScaffold({super.key, this.title, required this.body, this.actions});
  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(
      child: Stack(
        children: <Widget>[
          body,
          Align(
            alignment: Alignment.topCenter,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 4),
              width: double.infinity,
              child: Row(
                spacing: 8,
                children: <Widget>[
                  if (Navigator.canPop(context))
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Icon(
                        Icons.arrow_back_ios,
                        color: Theme.of(context).primaryColor,
                      ),
                    ),
                  if (title != null)
                    Expanded(
                      child: Text(
                        title!,
                        style: TextStyle(
                          color: Theme.of(context).primaryColor,
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  if (actions != null) Row(spacing: 8, children: actions!),
                ],
              ),
            ),
          ),
        ],
      ),
    ),
  );
}
