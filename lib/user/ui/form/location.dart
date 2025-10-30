import 'package:flutter/material.dart';
import 'package:register_user/user/ui/button/button.dart';
import 'package:register_user/user/ui/form/input.dart';

class FormLocation extends StatefulWidget {
  final List<String>? location;
  final Function(List<String> location) submit;
  const FormLocation({super.key, required this.submit, this.location});

  @override
  State<StatefulWidget> createState() => _FormLocationState();
}

class _FormLocationState extends State<FormLocation> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  final TextEditingController _countryController = TextEditingController();
  final TextEditingController _departmentController = TextEditingController();
  final TextEditingController _municipalityController = TextEditingController();

  void _setDefaults() {}

  @override
  void initState() {
    _setDefaults();
    super.initState();
  }

  @override
  void didUpdateWidget(covariant FormLocation oldWidget) {
    _setDefaults();
    super.didUpdateWidget(oldWidget);
  }

  @override
  Widget build(BuildContext context) => Form(
    key: _formKey,
    child: Column(
      spacing: 16,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        InputForm(controller: _countryController, labelText: 'Country'),
        InputForm(controller: _departmentController, labelText: 'Department'),
        InputForm(
          controller: _municipalityController,
          labelText: 'Municipality',
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: <Widget>[
            Button(
              onPressed: () => _formKey.currentState!.validate()
                  ? widget.submit(<String>[
                      _countryController.text,
                      _departmentController.text,
                      _municipalityController.text,
                    ])
                  : null,
              text: 'next',
            ),
          ],
        ),
      ],
    ),
  );
}
