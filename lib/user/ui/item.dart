import 'package:flutter/material.dart';
import 'package:register_user/user/models/user.dart';

class UserItemList extends StatelessWidget {
  final User user;
  final Function(String uuid) onTap;

  const UserItemList({super.key, required this.user, required this.onTap});
  @override
  Widget build(BuildContext context) => Container(
    padding: EdgeInsets.only(top: 16, bottom: 4),
    width: double.infinity,
    child: Row(
      children: <Widget>[
        Expanded(
          child: Text(
            <String>[user.name, user.lastname].join(' '),
            style: TextStyle(
              color: Theme.of(context).primaryColor,
              fontSize: 18,
            ),
          ),
        ),
        GestureDetector(
          child: Icon(
            Icons.arrow_forward_ios,
            size: 24,
            color: Theme.of(context).primaryColor,
          ),
          onTap: () => onTap(user.id!),
        ),
      ],
    ),
  );
}
