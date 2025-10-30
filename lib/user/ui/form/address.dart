import 'package:flutter/material.dart';
import 'package:register_user/user/models/address.dart';
import 'package:register_user/user/ui/button/button.dart';
import 'package:register_user/user/ui/form/input.dart';

class FormAddress extends StatefulWidget {
  final bool? enableButtons;
  final List<String> location;
  final Function(Address value) submit;
  final Function(Address value) newAddress;

  const FormAddress({
    super.key,
    this.enableButtons,
    required this.location,
    required this.submit,
    required this.newAddress,
  });

  @override
  State<StatefulWidget> createState() => _FormAddress();
}

class _FormAddress extends State<FormAddress> {
  final TextEditingController _addressController = TextEditingController();
  final TextEditingController _postalCodeController = TextEditingController();

  @override
  void dispose() {
    _addressController.dispose();
    _postalCodeController.dispose();
    super.dispose();
  }

  Address _returnData() => Address(
    country: widget.location[0],
    department: widget.location[1],
    municipality: widget.location[2],
    street: _addressController.text,
    postalCode: _postalCodeController.text,
  );

  @override
  Widget build(BuildContext context) => Form(
    child: Column(
      spacing: 16,
      children: <Widget>[
        InputForm(
          controller: _addressController,
          labelText: 'address',
          keyboardType: TextInputType.streetAddress,
        ),
        InputForm(
          controller: _postalCodeController,
          labelText: 'postal code',
          keyboardType: TextInputType.number,
        ),
        if (widget.enableButtons != false)
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            spacing: 8,
            children: <Widget>[
              Button(
                onPressed: () => widget.newAddress(_returnData()),
                text: 'add address',
              ),
              Button(
                onPressed: () => widget.submit(_returnData()),
                text: 'submit',
              ),
            ],
          ),
      ],
    ),
  );
}
