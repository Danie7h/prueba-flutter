import 'package:flutter/material.dart';
import 'package:register_user/routes/app_pages.dart';
import 'package:register_user/user/models/user.dart';
import 'package:register_user/user/services/user_service.dart';
import 'package:register_user/user/ui/body.dart';
import 'package:register_user/user/ui/item.dart';
import 'package:register_user/user/ui/scaffold.dart';

class UserListPage extends StatefulWidget {
  const UserListPage({super.key});

  @override
  State<StatefulWidget> createState() => _UserListPage();
}

class _UserListPage extends State<UserListPage> {
  List<User> _users = <User>[];

  Future<void> _getUsers() => UserService().getAll().then(
    (List<User> onValue) => setState(() {
      _users = onValue;
    }),
  );

  @override
  void initState() {
    _getUsers();
    super.initState();
  }

  @override
  Widget build(BuildContext context) => MyScaffold(
    title: 'Users',
    body: SingleChildScrollView(
      child: Body(
        child: Column(
          spacing: 8,
          children: List<Widget>.generate(
            _users.length,
            (int index) => Container(
              decoration: BoxDecoration(
                border: Border(
                  top: BorderSide(
                    width: index > 0 ? 2 : 0,
                    color: index > 0
                        ? Theme.of(context).primaryColor.withAlpha(80)
                        : Colors.transparent,
                  ),
                ),
              ),
              child: UserItemList(
                user: _users[index],
                onTap: (String value) => GotoPage().userDetail(value),
              ),
            ),
          ),
        ),
      ),
    ),
  );
}
