import 'package:flutter/material.dart';
import 'package:register_user/user/models/user.dart';

import 'package:register_user/user/ui/button/button.dart';
import 'package:register_user/user/ui/form/date.dart';
import 'package:register_user/user/ui/form/input.dart';

class FormUser extends StatefulWidget {
  final User? data;
  final Function(User value) submit;

  const FormUser({super.key, required this.submit, this.data});

  @override
  State<StatefulWidget> createState() => _FormUserState();
}

class _FormUserState extends State<FormUser> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _lastnameController = TextEditingController();
  final TextEditingController _birthdateController = TextEditingController();

  late DateTime birthdate;

  @override
  void initState() {
    _nameController.text = widget.data?.name ?? '';
    _lastnameController.text = widget.data?.lastname ?? '';
    super.initState();
  }

  @override
  void didUpdateWidget(covariant FormUser oldWidget) {
    _nameController.text = widget.data?.name ?? '';
    _lastnameController.text = widget.data?.lastname ?? '';
    super.didUpdateWidget(oldWidget);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _lastnameController.dispose();
    _birthdateController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Form(
    key: _formKey,
    child: Column(
      spacing: 16,
      children: <Widget>[
        InputForm(controller: _nameController, labelText: 'First name'),
        InputForm(controller: _lastnameController, labelText: 'Last name'),
        DateForm(
          labelText: 'Birthdate',
          fistDate: DateTime(1900),
          lastDate: DateTime.now().subtract(const Duration(days: 365 * 18)),
          onChange: (DateTime value) => birthdate = value,
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: <Widget>[
            Button(
              onPressed: () => _formKey.currentState!.validate()
                  ? widget.submit(
                      User(
                        name: _nameController.text,
                        lastname: _lastnameController.text,
                        birthdate: birthdate,
                      ),
                    )
                  : null,
              text: 'Next',
            ),
          ],
        ),
      ],
    ),
  );
}
